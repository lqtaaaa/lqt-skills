# lqt-skills

个人 AI 工具 skill 集合，支持多平台（Claude Code / Cursor / Codex）和设备迁移。

## 📁 目录结构

```
lqt-skills/
├── skills/                 # Skill 源文件
│   ├── lqt/                # 个人 skill
│   └── arch/               # 架构相关 skill
│       ├── SKILL.md        # architecture-copilot
│       └── templates/      # 26 个架构模板
├── hooks/                  # Claude Code Hook 脚本
│   └── lqt/
│       └── arch-router.js  # 架构关键词路由 Hook
├── vendors/                # 外部依赖（git submodule）
│   ├── architecture-copilot/
│   └── awesome-architecture/
├── sync.sh                 # 同步上游更新
├── install.sh              # 一键安装到各平台
└── README.md
```

## 🚀 快速开始

### 首次安装

```bash
git clone --recursive <your-repo-url> ~/workspace/lqt-skills
cd ~/workspace/lqt-skills
./install.sh
```

### 同步上游更新

```bash
cd ~/workspace/lqt-skills
./sync.sh
git add . && git commit -m "sync: 更新上游架构资源"
git push
```

### 换设备迁移

```bash
git clone --recursive <your-repo-url> ~/workspace/lqt-skills
cd ~/workspace/lqt-skills
./install.sh
```

## 📦 包含的 Skill

| Skill | 来源 | 说明 |
|-------|------|------|
| `arch:copilot` | [architecture-copilot](https://github.com/study8677/architecture-copilot) | 架构设计引导教练 |
| `arch:templates` | [awesome-architecture](https://github.com/study8677/awesome-architecture) | 26 个系统架构模板 |

## 🪝 Claude Code Hook

| Hook | 触发时机 | 功能 |
|------|---------|------|
| `arch-router.js` | UserPromptSubmit | 检测架构关键词，自动注入 arch:copilot 上下文 |

**触发词**：系统设计、system design、架构设计、新项目、新服务、从零开始、"我想做一个..."

**安装后需手动配置** `~/.claude/settings.json`：

```json
"hooks": {
  "UserPromptSubmit": [
    {
      "hooks": [
        ...
        {
          "type": "command",
          "command": "node $HOME/.claude/hooks/lqt/arch-router.js",
          "timeout": 5000
        }
      ]
    }
  ]
}
```

## 🔧 添加新 Skill

1. 在 `skills/` 下创建目录
2. 添加 SKILL.md 或对应格式文件
3. 运行 `./install.sh` 更新符号链接
4. 提交推送

## 📝 多平台适配

| 平台 | 文件位置 | 状态 |
|------|---------|------|
| Claude Code | `~/.claude/skills/` | ✅ 支持（符号链接） |
| Cursor | `.cursor/rules/` | 🔜 待适配 |
| OpenAI Codex | `AGENTS.md` | 🔜 待适配 |
