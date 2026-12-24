# 构建与发布

## GitHub Actions

在 Actions 中选择 Build login fix，点击 Run workflow，选中需要验证的分支并运行。在本次运行的 Summary 页面下方下载 Artifacts 中的 jmcomic-fixed-windows-x64。工作流只读取本仓库，手动触发，不会自动发布。每次修改代码后需要重新运行。

## Windows 本地构建

安装 Git、Visual Studio C++ 桌面开发工具及 Windows SDK、Rust stable MSVC、Node.js 22、pnpm 9.5.0 和 WebView2。双击根目录的 build-windows.cmd，成功后生成 jmcomic-fixed.exe。也可在根目录依次运行以下命令。

```powershell
pnpm install --frozen-lockfile
pnpm tauri build --no-bundle
cargo test --manifest-path src-tauri/Cargo.toml --lib profile_fname_compatibility
```

## 发布清单

1. 在运行详情中确认测试执行且通过，记录构建对应的提交号。
2. 解压产物，检查 EXE 和 LICENSE。退出旧版，用本人账号在本地检查登录、个人资料、重启和退出登录。不要把凭据放进工作流。
3. 在 Releases 建立草稿，首次使用标签 v0.18.0-fix.1，目标选本次通过验证的提交。粘贴 CHANGELOG 对应条目并附上该次构建的 ZIP。
4. 核对后发布。后续版本使用新标签，保留旧版本供回退。

## 跟进上游

本仓库使用源码快照，未保留上游完整提交历史。更新前先从 main 新建分支，对照 README 中的基准提交检查上游差异。若上游已解决相同问题，先运行回归测试再决定是否移除本地修改。同步更新 README 的基准和 CHANGELOG。
