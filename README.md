# dex

A Flutter package that provides shared UI components and SDK foundations for a
mobile dex experience.

Chinese README: [README.zh-CN.md](README.zh-CN.md)

## Features

- Prebuilt `DexHomePage` entry widget
- Built-in wallet onboarding + assets + DApp browsing flows
- Built-in `en`, `zh` (Simplified), and `zh` + `Hant` (Traditional) copy

## Design Principles

This package is built for host-app embedding with strict low coupling.

- Host app integration should require only `DexHomePage`.
- Public API must stay minimal and stable.
- Internal implementation must stay in `lib/src/**` and is not a host contract.
- Avoid requiring host app state, route, or dependency container changes.
- New extensibility should prefer optional callbacks/configuration, not hard
  host dependencies.

## Getting started

Add the package to your app and wire it into your existing dependency setup.

## Usage

```dart
import 'package:dex/dex.dart';

final Widget page = DexHomePage();
```

No `ProviderScope` is required in the host app.

`DexHomePage` will check secure local wallet state on startup and switch UI
accordingly.
If a local wallet exists, it will also attempt signature auth automatically.

Host apps may pass `onSwitchToExchange` to handle taps on the Wallet header chip
and switch back to the host Exchange page:

```dart
final Widget page = DexHomePage(
  onSwitchToExchange: () {
    // Navigate back to the host Exchange page.
  },
);
```

`DexAssetsPage` is an internal implementation page and is not exported from the
public package API.

## Example App

This package includes a standard Flutter example host app in `example/`.

```sh
cd example
flutter run
```

## Public API Surface

`package:dex/dex.dart` intentionally exports only:

- `DexHomePage`

## Localization

Built-in UI copy: **English** (`en`), **Simplified Chinese** (`zh`), and
**Traditional Chinese** (`zh` + `Hant` script).

Dex reads the host `MaterialApp` locale (or system locale). No extra Dex
`localizationsDelegates` are required.

Host `supportedLocales` should include the locales you ship, for example:

- `Locale('en')`
- `Locale('zh')`
- `Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')`

Regional mapping: `zh` + `TW` / `HK` / `MO` (no script tag) resolves to
Traditional Chinese.

Fallback: unsupported locales use English. API or server error text may still
appear in the backend language until mapped to ARB keys.

Flutter's default locale resolution may skip an unsupported first language and
use a later preferred system language. For example, a device preference list of
`ja`, `zh`, `en` can resolve to `zh` if the host app supports Chinese but not
Japanese. If the host product expects unsupported first-choice languages to use
English, configure `localeListResolutionCallback`; see `example/lib/main.dart`.

## Backend configuration

The open-source copy does not point at private backend domains by default.
Configure your deployment at build time:

```sh
flutter run \
  --dart-define=DEX_ENV=prod \
  --dart-define=DEX_PROD_API_BASE_URL=https://api.example.com
```

For QA builds, pass `DEX_ENV=qa` and `DEX_QA_API_BASE_URL`.

## Additional information

This package is intended to be consumed by a separate mobile app.
