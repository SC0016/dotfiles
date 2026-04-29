# ===== DEV PRODUCTIVITY FUNCTIONS =====

# Extract anything
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2) tar xjf "$1" ;;
            *.tar.gz)  tar xzf "$1" ;;
            *.bz2)     bunzip2 "$1" ;;
            *.rar)     unrar x "$1" ;;
            *.gz)      gunzip "$1" ;;
            *.tar)     tar xf "$1" ;;
            *.tbz2)    tar xjf "$1" ;;
            *.tgz)     tar xzf "$1" ;;
            *.zip)     unzip "$1" ;;
            *.Z)       uncompress "$1" ;;
            *.7z)      7z x "$1" ;;
            *)         echo "'$1' cannot be extracted" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Create a new directory and cd into it
mkcd() { mkdir -p "$@" && cd "$_"; }

# Quick HTTP server from current directory
serve() { python3 -m http.server "${1:-8080}"; }

# Pretty-print JSON from clipboard or file
jqless() { jq -C . "$1" | less -R; }

# Find process by name
findp() { ps aux | grep -v grep | grep -i "$@"; }

# Kill process by name
killp() { sudo kill -9 $(pgrep -f "$1"); }

# Git branch cleanup - delete merged branches
gbclean() { git branch --merged | grep -v '\*\|main\|master\|develop' | xargs -r git branch -d; }

# Git repo stats
gstats() {
    echo "=== Commits per author ==="
    git shortlog -sn --all
    echo ""
    echo "=== File changes ==="
    git log --pretty=format: --name-only | sort | uniq -c | sort -rg | head -20
}

# Docker cleanup
dclean() {
    docker system prune -f --volumes 2>/dev/null
    echo "Docker system pruned"
}

# Quick benchmark with hyperfine
bench() { hyperfine "$@" --warmup 2; }

# Search code with ripgrep and pipe to less
rgless() { rg "$@" --color=always | less -R; }

# Create backup of a file
bak() { cp "$1" "$1.bak-$(date +%Y%m%d-%H%M%S)"; }

# Show open file handles for a process
fds() { sudo ls -la /proc/"$1"/fd 2>/dev/null; }

# JSON to YAML conversion
json2yaml() { python3 -c 'import sys,yaml,json; yaml.dump(json.load(sys.stdin), sys.stdout, allow_unicode=True)'; }

# YAML to JSON conversion
yaml2json() { python3 -c 'import sys,yaml,json; json.dump(yaml.safe_load(sys.stdin), sys.stdout, indent=2)'; }
