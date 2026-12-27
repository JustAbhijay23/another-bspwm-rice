#!/bin/sh
# =============================================================
#  abhijay · Lemonbar panel for bspwm
#
#  Modules:
#    • Clickable BSPWM workspaces  (via bspc subscribe report)
#    • Active window title
#    • RAM usage, CPU load, battery, volume, Wi-Fi
#    • Clock
#
#  Colors are pulled dynamically from the active theme's
#  theme-config.bash (bg, fg, accent_color, ...).
#
#  Launched from bspwmrc (which kills any existing lemonbar
#  instance first). bar.sh also kills any previous lemonbar on
#  (re)start so reloads never leave duplicate bars.
# =============================================================

set -u

CONFIG="$HOME/.config/bspwm"
RICE_FILE="$CONFIG/.rice"
read -r RICE < "$RICE_FILE" 2>/dev/null || RICE="aline"
THEME="$CONFIG/rices/$RICE/theme-config.bash"

# --- Theme colors (fallbacks if the theme file is missing) ---
if [ -f "$THEME" ]; then
    . "$THEME"
fi
BG="${bg:-#1e1e2e}"
FG="${fg:-#cdd6f4}"
ACCENT="${accent_color:-#cba6f7}"
URGENT="${red:-#b4637a}"
DIM="${black:-#6e6e7e}"

FONT="JetBrainsMono Nerd Font:size=10"
ICON_FONT="JetBrainsMono Nerd Font:size=10"
HEIGHT=26

# --- Single-instance guard: kill previous lemonbar -------------
pkill -x lemonbar >/dev/null 2>&1

# --- Module helpers ------------------------------------------

ram() {
    awk '/MemTotal/{t=$2} /MemAvailable/{a=$2} END {
        pct = t ? 100 - (100 * a / t) : 0
        printf "RAM %d%%", pct
    }' /proc/meminfo
}

cpu() {
    awk '{printf "CPU %s", $1}' /proc/loadavg
}

battery() {
    for b in /sys/class/power_supply/BAT*; do
        [ -e "$b" ] || continue
        cap=$(cat "$b/capacity" 2>/dev/null)
        st=$(cat "$b/status" 2>/dev/null)
        case "$st" in
            Charging)      sym="⚡" ;;
            Discharging)   sym="🔋" ;;
            *)             sym="🔌" ;;
        esac
        printf "BAT %s%s%%" "$sym" "$cap"
        return
    done
    printf "BAT n/a"
}

volume() {
    if command -v pactl >/dev/null 2>&1; then
        vol=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | awk '{print $5}' | tr -d '%')
        mute=$(pactl get-sink-mute @DEFAULT_SINK@ 2>/dev/null | awk '{print $2}')
        [ -z "$vol" ] && vol=0
        if [ "$mute" = "yes" ]; then
            printf "VOL mute"
        else
            printf "VOL %s%%" "$vol"
        fi
    else
        printf "VOL n/a"
    fi
}

wifi() {
    if command -v nmcli >/dev/null 2>&1; then
        ssid=$(nmcli -t -f active,ssid dev wifi 2>/dev/null \
            | awk -F: '$1=="yes"{print $2; exit}')
        [ -n "$ssid" ] && printf "WiFi %s" "$ssid" || printf "WiFi down"
    else
        printf "WiFi n/a"
    fi
}

clock() {
    date '+%a %d %b   %H:%M'
}

title() {
    if command -v bspc >/dev/null 2>&1; then
        id=$(bspc query -N -n focused 2>/dev/null)
        if [ -n "$id" ]; then
            t=$(bspc query -T -n "$id" 2>/dev/null \
                | sed 's/.*"title":"//; s/".*//')
            [ -n "$t" ] && printf " %s" "$t" && return
        fi
    fi
    printf ""
}

# --- Workspaces from a bspc report line ----------------------
# Tokens look like: O1 F2 o3 U4  (flag + desktop name)
workspaces() {
    line=$1
    ws=""
    set -- ${line#W}
    for item in "$@"; do
        [ -z "$item" ] && continue
        name=${item#?}
        [ -z "$name" ] && continue          # skip monitor tokens, etc.
        flag=${item%"$name"}
        case "$flag" in
            O) ws="$ws%{A:bspc desktop -f $name:}%{F$ACCENT}[%{F-}$name%{F$ACCENT}]%{F-}%{A} " ;;
            F) ws="$ws%{A:bspc desktop -f $name:}%{F$ACCENT}{%{F-}$name%{F$ACCENT}}%{F-}%{A} " ;;
            o) ws="$ws%{A:bspc desktop -f $name:}%{F$FG}$name%{F-}%{A} " ;;
            f) ws="$ws%{A:bspc desktop -f $name:}%{F$ACCENT}$name%{F-}%{A} " ;;
            u|U) ws="$ws%{A:bspc desktop -f $name:}%{F$URGENT}!%{F-}$name%{F$URGENT}!%{F-}%{A} " ;;
            *)   ws="$ws%{A:bspc desktop -f $name:}$name%{A} " ;;
        esac
    done
    [ -z "$ws" ] && ws="%{F$DIM}bspwm%{F-}"
    printf '%s' "$ws"
}

# --- Main loop -----------------------------------------------
# `read -t 2` waits up to 2s for a bspc report event; on timeout
# (or on any event) the bar is redrawn with fresh stats/clock.
{
    WS="%{F$DIM}bspwm%{F-}"
    while :; do
        # Wait up to 2s for a bspc report event; on timeout (or when bspc
        # is unavailable) we still redraw so the clock keeps ticking.
        if IFS= read -r -t 2 line 2>/dev/null; then
            case $line in
                W*) WS=$(workspaces "$line") ;;
            esac
        else
            # No event arrived: avoid a tight spin if bspc is missing.
            sleep 1
        fi
        STATS="$(ram)  |  $(cpu)  |  $(battery)  |  $(volume)  |  $(wifi)"
        TITLE="$(title)"
        # Build the bar as DATA: lemonbar %{...} sequences are literal here,
        # shell variables/commands are expanded before printf sees them.
        bar="%{l}%{B$BG}%{F$FG}  $WS  %{B-}%{F-}  %{c}%{F$FG}$TITLE%{F-}  %{r}%{F$DIM}$STATS%{F-}  %{F$FG}$(clock)%{F-}"
        printf '%s\n' "$bar"
    done
} < <(bspc subscribe report 2>/dev/null) \
    | lemonbar -B "$BG" -F "$FG" -f "$FONT" -f "$ICON_FONT" -a 60 &

wait
