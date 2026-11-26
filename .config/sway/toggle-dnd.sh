#!/usr/bin/env bash

mute_notifications() {
    pactl list short sink-inputs | grep -i "ZapZap" | awk '{print $1}' | xargs -r -I{} pactl set-sink-input-mute {} 1
}

unmute_notifications() {
    pactl list short sink-inputs | grep -i "ZapZap" | awk '{print $1}' | xargs -r -I{} pactl set-sink-input-mute {} 0
}

if makoctl mode | grep -q "dnd"; then
    makoctl mode -r dnd
    unmute_notifications
    notify-send -t 2000 -c dnd_status "Notification Mode" "Do Not Disturb OFF (Notifications & Notification Sounds Enabled)"
else
    notify-send -t 2000 -c dnd_status "Notification Mode" "Do Not Disturb ON (Notifications & Notification Sounds Muted)"
    sleep 0.2
    makoctl mode -a dnd
    mute_notifications
fi
