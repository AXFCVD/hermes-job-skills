---
name: resume-generate
description: "针对特定JD动态生成定制化简历，ATS关键词优化 + LaTeX编译"
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [career, resume, latex, ats-optimization]
    related_skills: [job-evaluate, batch-apply]
---

# 简历生成技能

## 触发条件
- 用户确认投递 A 级及以上职位
- 用户说"针对这个岗位帮我改简历"

## 配置依赖
- templates/resume.tex - LaTeX 简历模板
- config/profile.yml - 个人基本信息

## 工作流程

### 步骤1：读取原始简历基底
从 templates/resume.tex 读取 LaTeX 模板简历。

### 步骤2：分析 JD 关键词
提取并分级：P0-必备（JD强调3次+）、P1-重要（明确列出）、P2-加分（优先考虑）

### 步骤3：AI 重写项目经历
按 PAR 格式（问题-动作-结果）重构每个项目经历：



重写原则：
1. 每个项目嵌入至少1个P0关键词
2. 强制使用量化指标
3. 技术栈关键词自然融入
4. 保留不超过3个项目

### 步骤4：关键词密度检查
P0覆盖率需100%，P1覆盖率需>=60%。

### 步骤5：编译输出


### 步骤6：版本管理


## 优化提示词模板

