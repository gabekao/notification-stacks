# Notification Stacks

A [Windhawk](https://windhawk.net/) mod that replaces Windows 11 notification banners with compact cards that behave
like a phone's.

![Two stacks of cards](screenshots/corner-two-apps.png)

It is a fork of [Compact Notifications](https://github.com/Wheatlay/compact-notifications) by Wheatlay, which does the
cards themselves. This fork adds:

* **Stacks**: notifications that keep coming from one app fold into a single card with a small *+N* count.
* **One batch after the screen was off**: instead of Windows showing what you missed one notification at a time,
  everything that arrived while the screen was off shows together, stacked by app, with one sound.
* **Notification cooldown**: an app that keeps sending gets quieter, then silent, until it has been quiet for a minute.
* **Start menu icons** for apps whose notifications carry no image.
* **Top and bottom middle** positions.

## Install

Until the mod is in the Windhawk catalog: in Windhawk choose *Create a new mod*, replace the editor's contents with
[`notification-stacks.wh.cpp`](notification-stacks.wh.cpp) and press *Compile Mod*. Turn off Compact Notifications
first if you have it; the two can't run together.

## In this repository

* `notification-stacks.wh.cpp`: the mod. Its header comment has the full description and settings.
* `compact-notifications-original.wh.cpp`: Compact Notifications 1.2 as published, to diff against.
* `Send-NotificationBurst.ps1`: sends test notifications in bursts (several apps, in-place replacement).

## License

GPL-3.0, as the original.
