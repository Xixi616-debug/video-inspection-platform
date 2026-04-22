# 部署到 GitHub Pages（长期稳定方案）

## 前置条件
- 拥有 GitHub 账号（可在 https://github.com/join 免费注册）
- 已安装 Git（可在 https://git-scm.com/downloads 下载）

## 步骤

### 1. 登录 GitHub 并创建 Personal Access Token
- 访问 https://github.com/settings/tokens
- 点击 "Generate new token (classic)"
- 勾选 `repo` 权限
- 生成后复制 token（只显示一次）

### 2. 打开终端/PowerShell，进入项目目录
```bash
cd "C:\Users\15800\.qoderwork\workspace\mo9hf49ihdgf7h67\outputs"
```

### 3. 初始化 Git 仓库并提交
```bash
git init
git add video-inspection-platform.html
git commit -m "Initial commit"
```

### 4. 在 GitHub 上创建仓库
- 访问 https://github.com/new
- 仓库名称填写 `video-inspection-platform`
- 选择 "Public"（Public 才能使用免费的 GitHub Pages）
- 不要勾选 "Initialize this repository with a README"
- 点击 "Create repository"

### 5. 推送代码到 GitHub
```bash
git remote add origin https://github.com/你的用户名/video-inspection-platform.git
git branch -M main
git push -u origin main
```

> 如果提示输入密码，请输入之前生成的 Personal Access Token 作为密码。

### 6. 启用 GitHub Pages
- 进入仓库页面
- 点击 "Settings" → 左侧 "Pages"
- Source 选择 "Deploy from a branch"
- Branch 选择 "main"，文件夹选择 "/ (root)"
- 点击 "Save"

### 7. 访问你的平台
- 等待 1-2 分钟部署完成
- 访问链接：`https://你的用户名.github.io/video-inspection-platform`

---

## 备选方案：使用 Vercel（推荐，国内访问更快）

### 1. 安装 Vercel CLI
```bash
npm i -g vercel
```

### 2. 登录并部署
```bash
cd "C:\Users\15800\.qoderwork\workspace\mo9hf49ihdgf7h67\outputs"
vercel --prod
```

按提示登录 Vercel 账号（可用 GitHub 账号直接登录），部署完成后会自动分配 `.vercel.app` 域名。
