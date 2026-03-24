# Claude Skills Collection

> 一系列用于Claude Code的自定义技能集合

这个仓库包含了多个为Claude Code定制的skill，每个skill都是独立的功能模块。

## 📦 包含的Skills

### 🦐 [openclaw-news](./openclaw-news-collector/)
**OpenClaw新闻收集器** - 自动收集和整理OpenClaw（龙虾AI）相关新闻、动态和讨论

- 🔍 多平台信息抓取（微博、知乎、B站、Twitter、GitHub、Reddit等）
- 📊 自动分类整理（新闻、教程、案例、讨论等）
- 📰 支持日报/周报生成
- ⏰ 支持定时任务

**使用方法**：
```
"收集OpenClaw今日新闻"
"生成本周OpenClaw新闻周报"
"搜索OpenClaw量化交易相关内容"
```

---

## 🚀 快速开始

### 安装单个Skill

```bash
# 方法1: 从本地安装
cd claude-skills
npx skills add ./openclaw-news-collector

# 方法2: 从GitHub安装
npx skills add your-username/claude-skills/openclaw-news-collector
```

### 安装所有Skills

```bash
# 克隆整个仓库
git clone https://github.com/your-username/claude-skills.git
cd claude-skills

# 安装所有skills
for dir in */; do
  npx skills add "./$dir"
done
```

---

## 📁 目录结构

```
claude-skills/
├── README.md                    # 主说明文件
├── .gitignore                   # Git忽略文件
├── openclaw-news-collector/     # OpenClaw新闻收集器
│   ├── SKILL.md                # Skill定义
│   ├── README.md               # Skill说明
│   ├── QUICKSTART.md           # 快速开始
│   ├── config.example.json     # 配置示例
│   └── scripts/                # 脚本文件
└── [更多skills...]             # 未来添加的skills
```

---

## 🛠️ 开发自己的Skill

### Skill基本结构

每个skill目录至少需要包含：

```
your-skill/
├── SKILL.md          # 必需：Skill定义文件
├── README.md         # 推荐：使用说明
└── [其他文件...]     # 可选：配置、脚本等
```

### SKILL.md格式

```markdown
---
name: your-skill-name
description: |
  简短描述skill的功能
  触发条件和适用场景
---

# Skill名称

## 功能概述
详细说明skill的功能

## 使用方法
### 基本用法
示例命令

### 高级用法
高级功能说明

## 工具使用
说明需要使用的工具

## 注意事项
使用时需要注意的问题
```

---

## 📝 Skill开发最佳实践

### 1. 清晰的命名
- 使用小写字母和连字符
- 名称要能体现功能
- 避免过于通用

### 2. 完整的文档
- SKILL.md：核心功能说明
- README.md：详细使用指南
- QUICKSTART.md：快速上手

### 3. 合理的触发条件
在SKILL.md的description中明确说明：
- 何时触发此skill
- 用户会说什么话来使用
- 适用场景

### 4. 错误处理
- 提供清晰的错误信息
- 给出解决方案
- 记录日志便于调试

### 5. 测试
- 在不同场景下测试
- 验证工具调用
- 检查输出格式

---

## 🤝 贡献指南

欢迎贡献你的skill！

### 提交Skill

1. Fork本仓库
2. 创建你的skill分支 (`git checkout -b skill/your-skill-name`)
3. 添加你的skill目录和文件
4. 提交更改 (`git commit -m 'Add: your-skill-name'`)
5. 推送到分支 (`git push origin skill/your-skill-name`)
6. 开启Pull Request

### Skill提交检查清单

- [ ] SKILL.md格式正确，包含name和description
- [ ] README.md完整说明使用方法
- [ ] 代码/脚本经过测试
- [ ] 添加必要的示例
- [ ] 更新主README.md

---

## 📄 许可证

MIT License - 详见 [LICENSE](./LICENSE) 文件

---

## 🔗 相关资源

- [Claude Code官方文档](https://claude.ai/code)
- [Claude Code GitHub](https://github.com/anthropics/claude-code)
- [Skill开发指南](https://docs.claude.ai/code/skills)

---

## 📮 联系方式

- 问题反馈：[GitHub Issues](https://github.com/your-username/claude-skills/issues)
- 讨论交流：[GitHub Discussions](https://github.com/your-username/claude-skills/discussions)

---

## ⭐ Star History

如果这个项目对你有帮助，请给个star支持一下！

---

**维护者**: @your-username
**创建时间**: 2026-03-24
**版本**: 1.0.0
