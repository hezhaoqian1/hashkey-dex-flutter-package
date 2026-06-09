import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/auth/dex_auth_lifecycle.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/core/storage/wallet_mnemonic_repository.dart';
import 'package:dex/src/pages/account/data/login_response.dart';
import 'package:dex/src/pages/account/data/wallet_auth_service.dart';
import 'package:dex/src/pages/home/state/dex_home_providers.dart';
import 'package:dex/src/pages/home/state/dex_home_state.dart';

void main() {
  setUp(DexAuthLifecycleController.instance.reset);
  tearDown(DexAuthLifecycleController.instance.reset);

  test('DexHomeNotifier emits walletMissing when no local mnemonic', () async {
    final _FakeWalletAuthService authService = _FakeWalletAuthService();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(),
        ),
        walletAuthServiceProvider.overrideWithValue(authService),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.walletMissing);
    expect(authService.clearSessionCalls, 1);
  });

  test('DexHomeNotifier uses debug EVM wallet address override', () async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(throwOnRead: true);
    final _FakeWalletAuthService authService = _FakeWalletAuthService(
      shouldFail: true,
    );
    const String debugAddress = '0xd8da6bf26964af9d7eed9e03e53415d37aa96045';
    final ProviderContainer container = ProviderContainer(
      overrides: [
        debugEvmWalletAddressOverrideProvider.overrideWithValue(debugAddress),
        walletMnemonicRepositoryProvider.overrideWithValue(repository),
        walletAuthServiceProvider.overrideWithValue(authService),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.ready);
    expect(state.evmAddress, debugAddress);
    expect(state.solanaAddress, isNull);
    expect(authService.loadCachedSessionCalls, 0);
    expect(authService.authenticateCalls, 0);
  });

  test('DexHomeNotifier emits ready when local mnemonic exists', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(
            walletCredential: const MnemonicWalletCredential(_validMnemonic),
          ),
        ),
        walletAuthServiceProvider.overrideWithValue(_FakeWalletAuthService()),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.ready);
    expect(state.evmAddress, isNotEmpty);
    expect(state.evmAddress, startsWith('0x'));
    expect(state.solanaAddress, isNull);
  });

  test('DexHomeNotifier emits failure when local check throws', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(throwOnRead: true),
        ),
        walletAuthServiceProvider.overrideWithValue(_FakeWalletAuthService()),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.failure);
    expect(state.message, isNull);
    expect(state.failureKey, DexHomeFailureKey.localWalletCheckFailed);
  });

  test('DexHomeNotifier saves mnemonic and enters ready state', () async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(repository),
        walletAuthServiceProvider.overrideWithValue(_FakeWalletAuthService()),
      ],
    );
    addTearDown(container.dispose);

    await container
        .read(dexHomeNotifierProvider.notifier)
        .saveMnemonic(_validMnemonic);

    expect(repository.savedValue, _validMnemonic);
    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.ready);
    expect(state.evmAddress, isNotEmpty);
    expect(state.solanaAddress, isNull);
  });

  test('DexHomeNotifier clears local wallet and auth session', () async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(
          walletCredential: const MnemonicWalletCredential(_validMnemonic),
        );
    final _FakeWalletAuthService authService = _FakeWalletAuthService();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(repository),
        walletAuthServiceProvider.overrideWithValue(authService),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();
    expect(container.read(dexHomeNotifierProvider).status, DexHomeStatus.ready);

    await container.read(dexHomeNotifierProvider.notifier).clearWallet();

    expect(repository.isCleared, isTrue);
    expect(authService.clearSessionCalls, 1);
    expect(
      container.read(dexHomeNotifierProvider).status,
      DexHomeStatus.walletMissing,
    );
  });

  test(
    'DexHomeNotifier restores ready state on next bootstrap after save',
    () async {
      final _FakeWalletMnemonicRepository repository =
          _FakeWalletMnemonicRepository();
      final ProviderContainer container = ProviderContainer(
        overrides: [
          walletMnemonicRepositoryProvider.overrideWithValue(repository),
          walletAuthServiceProvider.overrideWithValue(_FakeWalletAuthService()),
        ],
      );
      addTearDown(container.dispose);

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();
      expect(
        container.read(dexHomeNotifierProvider).status,
        DexHomeStatus.walletMissing,
      );

      await container
          .read(dexHomeNotifierProvider.notifier)
          .saveMnemonic(_validMnemonic);
      expect(
        container.read(dexHomeNotifierProvider).status,
        DexHomeStatus.ready,
      );

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();
      expect(
        container.read(dexHomeNotifierProvider).status,
        DexHomeStatus.ready,
      );
    },
  );

  test('DexHomeNotifier emits failure when auth fails', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(
            walletCredential: const MnemonicWalletCredential(_validMnemonic),
          ),
        ),
        walletAuthServiceProvider.overrideWithValue(
          _FakeWalletAuthService(shouldFail: true),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.failure);
    expect(state.message, 'auth failed');
    expect(state.failureKey, isNull);
  });

  test(
    'DexHomeNotifier emits auth fallback key when auth failure message is empty',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          walletMnemonicRepositoryProvider.overrideWithValue(
            _FakeWalletMnemonicRepository(
              walletCredential: const MnemonicWalletCredential(_validMnemonic),
            ),
          ),
          walletAuthServiceProvider.overrideWithValue(
            _FakeWalletAuthService(shouldFail: true, failureMessage: '  '),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();

      final DexHomeState state = container.read(dexHomeNotifierProvider);
      expect(state.status, DexHomeStatus.failure);
      expect(state.message, isNull);
      expect(state.failureKey, DexHomeFailureKey.walletAuthFailedRetry);
    },
  );

  test('DexHomeNotifier truncates very long auth failure message', () async {
    final String veryLongMessage = List<String>.filled(300, 'a').join();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(
            walletCredential: const MnemonicWalletCredential(_validMnemonic),
          ),
        ),
        walletAuthServiceProvider.overrideWithValue(
          _FakeWalletAuthService(
            shouldFail: true,
            failureMessage: veryLongMessage,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.failure);
    expect(state.failureKey, isNull);
    expect(state.message, isNotNull);
    expect(state.message!.length, 243);
    expect(state.message!.endsWith('...'), isTrue);
  });

  test('DexHomeNotifier sanitizes html auth failure message', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(
            walletCredential: const MnemonicWalletCredential(_validMnemonic),
          ),
        ),
        walletAuthServiceProvider.overrideWithValue(
          _FakeWalletAuthService(
            shouldFail: true,
            failureMessage: '<!DOCTYPE html><html><body>blocked</body></html>',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.failure);
    expect(state.message, isNull);
    expect(
      state.failureKey,
      DexHomeFailureKey.networkRestrictedSwitchNetworkRetry,
    );
  });

  test(
    'DexHomeNotifier falls back to ready when auth backend is unavailable',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          walletMnemonicRepositoryProvider.overrideWithValue(
            _FakeWalletMnemonicRepository(
              walletCredential: const MnemonicWalletCredential(_validMnemonic),
            ),
          ),
          walletAuthServiceProvider.overrideWithValue(
            _FakeWalletAuthService(
              shouldFail: true,
              failureMessage: 'error code: 502',
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();

      final DexHomeState state = container.read(dexHomeNotifierProvider);
      expect(state.status, DexHomeStatus.ready);
      expect(state.evmAddress, isNotEmpty);
      expect(state.solanaAddress, isNull);
    },
  );

  test(
    'DexHomeNotifier shows backend message for region-blocked responses',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          walletMnemonicRepositoryProvider.overrideWithValue(
            _FakeWalletMnemonicRepository(
              walletCredential: const MnemonicWalletCredential(_validMnemonic),
            ),
          ),
          walletAuthServiceProvider.overrideWithValue(
            _FakeWalletAuthService(
              shouldFail: true,
              failureMessage: ' ',
              failureError: DioException(
                requestOptions: RequestOptions(path: '/v1/account/auth/login'),
                response: Response<dynamic>(
                  requestOptions: RequestOptions(
                    path: '/v1/account/auth/login',
                  ),
                  statusCode: 451,
                  data: <String, dynamic>{
                    'code': 'REGION_BLOCKED',
                    'reason': 'geo_restricted',
                    'message': 'This service is unavailable in your region.',
                  },
                ),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();

      final DexHomeState state = container.read(dexHomeNotifierProvider);
      expect(state.status, DexHomeStatus.failure);
      expect(state.message, 'This service is unavailable in your region.');
      expect(state.failureKey, isNull);
    },
  );

  test(
    'DexHomeNotifier keeps local evm address when auth returns solana address',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          walletMnemonicRepositoryProvider.overrideWithValue(
            _FakeWalletMnemonicRepository(
              walletCredential: const MnemonicWalletCredential(_validMnemonic),
            ),
          ),
          walletAuthServiceProvider.overrideWithValue(_FakeWalletAuthService()),
        ],
      );
      addTearDown(container.dispose);

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();

      final DexHomeState state = container.read(dexHomeNotifierProvider);
      expect(state.status, DexHomeStatus.ready);
      expect(state.evmAddress, '0x9858EfFD232B4033E47d90003D41EC34EcaEda94');
      expect(state.solanaAddress, isNull);
    },
  );

  test(
    'DexHomeNotifier keeps local evm address when auth returns another evm',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          walletMnemonicRepositoryProvider.overrideWithValue(
            _FakeWalletMnemonicRepository(
              walletCredential: const MnemonicWalletCredential(_validMnemonic),
            ),
          ),
          walletAuthServiceProvider.overrideWithValue(
            _FakeWalletAuthService(
              responseAddress: '0x1111111111111111111111111111111111111111',
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(dexHomeNotifierProvider.notifier).bootstrap();

      final DexHomeState state = container.read(dexHomeNotifierProvider);
      expect(state.status, DexHomeStatus.ready);
      expect(state.evmAddress, '0x9858EfFD232B4033E47d90003D41EC34EcaEda94');
      expect(state.solanaAddress, isNull);
    },
  );

  test('DexHomeNotifier re-authenticates when auth session expires', () async {
    final _FakeWalletAuthService authService = _FakeWalletAuthService();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        walletMnemonicRepositoryProvider.overrideWithValue(
          _FakeWalletMnemonicRepository(
            walletCredential: const MnemonicWalletCredential(_validMnemonic),
          ),
        ),
        walletAuthServiceProvider.overrideWithValue(authService),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexHomeNotifierProvider.notifier).bootstrap();
    expect(authService.authenticateCalls, 1);

    DexAuthLifecycleController.instance.markExpired();
    await Future<void>.delayed(const Duration(milliseconds: 10));

    final DexHomeState state = container.read(dexHomeNotifierProvider);
    expect(state.status, DexHomeStatus.ready);
    expect(authService.loadCachedSessionCalls, greaterThanOrEqualTo(2));
    expect(authService.authenticateCalls, 2);
  });
}

