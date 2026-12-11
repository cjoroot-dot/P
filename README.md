# P

本仓库是 **cjoroot-dot/P** 的站点根目录，通过 GitHub Pages 发布：<https://cjoroot-dot.github.io/P/>

## 本地工作目录

`D:\DS\P\` —— 与 `origin` 的 `main` 分支绑定。

## 发布流程

改动 `D:\DS\P\` 下的文件后，在 PowerShell 执行：

```powershell
D:\DS\P\deploy.ps1 -Message "描述这次改动"
```

脚本会 `add -A` → `commit` → `push`，GitHub Pages 通常在 30–60 秒内更新。

## 约定

- 站点入口：`index.html`
- 静态资源放 `assets/`
- 不要提交大体积原始素材（>20 MB）与凭据文件
