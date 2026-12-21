dotfiles() {
    if [[ "$1" == "add" ]]; then
        case "$2" in
        .)
            echo "That would add every untracked file in ${PWD}! D:"
            echo "You probably meant: 'dotfiles add -u'"
            return 1
            ;;
        -A | --all)
            echo "That would add every untracked file in ${HOME}! D:"
            echo "You probably meant: 'dotfiles add -u'"
            return 1
            ;;
        esac
    fi
    /usr/bin/git --git-dir="$HOME"/.dotfiles/ --work-tree="$HOME" "$@"
}

tarpy() {
    tar zcvf "$1" --exclude='__pycache__' --exclude='*.pyc' --exclude='*.pyo' --exclude='.git' --exclude='.ipynb_checkpoints' "$2"
}

repotree() {
    local default=2
    local depth=${1:-$default}
    case $depth in
    '' | *[!0-9]* | 0*)
        echo "usage: repotree [depth>=1, default $default]" >&2
        return 1
        ;;
    esac

    local repos n=0

    repos=$(find . -mindepth 2 -maxdepth $((depth + 1)) -type d -name .git |
        sed -e 's|^\./||' -e 's|/\.git$||' | sort)
    [ -n "$repos" ] && n=$(($(printf '%s\n' "$repos" | wc -l)))

    printf '%s\n' "$repos" | tree -a --fromfile . --noreport

    local word="git working directories"
    [ "$n" -eq 1 ] && word="git working directory"
    echo "$n $word found within a depth of $depth" >&2
}

tmux-attach() {
    tmux new-session -A -s "$@"
}
