---
name: openclaw-news
description: |
  收集和整理OpenClaw（龙虾AI）相关的最新新闻、动态和讨论。从多个平台（微博、知乎、B站、Twitter、GitHub等）抓取OpenClaw相关内容，分类整理成日报/周报。
  触发条件：用户询问OpenClaw新闻、龙虾动态、AI Agent资讯；"收集OpenClaw新闻"、"整理龙虾资讯"、"OpenClaw今日热点"等。
---

# OpenClaw 新闻收集器

自动收集和整理OpenClaw（龙虾AI）相关新闻、动态和讨论的skill。

## 功能概述

- 多平台信息抓取（微博、知乎、B站、Twitter、GitHub、Reddit等）
- 自动分类整理（新闻、教程、案例、讨论等）
- 生成日报/周报
- 支持定时任务

## 使用方法

### 收集今日新闻

```
"收集OpenClaw今日新闻"
"整理最新的龙虾资讯"
"OpenClaw有什么新动态？"
```

### 生成周报

```
"生成本周OpenClaw新闻周报"
"总结这周的龙虾AI动态"
```

### 搜索特定内容

```
"搜索OpenClaw教程"
"查找OpenClaw成功案例"
"OpenClaw量化交易相关内容"
```

## 数据源

### 中文平台
- **微博**: 搜索 #OpenClaw #龙虾 #AI代理
- **知乎**: OpenClaw相关问答和文章
- **B站**: OpenClaw教程视频和讨论
- **公众号**: 相关AI/技术公众号

### 国际平台
- **Twitter/X**: #OpenClaw #AIAgent #Clawbot
- **GitHub**: OpenClaw相关项目和更新
- **Reddit**: r/OpenClaw r/AIAgents
- **Product Hunt**: AI Agent产品

### 技术社区
- **掘金**: OpenClaw技术文章
- **CSDN**: 开发者讨论
- **V2EX**: 社区讨论

## 内容分类

### 1️⃣ 新闻动态
- 官方更新发布
- 行业新闻报道
- 公司融资/收购
- 产品功能更新

### 2️⃣ 教程指南
- 新手入门教程
- 高级使用技巧
- 最佳实践分享
- 故障排查指南

### 3️⃣ 成功案例
- 量化交易应用
- 自动化办公
- 内容创作
- 开发实战

### 4️⃣ 技术讨论
- 架构设计
- 性能优化
- 安全问题
- 平台风险

### 5️⃣ 社区活动
- 线上/线下活动
- 嘉宾分享
- 用户交流
- 吐槽大会

## 输出格式

### 日报格式

```markdown
# OpenClaw 新闻日报 - 2026-03-24

## 📊 今日概览
- 新闻动态: X条
- 教程指南: X条
- 成功案例: X条
- 技术讨论: X条

## 🔥 热门内容
1. [标题](链接) - 来源 | 热度

## 📰 新闻动态
- ...

## 📚 教程指南
- ...

## 💡 成功案例
- ...

## 💬 技术讨论
- ...

## 🎯 今日推荐
[推荐内容]

---
*数据来源: [平台列表]*
*更新时间: YYYY-MM-DD HH:MM*
```

## 定时任务设置

使用cron功能设置定时收集：

```bash
# 每日早上9点收集新闻
0 9 * * * 收集OpenClaw今日新闻并整理

# 每周一早上生成周报
0 9 * * 1 生成本周OpenClaw新闻周报
```

## 搜索关键词

### 中文关键词
- OpenClaw
- 龙虾
- 龙虾AI
- 小龙虾
- 养龙虾
- Clawbot
- Moltbot
- AI代理
- AI Agent
- 智能体

### 英文关键词
- OpenClaw
- Clawbot
- Moltbot
- AI Agent
- AI Assistant
- Personal AI
- AI Automation
- Claw

## 工具使用优先级

1. **优先使用搜索工具**:
   - `mcp__web-search-prime__web_search_prime` - 中文内容
   - `mcp__web-search-prime__web_search_prime` (location: us) - 英文内容

2. **内容抓取**:
   - `mcp__web-reader__webReader` - 读取文章详情
   - `mcp__playwright__browser_*` - 需要登录的平台

3. **社交平台**:
   - 优先尝试 `opencli` (如果已配置)
   - 备选 `web-search` + `web-reader`

## 注意事项

⚠️ **内容验证**
- 优先选择官方渠道和知名媒体
- 标注内容来源和时间
- 避免重复内容

⚠️ **时效性**
- 新闻类内容优先展示24小时内
- 教程类内容可放宽到7天内
- 经典内容可长期保留

⚠️ **平台限制**
- 部分平台需要登录才能查看
- 注意API调用频率限制
- 尊重平台使用条款

## 示例工作流程

### 收集新闻流程

1. 使用web-search搜索最新内容
2. 使用web-reader读取重要文章详情
3. 按类别整理内容
4. 生成结构化报告
5. 保存到文件或输出给用户

### 搜索特定主题

1. 确定搜索关键词
2. 选择合适的数据源
3. 执行搜索和筛选
4. 整理相关内容
5. 提供链接和摘要

## 相关资源

- OpenClaw官方文档: [链接]
- GitHub仓库: [链接]
- 官方社区: [链接]
- 教程合集: [链接]
