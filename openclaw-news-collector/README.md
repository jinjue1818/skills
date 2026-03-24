# OpenClaw 新闻收集器 Skill

自动收集和整理OpenClaw（龙虾AI）相关新闻、动态和讨论。

## ✨ 功能特点

- 🔍 **多平台抓取**: 微博、知乎、B站、Twitter、GitHub、Reddit等
- 📊 **自动分类**: 新闻、教程、案例、讨论等类别
- 📰 **报告生成**: 支持日报/周报格式
- ⏰ **定时任务**: 可设置自动收集和报告
- 🌏 **双语支持**: 中英文内容同步收集

## 🚀 快速开始

### 安装Skill

```bash
# 将skill添加到Claude Code
npx skills add ./openclaw-news-collector

# 或者从GitHub安装（如果上传的话）
npx skills add your-username/openclaw-news-collector
```

### 基本使用

在Claude Code中说：

```
"收集OpenClaw今日新闻"
"整理最新的龙虾AI动态"
"生成本周OpenClaw周报"
```

## 📋 使用示例

### 示例1: 收集今日新闻

```
你: 收集一下OpenClaw今日新闻

Claude:
# OpenClaw 新闻日报 - 2026-03-24

## 📊 今日概览
- 新闻动态: 5条
- 教程指南: 3条
- 成功案例: 2条
...

## 🔥 热门内容
1. [OpenClaw 2.0发布，支持多模型并行](链接) - 微博 | 10万阅读
...
```

### 示例2: 搜索特定内容

```
你: 搜索OpenClaw量化交易相关内容

Claude:
找到以下OpenClaw量化交易相关内容：
1. OpenClaw重构量化交易逻辑 - @Dragonhau66
2. AI全自动炒股指南（2026版）- @AYi_AInotes
...
```

### 示例3: 生成周报

```
你: 生成本周OpenClaw新闻周报

Claude:
# OpenClaw 新闻周报 - 2026.03.18-03.24

## 本周重点
- OpenClaw 2.0正式发布
- 首届"龙虾吐槽大会"举办
- 多个成功案例分享
...
```

## ⚙️ 配置选项

### 定时任务配置

使用cron语法设置定时任务：

```bash
# 每日早上9点收集新闻
0 9 * * * 收集OpenClaw今日新闻

# 每周一早上9点生成周报
0 9 * * 1 生成本周OpenClaw新闻周报

# 每6小时收集一次
0 */6 * * * 收集OpenClaw最新动态
```

### 数据源配置

可以在SKILL.md中修改数据源和搜索关键词：

```markdown
## 数据源
- 微博: #OpenClaw
- Twitter: #OpenClaw
- GitHub: openclaw
...
```

## 📁 文件结构

```
openclaw-news-collector/
├── SKILL.md              # Skill定义文件（核心）
├── README.md             # 使用说明
├── config.example.json   # 配置示例（可选）
└── scripts/              # 辅助脚本（可选）
    ├── collect-news.sh   # 收集脚本
    └── generate-report.sh # 生成报告脚本
```

## 🔧 高级用法

### 自定义搜索关键词

在Claude Code中指定搜索范围：

```
"搜索OpenClaw在GitHub上的最新stars增长"
"查找OpenClaw在B站的教程视频"
"收集OpenClaw量化交易相关案例"
```

### 过滤和筛选

```
"只收集OpenClaw官方发布的新闻"
"筛选观看量超过10万的OpenClaw视频"
"查找最近7天内的OpenClaw教程"
```

### 导出和保存

```
"将今日新闻保存到文件"
"生成Markdown格式的周报"
"导出JSON格式的新闻数据"
```

## 🎯 适用场景

- **日常监控**: 每天了解OpenClaw最新动态
- **内容创作**: 获取写作素材和灵感
- **竞品分析**: 关注AI Agent领域发展
- **学习研究**: 收集教程和最佳实践
- **社区运营**: 整理社区讨论和反馈

## ⚠️ 注意事项

1. **平台限制**: 部分平台需要登录或API密钥
2. **频率控制**: 避免过于频繁的请求
3. **内容验证**: 注意甄别虚假或过时信息
4. **时效性**: 新闻类内容注意发布时间

## 🤝 贡献

欢迎提交问题和改进建议！

## 📄 许可证

MIT License

## 🔗 相关链接

- [OpenClaw官方文档](https://openclaw.ai)
- [OpenClaw GitHub](https://github.com/openclaw)
- [Claude Code文档](https://claude.ai/code)

---

**作者**: Claude Code User
**创建时间**: 2026-03-24
**版本**: 1.0.0
