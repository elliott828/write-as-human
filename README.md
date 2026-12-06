# Write as Human

`write-as-human` 是一套中文写作、改写、润色和审阅规则，适用于记叙文、说明文、议论文、应用文及其网络文章变体。技能入口和规则附录都在 [`.agents/skills/write-as-human/`](.agents/skills/write-as-human/)。

## 从 GitHub 安装

克隆仓库即可取得完整技能。

```sh
git clone https://github.com/elliott828/write-as-human.git
cd write-as-human
```

从仓库目录启动 Codex 或 DeepSeek Harness 时，可以直接使用项目里的技能。要在其他项目里使用，请把 `.agents/skills/write-as-human/` 整个复制到下表的用户级目录。请保留 `SKILL.md` 和 `references/` 的相对位置。

支持 `gh skill install` 的 GitHub CLI 也可以直接安装。以下两条命令按所用客户端选一条。参见 [GitHub CLI 安装说明](https://cli.github.com/manual/gh_skill_install)。

```sh
gh skill install elliott828/write-as-human .agents/skills/write-as-human/SKILL.md --allow-hidden-dirs --agent codex --scope user
gh skill install elliott828/write-as-human .agents/skills/write-as-human/SKILL.md --allow-hidden-dirs --agent claude-code --scope user
```

| 客户端 | 安装位置或入口 | 如何调用 |
| --- | --- | --- |
| Claude 网页端或 Claude Desktop 的 Chat | 按文末步骤生成 ZIP，然后在 Customize → Skills → Create skill → Upload a skill 上传。 | 在写作请求中点名 `write-as-human`。 |
| Claude Code | 用户级 `~/.claude/skills/`，或项目级 `.claude/skills/`。 | 输入 `/write-as-human`。 |
| Codex | 用户级 `~/.agents/skills/`，或项目级 `.agents/skills/`。从本仓库启动即可使用项目里的技能。 | 输入 `$write-as-human`。 |
| DeepSeek Harness | 默认用户级 `~/.agents/skills/`，或项目级 `.agents/skills/`。从本仓库启动即可发现项目里的技能。 | 在会话中要求使用 `write-as-human`。 |
| Deep Code（使用 DeepSeek 模型） | 用户级 `~/.agents/skills/`，或项目级 `.deepcode/skills/`。 | 打开 `/` 菜单，选择 `write-as-human`。 |

`~` 指当前用户的主目录。Windows 用户可在资源管理器中用 `%USERPROFILE%` 打开该目录。安装完成后，例如 Claude Code 的用户级入口应为 `~/.claude/skills/write-as-human/SKILL.md`。

如果你使用的是 DeepSeek 普通聊天网页，可在单次会话中粘贴 `SKILL.md`、`references/chinese-foundation.md` 以及本次任务对应的参考章节，再附上写作要求。需要在多个会话中调用技能时，可使用 DeepSeek Harness 或 Deep Code。

试用时可以要求用 `write-as-human` 润色一则停水通知，并检查改稿是否保留停水时间、涉及楼栋和恢复条件。

安装路径参见 [Claude 上传技能](https://support.claude.com/en/articles/12512180-use-skills-in-claude)、[Claude Code 技能](https://code.claude.com/docs/en/skills)、[Codex 技能](https://developers.openai.com/codex/skills)、[DeepSeek Harness 本地技能](https://github.com/deepseek-ai/deepseek-harness/blob/master/packages/skill/skill-filesystem/README.md)和 [Deep Code 接入指南](https://github.com/deepseek-ai/awesome-deepseek-agent/blob/main/docs/deepcode.md)。

## 为 Claude 网页端生成上传包

在仓库根目录用 PowerShell 7（`pwsh`）运行以下命令。脚本从技能源目录生成 `dist/write-as-human.zip`，压缩包的顶层目录是 `write-as-human/`。

```powershell
./scripts/package-skill.ps1
```

安装包包含技能入口、Codex 界面配置和 Markdown 规则附录。原始 EPUB 继续保存在本地 `reference/`。
