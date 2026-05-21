---
name: batch-apply
description: "批量投递职位，带延迟控制和状态追踪，支持人工审批"
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [career, batch-apply, automation, rate-limiting]
    related_skills: [job-evaluate, resume-generate, tracker]
---

# 批量投递技能

## 触发条件
- 用户说"帮我投递" / "投递这些岗位"
- 用户逐一确认后批量执行

## 安全设计原则


## 执行步骤

### 步骤1：展示投递队列
从 job-evaluate 结果中收集 A 级及以上职位：



### 步骤2：用户确认
用户回复后开始执行。

### 步骤3：逐条投递（带延迟）


### 步骤4：投递报告

## 安全限制
| 限制项 | 值 | 说明 |
|--------|-----|------|
| 每日上限 | 20 | 超过自动停止 |
| 公司间隔 | >=24h | 防标记 |
| 投递间隔 | 1.5-3s | 随机延迟 |
| 紧急中断 | /stop | 随时中止 |
