# dotfiles - dev-workstation

## Files
| File | Purpose |
|------|---------|
| .bashrc | Shell config (prompt, history, direnv) |
| .bash_aliases | Git/Docker/nav aliases |
| .bash_functions | Utility functions |
| .tmux.conf | Tmux config |
| .gitconfig | Git global config |
| ssh_config | SSH config template |
| claude-settings.json | Claude Code settings |
| claude-mcp.json | MCP server config |
| CLAUDE.template.md | Project context template |
| envrc-template | direnv .envrc template |
| Dockerfile.sandbox | Docker sandbox image |

## Setup
```bash
git clone git@github.com:SC0016/dotfiles.git ~/dotfiles
cd ~/dotfiles
make install
```
