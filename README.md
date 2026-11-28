# MewCode

一个基于 Python 的终端 AI 编程助手（Terminal AI coding assistant），使用 Textual 构建 TUI，支持多 Agent 团队协作、MCP、Skills、Hooks、权限控制、记忆与文件历史回溯，也提供浏览器远程模式。

> 代码来源：公众号 @小林coding / xiaolincoding.com。版权归原作者所有，本仓库仅用于个人学习与管理。

## 环境要求

- Python >= 3.11
- [uv](https://docs.astral.sh/uv/)（推荐）

## 本地运行

```bash
uv sync
uv run mewcode
```

也可以直接：

```bash
uv run python -m mewcode
```

配置文件位于 `.mewcode/config.yaml`，包含 API Key 等敏感信息，已被 `.gitignore` 忽略，不会提交到仓库。

## 浏览器远程模式

```bash
bash run-remote.sh
```

然后访问 http://localhost:18888 。可以通过环境变量 `DEEPSEEK_API_KEY` 传入密钥，避免写入配置文件。

## 测试

```bash
uv run pytest
```

## 目录结构

- `mewcode/` — 核心源码（Agent、TUI、MCP、Skills、Hooks、Teams、Memory 等模块）
- `tests/` — pytest 测试
- `run-remote.sh` — Docker + uv 的浏览器模式启动脚本
