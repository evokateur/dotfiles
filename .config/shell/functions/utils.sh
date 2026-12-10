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
    repos=$(find . -mindepth 2 -maxdepth $((depth + 1)) -type d -name .git | sed 's|/\.git$||' | sort)
    [ -n "$repos" ] && n=$(($(printf '%s\n' "$repos" | wc -l)))

    printf '%s\n' "$repos" | tree --fromfile . --noreport

    local word=repositories
    [ "$n" -eq 1 ] && word=repository
    echo "$n $word within a depth of $depth" >&2
}
