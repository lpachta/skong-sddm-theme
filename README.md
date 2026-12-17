# skong

A minimalistic [Hollow Knight: Silksong](https://www.teamcherry.com.au/) login theme for [SDDM](https://github.com/sddm/sddm), written in QML with Qt 6 (Theme API 2.0).

![skong login screen](skong.png)

## Features

- Full-screen wallpaper with SDDM's default background as a fallback
- Transparent, centered password field with a soft drop shadow
- User picker in the bottom bar with previous/next chevrons, backed by SDDM's user model
- Clock and login status messages

## Requirements

- SDDM built with Qt 6 (`sddm-greeter-qt6`)
- `Qt5Compat.GraphicalEffects` (used for the password field's drop shadow)
- `SddmComponents 2.0` (provided by SDDM)
- The [Cinzel](https://fonts.google.com/specimen/Cinzel) font (Regular and SemiBold) is bundled in `assets/fonts/` and loaded by the theme, so no system font installation is required

## Installation

Install the theme into SDDM's default theme directory:

```sh
sudo make install
```

For a custom `ThemeDir`, override `THEME_DIR`, e.g. `sudo make install THEME_DIR=/path/to/themes/skong`.
`DESTDIR` is also supported for staged installs. To remove an installed theme, use `sudo make uninstall` (or the same `THEME_DIR`/`DESTDIR` overrides).

Then select it in `/etc/sddm.conf` (or a drop-in in `/etc/sddm.conf.d/`):

```ini
[Theme]
Current=skong
```

If SDDM is configured with a different `ThemeDir`, install the theme there instead. System Settings → Login Screen can also be used to pick the theme on KDE Plasma.

## Configuration

`theme.conf` sets the background image, relative to the theme directory:

```ini
[General]
background=assets/background.png
```

A background configured through SDDM's own settings takes precedence.

## Development

Preview the greeter without logging out:

```sh
make test
```

This runs `sddm-greeter-qt6 --test-mode --theme .`.

In `Main.qml`, the `userPicker.debugUsers` flag switches the picker to mock users, which is handy when testing outside a real SDDM session.

## Credits and license

- Theme code: © 2026 Lukáš Pachta, licensed under [CC BY-SA 3.0](LICENSE).
- Hollow Knight: Silksong and its artwork are © Team Cherry. This is an unofficial fan theme and is not affiliated with Team Cherry.
- `assets/left_arrow.png` and `assets/right_arrow.png` are chevron icons extracted from [Font Awesome](https://fortawesome.github.com/Font-Awesome) by Dave Gandy.
- The UI uses [Cinzel](https://fonts.google.com/specimen/Cinzel) (Regular and SemiBold, SIL Open Font License, see `assets/fonts/OFL.txt`), bundled with the theme.
