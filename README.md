# gothi-timesync

A module for [gothi](https://github.com/n900-resurrection/n900-gothi): the entry **Sync time** in the menu **Modules** shows the clock of the phone; **OK** sets the clock (and the hardware clock) over NTP with [ntp-sync](https://github.com/n900-resurrection/nokia-n900-apps/tree/master/apps/ntp-sync) and shows what it did, **Up/Down** scroll the output.

| before | after |
|---|---|
| ![Sync time, ready](screenshots/ready.png) | ![Sync time, done](screenshots/done.png) |

*(Screenshots are rendered on a computer with the same code and made-up output.)*

The phone has a flat clock battery and no operator time, so the clock is wrong after every restart and TLS stops working; `ntp-sync` already does this when a network comes up, the module is the button for doing it by hand.

It has no code: `module.json` is the kind `action` with the command that runs `ntp-sync` through `sudo gainroot` (the way every Maemo application gets root: the user may run it without a password), `info` shows the date, and the deed `time_sync` gives the dolphin 3 XP.
