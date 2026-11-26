#!/usr/bin/env bash

set_zapzap_mute() {
    local mute_state="$1"
    pactl list sink-inputs | awk -v state="$mute_state" '
        /^Sink Input #/ { id = substr($3, 2) }
        /application.name = "ZapZap"/ {
            system("pactl set-sink-input-mute " id " " state)
        }
    '
}

if makoctl mode | grep -q "dnd"; then
    makoctl mode -r dnd
    set_zapzap_mute 0
    notify-send -t 2000 -c dnd_status "Notification Mode" "Do Not Disturb OFF (Notifications & Notification Sounds Enabled)"
else
    notify-send -t 2000 -c dnd_status "Notification Mode" "Do Not Disturb ON (Notifications & Notification Sounds Muted)"
    sleep 0.2
    makoctl mode -a dnd
    set_zapzap_mute 1
fi
