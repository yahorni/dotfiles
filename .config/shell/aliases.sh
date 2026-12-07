#!/bin/sh

# colors
alias \
    ls='ls --color=auto --group-directories-first' \
    grep='grep --color=auto'

# utilities
alias \
    la='ls -A' ll='ls -lsh' l='ls -lAsh' \
    v='${EDITOR}' V='${EDITOR} --clean' \
    sv='sudoedit' \
    g='git' \
    sc='systemctl' \
    scu='systemctl --user' \
    ssc='sudo systemctl' \
    sa='sudo apt-get' \
    sp='sudo pacman' \
    p3='python3' \
    cp='cp -ri' \
    mime='file --mime-type' \
    tmux='tmux -u -2' \
    ff='ffplay -autoexit -nodisp' \
    xo='xdg-open' \
    mkl='make PREFIX="${HOME}/.local"' \
    snc='watch -d grep -e Dirty: -e Writeback: /proc/meminfo' \
    dg='git --git-dir="${HOME}/prj/df" --work-tree="${HOME}"'

# quick open file
alias \
    va='${EDITOR} ${XDG_CONFIG_HOME}/shell/aliases.sh' \
    vp='${EDITOR} ${XDG_CONFIG_HOME}/shell/profile.sh' \
    vv='pushd ${XDG_CONFIG_HOME}/nvim ; ${EDITOR} init.* ; popd' \
    vs='${EDITOR} ${XDG_CONFIG_HOME}/sxhkd/sxhkdrc' \
    vf='${EDITOR} ${XDG_CONFIG_HOME}/fontconfig/fonts.conf' \
    vl='${EDITOR} ${XDG_CONFIG_HOME}/lf/lfrc' \
    vz='${EDITOR} ${XDG_CONFIG_HOME}/zsh/.zshrc' \
    vq='${EDITOR} ${XDG_CONFIG_HOME}/qutebrowser/config.py' \
    vm='${EDITOR} ${XDG_CONFIG_HOME}/mimeapps.list' \
    vu='${EDITOR} ${XDG_CONFIG_HOME}/user-dirs.dirs' \
    vx='${EDITOR} ${XDG_CONFIG_HOME}/x11/xinitrc.sh' \
    vr='${EDITOR} ${XDG_CONFIG_HOME}/x11/xresources' \
    vt='${EDITOR} ${XDG_CONFIG_HOME}/shell/temp.sh' \
    vh='${EDITOR} ${HISTFILE:-$HOME/.bash_history}' \
    vc='${EDITOR} ${HOME}/.ssh/config' \
    vb='${EDITOR} ${HOME}/.bashrc' \
    vg='${EDITOR} .gitignore' \
    v_='${EDITOR} $_'

# cd in subdirectories
cd_subdir() {
    cd "$1" || return 1
    [ -n "$2" ] && cd "$2" || return 1
}

# important dirs (using function for zsh completions)
cdb() { cd_subdir "${HOME}/.local/bin" "${1:-}"; }
cdc() { cd_subdir "${XDG_CONFIG_HOME}" "${1:-}"; }
cds() { cd_subdir "${XDG_DATA_HOME}"   "${1:-}"; }
cdj() { cd_subdir "${HOME}/prj"        "${1:-}"; }

# quick cd to dirs
alias \
    cdv='cd "${XDG_CONFIG_HOME}/nvim"' \
    cdx='cd "$(xdg-user-dir DOCUMENTS)"' \
    cdd='cd "$(xdg-user-dir DOWNLOAD)"' \
    cdm='cd "$(xdg-user-dir MUSIC)"' \
    cdp='cd "$(xdg-user-dir PICTURES)"' \
    cdV='cd "$(xdg-user-dir VIDEOS)"' \
    cdf='cd "$(xdg-user-dir VIDEOS)/films"' \
    cdS='cd "$(xdg-user-dir VIDEOS)/series"' \
    cdy='cd "$(xdg-user-dir VIDEOS)/downloads"'

# quick cd up
alias \
    cd1='cd ..' \
    cd2='cd ../..' \
    cd3='cd ../../..' \
    cd4='cd ../../../..'

# cd to dir with lf
lfcd () {
    tmp="$(mktemp -uq)"
    trap 'rm -f $tmp >/dev/null 2>&1 && trap - HUP INT QUIT TERM PWR EXIT' HUP INT QUIT TERM PWR EXIT
    lf -last-dir-path="$tmp" "$@"
    if [ -f "$tmp" ]; then
        dir="$(cat "$tmp")"
        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir" || return 1
    fi
}

# quick open script
scr() {
    bindir="$HOME/.local/bin/scripts"
    file="$(cd "$bindir" || return 1 ; find . -type f | fzf)"
    [ -n "$file" ] && $EDITOR "$bindir/$file"
}
