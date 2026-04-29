# ===== MODERN CLI REPLACEMENTS =====
alias ll='ls -lAh --color=auto'
alias la='ls -A --color=auto'

alias grep='rg'
alias cat='batcat --paging=never'
alias less='batcat --paging=always'
alias top='btop'
alias df='df -h'
alias du='du -h'
alias free='free -h'

# fd instead of find
alias find='fd'

# ===== GIT ALIASES =====
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph -20'
alias glog='git log --graph --pretty=format:"%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset" --all'
alias ga='git add'
alias gc='git commit'
alias gca='git commit --amend'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gbr='git branch -a'
alias gpl='git pull'
alias gps='git push'
alias gpf='git push --force-with-lease'
alias grb='git rebase'
alias grbi='git rebase -i'
alias gst='git stash'
alias gsp='git stash pop'
alias gcp='git cherry-pick'
alias grst='git restore'
alias grsts='git restore --staged'

# ===== DOCKER ALIASES =====
alias d='docker'
alias dc='docker compose'
alias dps='docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs -f'

# ===== NAVIGATION =====
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias cd..='cd ..'
alias ~='cd ~'
alias c='clear'

# ===== SAFETY NETS =====
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -iv'
alias mkdir='mkdir -pv'

# ===== NETWORK =====
alias ports='ss -tlnp'
alias myip='curl -s ifconfig.me && echo'
alias ipinfo='curl -s ipinfo.io | jq'

# ===== SYSTEM =====
alias update='sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y'
alias cleanup='sudo journalctl --vacuum-time=3d && sudo apt clean'
alias journal='journalctl -xe -n 50'

# ===== DEV SHORTCUTS =====
alias py='python3'
alias pip='pip3'
# serve() is defined in ~/.bash_functions (with port param support)
alias prettyjson='python3 -m json.tool'

# ===== KUBERNETES (if installed) =====
# alias k='kubectl'
# alias kgp='kubectl get pods'
# alias kgn='kubectl get nodes'
# alias kgs='kubectl get services'