const String _validMnemonic =
    'abandon abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon about';

final class _FakeWalletMnemonicRepository implements WalletMnemonicRepository {
  _FakeWalletMnemonicRepository({
    this.walletCredential,
    this.throwOnRead = false,
  });

  WalletCredential? walletCredential;
  final bool throwOnRead;
  String? savedValue;
  bool isCleared = false;

  @override
  Future<void> clearMnemonic() async {
    isCleared = true;
    walletCredential = null;
    savedValue = null;
  }

  @override
  Future<String?> readMnemonic() async {
    if (throwOnRead) {
      throw StateError('read failed');
    }
    final WalletCredential? credential =
        walletCredential ??
        (savedValue != null ? MnemonicWalletCredential(savedValue!) : null);
    if (credential case MnemonicWalletCredential(:final String mnemonic)) {
      return mnemonic;
    }
    return null;
  }

  @override
  Future<WalletCredential?> readWalletCredential() async {
    if (throwOnRead) {
      throw StateError('read failed');
    }
    return walletCredential ??
        (savedValue != null ? MnemonicWalletCredential(savedValue!) : null);
  }

  @override
  Future<void> saveMnemonic(String mnemonic) async {
    savedValue = mnemonic;
  }
}

final class _FakeWalletAuthService implements WalletAuthService {
  _FakeWalletAuthService({
    this.shouldFail = false,
    this.failureMessage = 'auth failed',
    this.failureError,
    this.responseAddress = 'HAgk14JpMQLgt6rVgv7cBQFJWFto5Dqxi472uT3DKpqk',
  });

  final bool shouldFail;
  final String failureMessage;
  final Object? failureError;
  final String responseAddress;
  int authenticateCalls = 0;
  int loadCachedSessionCalls = 0;
  int clearSessionCalls = 0;

  @override
  Future<Result<LoginResponse>> authenticate(
    WalletCredential credential,
  ) async {
    authenticateCalls += 1;
    if (shouldFail) {
      return Failure<LoginResponse>(
        DexFailure(failureMessage, error: failureError),
      );
    }
    return Success<LoginResponse>(
      LoginResponse(
        accessToken: 'access',
        refreshToken: 'refresh',
        address: responseAddress,
      ),
    );
  }

  @override
  Future<void> clearSession() async {
    clearSessionCalls += 1;
  }

  @override
  Future<void> loadCachedSession() async {
    loadCachedSessionCalls += 1;
  }
}
