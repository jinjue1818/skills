# GitHub上传指南

## 🚀 快速上传到GitHub

### 方法1: 使用GitHub CLI（推荐）

```bash
# 1. 安装GitHub CLI
# Windows: winget install GitHub.cli
# Mac: brew install gh
# Linux: 参考https://cli.github.com/

# 2. 登录GitHub
gh auth login

# 3. 创建仓库并推送
cd /d/works/claudeskills/claude-skills
gh repo create claude-skills --public --source=. --remote=origin --push
```

### 方法2: 手动创建

#### 步骤1: 在GitHub创建仓库
1. 访问 https://github.com/new
2. 填写仓库信息：
   - **Repository name**: `claude-skills`
   - **Description**: `Claude Code Skills Collection - OpenClaw新闻收集器等自定义skills`
   - **Public**: ✅ 选择公开
   - ❌ 不要勾选"Add a README file"
   - ❌ 不要勾选"Add .gitignore"
   - ❌ 不要勾选"Choose a license"

#### 步骤2: 推送代码

```bash
# 进入项目目录
cd /d/works/claudeskills/claude-skills

# 添加远程仓库（HTTPS）
git remote add origin https://github.com/你的用户名/claude-skills.git

# 或使用SSH（推荐，需要先配置SSH密钥）
git remote add origin git@github.com:你的用户名/claude-skills.git

# 重命名分支为main
git branch -M main

# 推送到GitHub
git push -u origin main
```

---

## 📝 完整示例

假设你的GitHub用户名是`zhangsan`：

```bash
# 1. 进入项目目录
cd /d/works/claudeskills/claude-skills

# 2. 添加远程仓库
git remote add origin https://github.com/zhangsan/claude-skills.git

# 3. 推送代码
git branch -M main
git push -u origin main
```

---

## 🔧 配置SSH密钥（可选但推荐）

### 生成SSH密钥

```bash
# 生成SSH密钥
ssh-keygen -t ed25519 -C "your_email@example.com"

# 启动ssh-agent
eval "$(ssh-agent -s)"

# 添加SSH密钥
ssh-add ~/.ssh/id_ed25519

# 复制公钥
cat ~/.ssh/id_ed25519.pub
```

### 在GitHub添加SSH密钥

1. 访问 https://github.com/settings/keys
2. 点击 "New SSH key"
3. 粘贴刚才复制的公钥
4. 点击 "Add SSH key"

### 测试SSH连接

```bash
ssh -T git@github.com
```

---

## 🎯 上传后验证

访问你的仓库：`https://github.com/你的用户名/claude-skills`

你应该看到：
- ✅ README.md
- ✅ openclaw-news-collector/
- ✅ LICENSE
- ✅ .gitignore

---

## 📦 安装skill

上传成功后，其他人可以这样安装：

```bash
# 从GitHub安装
npx skills add 你的用户名/claude-skills/openclaw-news-collector

# 或克隆整个仓库
git clone https://github.com/你的用户名/claude-skills.git
cd claude-skills
npx skills add ./openclaw-news-collector
```

---

## 🔄 更新skill

当你修改了skill后：

```bash
# 查看修改
git status

# 添加修改
git add .

# 提交修改
git commit -m "Update: 修改说明"

# 推送到GitHub
git push
```

---

## 🌟 推广你的skill

1. **分享到社交媒体**
   - Twitter: 发布你的仓库链接
   - 微博: 分享给AI爱好者
   - 知乎: 写介绍文章

2. **提交到相关社区**
   - GitHub Trending
   - Reddit r/OpenClaw
   - V2EX

3. **写博客文章**
   - 介绍你的skill
   - 使用教程
   - 开发心得

---

## 💡 提示

- 📌 **首次推送**：建议使用HTTPS，简单直接
- 🔐 **长期使用**：配置SSH密钥，更安全便捷
- 🔄 **定期更新**：保持skill的最新状态
- 📖 **完善文档**：好的文档吸引更多用户
- 🐛 **处理Issues**：及时回复问题和建议

---

## ❓ 常见问题

### Q: 推送时提示权限错误
A: 检查GitHub用户名和仓库名是否正确，确认你有该仓库的权限

### Q: 找不到gh命令
A: 需要先安装GitHub CLI: https://cli.github.com/

### Q: SSH连接失败
A: 检查SSH密钥是否正确添加到GitHub

### Q: 如何删除仓库
A: GitHub仓库设置 → Danger Zone → Delete repository

---

**需要帮助？** 查看 [GitHub文档](https://docs.github.com)
