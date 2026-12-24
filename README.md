# JMComic Downloader · 登录兼容修复版

基于 [lanyeeee/jmcomic-downloader](https://github.com/lanyeeee/jmcomic-downloader) v0.18.0 的非官方 Windows x64 维护版。修复登录或刷新个人资料时的 `missing field fname` 报错。

[更新记录](CHANGELOG.md) · [构建与发布](docs/BUILD.md) · [许可证](LICENSE)

## 下载与使用

1. 在仓库的 Releases 中选择对应版本，下载附件 `jmcomic-fixed-windows-x64.zip`。尚未发布版本时，可按构建指南手动生成。
2. 将压缩包解压到新目录，完全退出旧版，再运行 `jmcomic-downloader.exe`。请保留随附的 LICENSE。
3. 登录后查看个人资料，再重启应用检查登录状态。新旧版本可能共用应用数据，建议先备份个人设置。

## 修复范围

服务器有时会省略个人资料中的 fname。此版本在字段缺失或为 null 时使用空字符串，正常的名称保持原样。其他必填字段仍需通过校验。登录与刷新资料的解析错误不再附带整段解密后的用户数据。

本次改动只处理上述解析问题。遇到网络超时、密码错误或其他字段异常时，请记录具体错误，提交前遮盖账号、邮箱、Cookie、令牌和个人资料。

## 源码导航

| 路径 | 内容 |
| --- | --- |
| src/ | Vue 前端 |
| src-tauri/src/jm_client.rs | 登录和资料刷新 |
| src-tauri/src/responses/get_user_profile_resp_data.rs | 资料解析及回归测试 |
| .github/workflows/login-fix.yml | 手动构建 Windows 便携版 |

## 来源

基于上游[源码快照 f0cdd72](https://github.com/lanyeeee/jmcomic-downloader/tree/f0cdd724af6892002f2fb7be883b88832cebe7e9)，保留原作者 lanyeeee 的 MIT 许可证。维护版使用独立的发布标签，应用内版本号仍为 0.18.0。请仅处理有权使用的内容。
