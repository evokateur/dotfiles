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
    find . -mindepth 2 -maxdepth $((depth + 1)) -type d -name .git |
        sed 's|/\.git$||' | sort | tree --fromfile . --noreport
}
