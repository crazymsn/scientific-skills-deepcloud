---
name: skills-list
description: （中文）当用户询问“有哪些技能/查看技能/skills 列表”时，列出当前工作区已加载的 OpenCode skills（来自 .opencode/skills）。
license: MIT
compatibility: opencode
---

## 我能做什么

当用户在 OpenCode UI 里问“有哪些技能”“skills 有哪些”“查看当前加载的 skill”等问题时，我会输出**当前工作区已加载**的 skills 名单。

## 我如何做（执行步骤）

1. **确定 skills 根目录**（按优先级）：  
   - `/workspaces/platform/.opencode/skills`（你当前 docker-compose 挂载的工作区技能目录）  
   - `/.opencode/skills`（某些环境会把工作区 `.opencode` 放在根目录）  
   - `/root/.claude/skills`（某些 OpenCode/Claude skills loader 使用的系统目录）
2. **列目录得到技能名**：从命中的根目录里列出一级子目录名作为 skill 名称。
3. **可选：补充简介**：如果用户要求“带描述/用途”，再读取对应 `SKILL.md` 的 frontmatter（`name/description`）并简要展示。

## 输出格式（默认）

- 只输出一个清单，按字母排序，最多展示前 80 个；超过则提示还有多少个未展示。

示例：

```
当前已加载 skills（共 N 个）：
- brenda-database
- chembl-database
- ...
```

## 重要约束

- 不要编造不存在的技能；如果目录不存在或为空，要明确说明“未发现任何 skills（目录为空或未挂载）”。
- 若同时存在多个目录，仅以**优先级最高且非空**的目录为准，并在输出里标明来源路径。

