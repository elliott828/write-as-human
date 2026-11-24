# 风格配置

## 原则

风格配置只描述可观察、可执行的选择，不以“高级感”“有灵魂”“像某某”一类空标签代替分析。配置不得覆盖语言基础、事实边界、任务体裁和用户明确要求。

## 类型

- `personal`：个人稳定风格。应以多篇、不同主题样本为依据。
- `author-inspired`：作家启发风格。提取叙述距离、句法、节奏、意象、修辞和结构特征，不复制原句，不假冒作者。
- `scenario`：场景风格。围绕用途、受众、媒介和行动目标设计。

## 建议字段

每个配置单独存放，至少包含：

```yaml
id: concise-example
type: personal | author-inspired | scenario
language: zh-CN
status: draft | tested | stable
purpose: ""
audience: ""
register: ""
point_of_view: ""
structure: []
syntax: []
vocabulary: []
rhythm: []
rhetoric: []
evidence_habits: []
avoid: []
preserve: []
source_basis: []
compatible_with: []
```

## 创建方法

1. 收集代表性样本，并标明来源、年代、体裁和是否为用户本人作品。
2. 找出跨样本重复出现的特征，区分稳定特征与单篇偶然现象。
3. 把特征写成正向操作和禁忌，每条都能在样本中找到依据。
4. 用与样本不同的主题试写，检查是否保持特征而没有复刻内容。
5. 标记适用范围和冲突项，经过真实任务修订后再把状态设为 `stable`。

作家启发配置要避免把姓名当提示词。若只有模糊印象或二手评价，先保持 `draft`，不要把刻板印象写成规则。
