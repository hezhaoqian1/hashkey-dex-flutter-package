# dex package 架构方案对比

## 背景

当前 dex 是一个 Flutter package，同时承载 UI 组件和 SDK 能力。
目标是选择一个成熟、可扩展、可测试的架构方案，既能
支持业务增长，又能保持对外 API 稳定。

## 设计准则（强约束）

- 本包用于被宿主 APP 嵌入，且应保持独立运行能力。
- 宿主侧集成目标是“仅接入入口页面 `DexHomePage`”。
- 必须维持低耦合：不要求宿主改造状态管理、路由或依赖容器。
- 对外 API 保持最小面；`lib/src/**` 一律视为内部实现。
- 扩展能力优先通过可选配置/回调暴露，避免引入宿主强依赖。

## 评估标准

- API 稳定性：对外导出是否清晰、变更是否可控
- 依赖方向：是否能确保单向依赖，避免循环引用
- 测试成本：单元测试与组件测试是否易写
- 扩展性：新增功能或模块的成本
- 学习成本：团队理解和上手速度
- 复杂度：是否过度工程化

## 成熟方案一览

### 方案 A：Clean Architecture（分层 + 用例）

结构示例：
- core
- model (entities, repositories, use cases)
- data (dto, mappers, data sources)
- state (notifiers, providers)
- ui (widgets)

优点：
- 依赖方向清晰，领域层与 UI 解耦
- 便于测试与替换数据源
- 对外 API 可稳定封装在 model 层

缺点：
- 层级多，样板代码较多
- 对小型功能可能过重

适合：
- SDK 逻辑复杂、数据源多、团队协作频繁

### 方案 B：Feature-first（按功能垂直切片）

结构示例：
- pages/assets/{data,state,ui}
- pages/trades/{data,state,ui}
- core/shared

优点：
- 功能内聚强，扩展新功能成本低
- 便于多人并行开发
- 更容易控制 feature 级别的 API

缺点：
- 跨 feature 复用需要额外抽象
- 早期可能显得“太分散”

适合：
- 功能模块明确且会快速增长

### 方案 C：Layered + MVVM（轻量分层）

结构示例：
- core
- models
- repositories
- view_models
- widgets/pages

优点：
- 结构直观，上手快
- 适合 UI + SDK 的混合包
- 维护成本较低

缺点：
- 规则约束弱，易产生层间耦合
- 扩展后容易演化成“半分层”

适合：
- 早期阶段、团队规模小、迭代快

### 方案 D：模块化 Subpackages（多包拆分）

结构示例：
- dex_ui
- dex_sdk
- dex_core

优点：
- 依赖边界最强，可独立发布
- UI 与 SDK 解耦彻底

缺点：
- 维护成本高，版本协同复杂
- 需要额外的发布与依赖管理

适合：
- 组织化项目或多团队协作

## 方案对比（简表）

- API 稳定性：D > A > B > C
- 依赖方向：D/A 最强，B 次之，C 弱
- 测试成本：A/D 高，B 中，C 低
- 扩展性：B/D 高，A 中高，C 中
- 学习成本：C 低，B 中，A/D 高
- 复杂度：D 最高，A 次之，B 中，C 低

## 适配 dex 的推荐

建议采用 **B + A 的混合**：
- 顶层按 feature 划分（assets, trades, portfolio 等）
- feature 内部采用清晰的 data/state/ui 分层
- core 目录用于跨 feature 的通用能力（logging, result, errors）

这样可以：
- 保持 feature 内高内聚，便于扩展
- 保证依赖方向清晰，便于测试
- 避免过早拆分成多包的高成本

## 对外 API 策略

- 只在 `lib/dex.dart` 导出对外 API
- `lib/src/**` 视为内部实现，避免直接依赖
- 当前仅导出 `DexHomePage` 作为唯一入口页面

## 风险与边界

- 过度抽象导致样板代码膨胀
- feature 之间共享代码需要谨慎归类到 core
- 若 SDK 复杂度快速上升，需评估拆包方案

## 下一步

- 根据推荐方案调整 `lib/src` 目录结构
- 确定第一批 feature 的模块边界
- 完善测试基线与 lint 规则
