# Notification Stacks

Phone-style notifications for Windows 11, as a [Windhawk](https://windhawk.net/) mod.

![Notification cards at the top of a Windows desktop](screenshots/desktop.jpg)

Step away from your PC for a while and Windows plays back everything you missed, one banner at a time. This mod shows it
all at once, grouped by app.

## Two styles

**Glass**, inspired by iOS. Cards blur what's behind them and bend it at the edges.

![Glass cards stacking up by app](screenshots/glass.gif)

**Material**, inspired by Android. Solid, rounded cards with buttons in each app's own color.

![Material cards stacking up by app](screenshots/material.gif)

Both follow Windows' dark and light mode, or stay dark or light if you prefer.

![Both styles in dark and light mode](screenshots/themes.png)

## Features

* Notifications from the same app stack into one card, with the newest message and a count
* Everything you missed while the screen was off or the PC was locked shows up together, with one sound, and stays until you
  clear it
* Springy animations that match the style
* Two built-in chimes, or keep the Windows sound or use your own
* Chatty apps get quieter, then go silent until they calm down
* Skips Phone Link copies of messages you already got on your PC
* Reply, snooze or copy a login code right from the card
* Mute an app for 15 minutes, 1, 8 or 24 hours, or for good
* Chat formatting: \*\*bold\*\*, \*italic\*, \_\_underline\_\_, \~\~strike\~\~ and \`code\` show formatted
* Put the cards in any corner, or at the top or bottom middle
* Change the size, colors, sounds and animations, or set rules per app
* Optional notification history (off by default, saved unencrypted on your PC)

![Cards with a reply box, a copy code button and a reminder](screenshots/buttons-replies-codes.png)

Click a card to open the notification. Hover over it and two buttons show beside it: × (close) and a moon (mute). Closed and stacked notifications
stay in the notification center. Reminders, alarms and calls get a colored outline and stay until you handle them.

Glass cards don't show up in screenshots, screen sharing or streams. If you need them to, use Material, or set *Cards are
made of* to *Windows' blur* or *Solid*.

## Install

1. Install [Windhawk](https://windhawk.net/).
2. Search for *Notification Stacks* and install it.

If it doesn't show up, get [Windhawk 2.0 beta](https://github.com/ramensoftware/windhawk/releases/tag/2.0.0-beta.1) and
turn on *Show external mods* in the settings. You can also paste [`notification-stacks.wh.cpp`](notification-stacks.wh.cpp)
into a new mod and compile it yourself.

Turn off Compact Notifications first if you have it. The two can't run at the same time.

## In more detail

### Glass and Material

Glass cards come in three looks, under *Cards are made of*:

* **Lens** (default): blurred glass with bent edges. Lens cards don't show in screenshots, recordings, screen sharing or
  streams.
* **Windows' blur**: a plainer blur that does show in all of those. The lens also falls back to it when it can't see the
  screen, for example over Remote Desktop.
* **Solid**: plain black or white.

Glass cards are always solid on Windows 10, on battery saver, with high contrast, or with transparency effects turned off.

The lens looks at the screen only while cards show, and nothing it sees is saved or sent anywhere. That includes a
reminder or missed notifications you leave open: the lens keeps drawing until they're gone. *Windows' blur* and Material cards never read the screen.

Material cards are near-black or light gray. The main button and the count take the color of the app's icon. You can also
tint the cards with your Windows accent color. They always show in screenshots and streams.

### Sounds

Pick a sound in the settings and press Save to hear it.

A second notification from the same app within a minute plays at 30% volume, and more in quick succession are silent. A
minute of quiet brings the full volume back, and so does opening or answering a card. Reminders, alarms and calls are
never turned down.

Windows' own sound settings still count: an app with its sound turned off there stays silent.

### How long a card stays

As long as the original notification would. Windows sets this in *Settings > Accessibility > Visual effects > Dismiss
notifications after this amount of time*.

The ones you missed stay until you open or close them. The round button at the end of the stack closes them all, except
reminders, alarms and calls. To let them leave by themselves, turn off *Keep missed notifications until cleared*.

### Notification history

Set *Keep for (days)* to keep a list of your notifications and what became of each one: shown, muted, or skipped as a
Phone Link copy, for example. Older entries are removed after that many days.

It is a SQLite database, and its `recent` view lists the newest first. In a regular Windhawk install it is here:

`C:\ProgramData\Windhawk\Engine\ModsWritable\mod-storage\notification-stacks\history-<your account's SID>\notification-history.db`

Only your Windows account and administrators can open it. It isn't encrypted, and it holds the full text of your
notifications, including one-time codes. Turning the history off keeps the file, so delete it yourself if you don't want
it.

### How it works

Windows shows one banner at a time and makes the next ones wait. The mod makes cards from the notification database as
soon as a notification arrives, and moves Windows' own banner off the screen. Clicks and replies on a card go to that
hidden banner, or to the notification center while the banner is still waiting, so every app action works as before.
Turning the mod off brings the original banners back.

## Limitations

* When Windows holds back banners, for example during a full-screen app, there are no cards either. Apps you allow through
  *Do not disturb* still get theirs.
* Progress bars and large images aren't shown.
* Pressing a button on a card whose banner is still waiting takes the keyboard focus for a second or two, because the mod
  opens the notification center off the screen. A full-screen game may minimize.
* The reply box is simple: typing, Backspace, Ctrl+Backspace, Ctrl+V, Enter to send and Esc.
* Timed mutes end when Explorer or the mod restarts. Apps muted for good come back with *Unmute apps muted for good* in the
  settings.
* A phone copy that comes more than 10 seconds apart, or with different text, still gets its own card. With *Notification
  sound* set to *As Windows plays it*, both sounds play.
* Apps that bring their own sound file play it through Windows, so the chimes and the quieter repeats don't apply to them.
* Pictures from the web aren't downloaded. The card shows the app's icon instead.

## Credits

Based on [Compact Notifications](https://github.com/Wheatlay/compact-notifications) by Wheatlay, where the original cards,
replies and muting come from. GPL-3.0.
