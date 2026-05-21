---
name: tracker
description: "追踪求职全流程进度，自动记录投递、沟通、面试状态"
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [career, tracker, statistics, reporting]
    related_skills: [batch-apply, job-evaluate]
---

# 求职追踪技能

## 触发条件
- 每次投递后自动触发记录
- 用户说"查看求职进度"
- 用户说"生成周报"

## 存储结构

### 主记录：data/applications.csv


### 统计缓存：data/stats.json


## 执行步骤

### 步骤1：自动记录投递
batch-apply 执行后自动追加记录到 CSV 和 stats.json。

### 步骤2：状态更新
用户反馈状态变更时更新记录。支持的状态流转：


### 步骤3：生成统计看板


### 步骤4：周报生成（每周一自动触发）
通过 cron 定时每周一 9:00 生成周报并推送。

## 注意事项
1. CSV 表头只写入一次
2. 同一公司多个岗位分别记录
3. 支持 "删除 公司名" 指令
4. 支持 JSON 导出
