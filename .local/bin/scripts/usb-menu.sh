#!/usr/bin/env dash

notify() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -a usb-menu -u "$1" "$2" "$3"
    else
        printf '%s: %s\n' "$2" "$3" >&2
    fi
}

menu=$(
    lsblk -rno NAME,RM,SIZE,FSTYPE,LABEL |
    while read -r name removable size fstype label; do
        if [ "$removable" != 1 ] || [ -z "$fstype" ] || [ "$fstype" = swap ]; then
            continue
        fi

        entry="/dev/$name $size [$fstype]"
        [ -n "$label" ] && entry="$entry $label"
        if findmnt -n -S "/dev/$name" >/dev/null; then
            entry="$entry (M)"
        fi
        printf '%s\n' "$entry"
    done
)

if [ -z "$menu" ]; then
    notify normal "USB not found"
    exit 0
fi

choice=$(printf '%s\n' "$menu" | rofi -dmenu -i -p USB)
[ -n "$choice" ] || exit 0

dev=${choice%% *}
if findmnt -n -S "$dev" >/dev/null; then
    action=unmount
    title="USB unmounted"
else
    action=mount
    title="USB mounted"
fi

if output=$(udisksctl "$action" -b "$dev" 2>&1); then
    notify normal "$title" "${output:-$dev}"
else
    notify critical "USB $action failed" "${output:-$dev}"
    exit 1
fi
