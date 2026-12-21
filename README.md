# omarchy-config

My [Omarchy](https://omarchy.org) desktop configuration, to get it back on a machine where
Omarchy has just been installed.

## Install

```bash
git clone https://github.com/nsklaus/omarchy-config ~/Sources/omarchy-config
~/Sources/omarchy-config/config install
```

The script:

1. offers to remove the apps and web apps that ship with Omarchy, and uninstalls tmux and
   Herdr;
2. installs the [omarchy-switcher](https://github.com/nsklaus/omarchy-switcher),
   [hyprland-touchpad-zoom](https://github.com/nsklaus/hyprland-touchpad-zoom) and
   [Removable Drives](https://github.com/Wian47/omarchy-removable-drives) plugins;
3. copies the files in `home/` to the home folder. The ones it replaces are kept in
   `~/omarchy-config-backup/`;
4. installs the extra themes listed in `themes`, applies the theme, wallpaper and
   transparency noted in `appearance`, then restarts the shell.

## What's inside

- **Desktop** (`hypr/`): shortcuts, click to focus, three-finger drag, zoom, borders,
  transparency. `monitors.lua` sets the scale of a screen named `eDP-2`: adapt it to your
  machine (`hyprctl monitors` gives the name).
- **Bar and menus** (`omarchy/`): layout, tighter spacing, no dock, no automatic
  screensaver or lock.
- **Wallpapers** (`Pictures/backgrounds/`) and **themes** (`themes`): the ones I use.
- **Sound** (`wireplumber/`): the computer sets the volume of the Marshall Acton II
  Bluetooth speaker.
- **Terminal**: `.bashrc`, without the tmux and Herdr aliases.
- **Programs**: settings for `mpv`, `lf` and `newsboat`, which you install yourself. The
  `mpv` scripts, fonts and icons come from their respective authors. For `newsboat`, a
  filter removes shorts and videos that aren't available yet from YouTube feeds: in
  `urls`, write `filter:ytf:` before the address.
- **Text**: bold everywhere, size 12 in the terminal (foot).

No programs and no personal data: only settings. The comments in the settings files are in
French.

## The `config` script

Run it from the repository:

```bash
cd ~/Sources/omarchy-config
./config push
```

| Command | Effect |
|---|---|
| `./config install` | sets everything up on a fresh Omarchy |
| `./config push [message]` | copies this machine's settings, shows what changed, asks for confirmation, then sends it to GitHub |
| `./config pull` | gets the version on GitHub and puts it in place |
| `./config list` | the tracked files, and which ones changed |
| `./config check [path]` | what isn't tracked in a folder, or in every tracked folder |
| `./config add <path>` | tracks a file, or every file in a folder |
| `./config remove <path>` | stops tracking it, leaving the original alone |
| `./config save` | copies into the repository, sends nothing |

Paths are those of the real files, for example `~/.config/mpv`.

- `add` and `remove` go out with the next `push`.
- The current wallpaper and theme are added on every `push`, and stay there. To take a
  wallpaper out: `remove`. For a theme: delete its line in `themes`.
- A file created later in a tracked folder isn't added on its own: `check` shows it.
- `pull` replaces the machine's settings. The old ones are kept in
  `~/omarchy-config-backup/`. It doesn't install the plugins; `install` does.
- To `push` from another machine, first sign in with `gh auth login` and give git your name
  and address.
- A removed file stays in GitHub's history if it was already sent.
