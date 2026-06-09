# dex

`dex` 是一个 Flutter 包，提供移动端 DEX 场景的共享 UI 组件与 SDK
基础能力。

English README: [README.md](README.md)

## 功能

- 预置 `DexHomePage` 入口页面
- 内置钱包创建/导入、资产页、DApp 浏览流程
- 内置英文、`zh` 简体、`zh` + `Hant` 繁体文案，自动跟随宿主语言

## 设计准则

本包以“可嵌入宿主且低耦合”为核心原则。

- 宿主集成应仅依赖 `DexHomePage` 入口。
- 对外 API 必须保持最小化与稳定性。
- `lib/src/**` 仅作为内部实现，不构成宿主集成契约。
- 不要求宿主改造其状态管理、路由或依赖容器。
- 需要扩展时优先提供可选回调/配置，不引入强耦合依赖。

## 快速开始

将本包加入宿主应用依赖，并按宿主现有依赖注入方式接入。

## 使用

```dart
import 'package:dex/dex.dart';

final Widget page = DexHomePage();
```

宿主应用无需额外包裹 `ProviderScope`。

`DexHomePage` 启动时会检查本地钱包状态并切换对应 UI；若存在本地钱包，
还会自动尝试签名鉴权。

宿主可按需传入 `onSwitchToExchange`，用于用户点击 Wallet 页左上角
“钱包”入口时切回宿主交易所页面：

```dart
final Widget page = DexHomePage(
  onSwitchToExchange: () {
    // Navigate back to the host Exchange page.
  },
);
```

`DexAssetsPage` 为内部实现页面，不对外导出。

## Example App

本包在 `example/` 下提供标准 Flutter 示例宿主应用。

```sh
cd example
flutter run
```

## 对外 API 面

`package:dex/dex.dart` 仅对外暴露以下 API：

- `DexHomePage`

## 多语言

内置 UI 文案：**英文**（`en`）、**简体中文**（`zh`）、**繁体中文**（`zh` +
`Hant`）。

Dex 读取宿主 `MaterialApp` 的 `locale`（或系统语言），无需额外注册 Dex 的
`localizationsDelegates`。

宿主 `supportedLocales` 建议包含实际提供的语言，例如：

- `Locale('en')`
- `Locale('zh')`
- `Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')`

地区映射：`zh` + `TW` / `HK` / `MO`（未带 `scriptCode`）会解析为繁体中文。

回退：不支持的语言使用英文。部分 API/服务端错误文案仍可能为后端返回语言。

注意：Flutter 默认语言解析可能跳过不支持的第一语言，继续匹配系统语言偏好中的
后续语言。例如设备偏好为 `ja`、`zh`、`en`，宿主支持中文但不支持日语时，
可能解析为 `zh`。如果宿主产品希望“不支持第一语言时直接使用英文”，需要配置
`localeListResolutionCallback`；可参考 `example/lib/main.dart`。

## 后端配置

开源整理版默认不会指向私有后端域名。宿主应用需要在构建时传入实际环境：

```sh
flutter run \
  --dart-define=DEX_ENV=prod \
  --dart-define=DEX_PROD_API_BASE_URL=https://api.example.com
```

QA 构建可传入 `DEX_ENV=qa` 与 `DEX_QA_API_BASE_URL`。

## 其他说明

本包设计为被独立移动端宿主应用集成使用。
