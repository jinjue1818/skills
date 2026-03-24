#!/bin/bash
# GitHub仓库创建和推送脚本

echo "🚀 Claude Skills GitHub仓库设置向导"
echo "======================================"
echo ""

# 检查是否已安装gh CLI
if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) 未安装"
    echo ""
    echo "请选择安装方式："
    echo "1. 手动创建仓库（推荐）"
    echo "2. 安装GitHub CLI后自动创建"
    echo ""
    read -p "请选择 (1/2): " choice

    if [ "$choice" = "2" ]; then
        echo "请访问 https://cli.github.com/ 安装GitHub CLI"
        echo "安装后重新运行此脚本"
        exit 1
    fi
fi

# 获取仓库信息
echo "📝 请输入你的GitHub信息："
read -p "GitHub用户名: " github_username
read -p "仓库名称 (默认: claude-skills): " repo_name
repo_name=${repo_name:-claude-skills}
read -p "仓库描述 (默认: Claude Code Skills Collection): " repo_description
repo_description=${repo_description:-Claude Code Skills Collection}

echo ""
echo "📊 仓库信息："
echo "  用户名: $github_username"
echo "  仓库名: $repo_name"
echo "  描述: $repo_description"
echo ""

# 确认信息
read -p "确认创建仓库？(y/n): " confirm
if [ "$confirm" != "y" ]; then
    echo "已取消"
    exit 0
fi

# 方法1: 使用GitHub CLI创建
if command -v gh &> /dev/null; then
    echo ""
    echo "🔧 使用GitHub CLI创建仓库..."

    # 检查是否已登录
    if ! gh auth status &> /dev/null; then
        echo "📝 请先登录GitHub:"
        gh auth login
    fi

    # 创建仓库
    gh repo create "$repo_name" \
        --description "$repo_description" \
        --public \
        --source=. \
        --remote=origin \
        --push

    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ 仓库创建成功！"
        echo "🔗 仓库地址: https://github.com/$github_username/$repo_name"
    else
        echo ""
        echo "❌ 仓库创建失败，请尝试手动方式"
    fi

# 方法2: 手动创建
else
    echo ""
    echo "📋 手动创建步骤："
    echo ""
    echo "1. 访问 https://github.com/new"
    echo "2. 创建新仓库："
    echo "   - 仓库名: $repo_name"
    echo "   - 描述: $repo_description"
    echo "   - 可见性: Public"
    echo "   - 不要初始化README、.gitignore或license"
    echo ""
    echo "3. 创建后，运行以下命令："
    echo ""
    echo "   git remote add origin https://github.com/$github_username/$repo_name.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
    echo "4. 或者使用SSH（推荐）："
    echo ""
    echo "   git remote add origin git@github.com:$github_username/$repo_name.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""

    # 询问是否现在添加remote
    read -p "是否现在添加remote？(y/n): " add_remote
    if [ "$add_remote" = "y" ]; then
        read -p "使用HTTPS还是SSH？(https/ssh): " remote_type
        if [ "$remote_type" = "ssh" ]; then
            git remote add origin "git@github.com:$github_username/$repo_name.git"
        else
            git remote add origin "https://github.com/$github_username/$repo_name.git"
        fi

        git branch -M main
        echo "✅ Remote已添加"
        echo "📝 请先在GitHub创建仓库，然后运行: git push -u origin main"
    fi
fi

echo ""
echo "🎉 完成！"
echo ""
echo "📚 后续步骤："
echo "1. 访问你的仓库: https://github.com/$github_username/$repo_name"
echo "2. 添加skills: npx skills add $github_username/$repo_name/openclaw-news-collector"
echo "3. 分享给其他人: https://github.com/$github_username/$repo_name"
echo ""
