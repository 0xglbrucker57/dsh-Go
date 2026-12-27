/// nas-lite 构建开关。
///
/// 由构建传入 `--dart-define=DSH_NAS_LITE=true` 打开；未传时为 false，
/// 上游的所有行为保持不变。
///
/// 打开后收起只对本机运行时有意义、或者依赖官方更新源的界面：
/// - 设置里的「本机引擎」入口（本构建不带 runtime，进去只会看到「包不完整」）
/// - 设置里的「手机操控」入口（手机操控只能操作本机，连远程主机时用不了，
///   它下面的 Skydive 实时视觉渠道也一并收走）
/// - 应用更新检查（由构建参数关掉，见 .github/workflows/build-nas-lite.yml）
const bool kNasLite = bool.fromEnvironment('DSH_NAS_LITE');

/// 本机引擎这一块（运行时、手机操控、引擎页）是否在界面上露出。
///
/// 与 [kNasLite] 相反，单独提出来是为了让调用点读起来是「这个构建要不要本机能力」。
bool get showLocalCapabilities => !kNasLite;
