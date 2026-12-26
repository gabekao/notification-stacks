# Notification Stacks

Phone-style notifications for Windows 11, as a [Windhawk](https://windhawk.net/) mod.

![Notification cards at the top of a Windows desktop](screenshots/desktop.png)

Step away from your PC for a while and Windows plays back everything you missed, one banner at a time. This mod shows it
all at once, on glass cards grouped by app.

![Messages stacking up by app](screenshots/stacking.gif)

## Features

* Notifications from the same app stack into one card
* Glass cards that blur and bend what's behind them, or a plainer blur or solid color if you prefer
* Everything you missed while the screen was off shows up together, with one sound
* Chatty apps get quieter, then go silent until they calm down
* Skips Phone Link copies of messages you already got on your PC
* Reply, snooze or copy a login code right from the card
* Mute an app for a few hours, or for good
* Put the cards in any corner, or at the top or bottom middle
* Change the size, colors, sounds and animations, or set rules per app
* Optional notification history (off by default, saved unencrypted on your PC)

![Cards with a reply box, a copy code button and a reminder](screenshots/buttons-replies-codes.png)

By default the cards don't show up in screenshots, screen sharing or streams. If you need them to, pick *Windows' blur* or
*Solid* in the settings. On Windows 10 the cards are always solid.

## Install

1. Install [Windhawk](https://windhawk.net/).
2. Search for *Notification Stacks* and install it.

If it doesn't show up, get [Windhawk 2.0 beta](https://github.com/ramensoftware/windhawk/releases/tag/2.0.0-beta.1) and
turn on *Show external mods* in the settings. You can also paste [`notification-stacks.wh.cpp`](notification-stacks.wh.cpp)
into a new mod and compile it yourself.

Turn off Compact Notifications first if you have it.

## Credits

Based on [Compact Notifications](https://github.com/Wheatlay/compact-notifications) by Wheatlay, where the original cards,
replies and muting come from. GPL-3.0.
