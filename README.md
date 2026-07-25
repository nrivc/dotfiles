# Nelson's Dotfiles

Personal configuration files for my Linux setup (currently Linux Mint, moving toward openSUSE Tumbleweed / Niri + Noctalia). Managed with [GNU Stow](https://www.gnu.org/software/stow/) for symlink-based deployment, plus git submodules for third-party themes and icon sets.

## Structure

Each top-level folder is a Stow "package" that mirrors the exact path it should occupy under `$HOME`.

```
dotfiles/
├── niri/.config/niri/config.kdl
├── nano/.nanorc
├── foot/.config/foot/foot.ini
├── fontconfig/.config/fontconfig/conf.d/99-inter-features.conf
├── wallpapers/.local/share/wallpapers/
├── zsh/
│   ├── .zshrc
│   └── .config/zsh/plugins/
│       ├── zsh-autosuggestions/       (submodule)
│       └── zsh-syntax-highlighting/   (submodule)
├── themes/sunrise/                    (submodule, my fork)
├── icons/gruvbox-plus/                (submodule)
├── stylus/wikipedia-styles.json       (backup only, not stowed — see below)
└── install.sh
```

## Requirements

- `git`
- `stow`
- `zsh` (if you want it as your default shell)

On openSUSE Tumbleweed:

```bash
sudo zypper install git stow zsh
```

On Void Linux:

```bash
sudo xbps-install git stow zsh
```

## Installation on a new machine

Clone the repository together with its submodules:

```bash
git clone --recurse-submodules https://github.com/<your-username>/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

If you already cloned without `--recurse-submodules`, fetch them afterward:

```bash
git submodule update --init --recursive
```

The `install.sh` script will:

1. Check that `stow` is installed.
2. Symlink every package (`niri`, `nano`, `foot`, `fontconfig`, `wallpapers`, `zsh`) into `$HOME`.
3. Optionally set `zsh` as your default shell.
4. Print a reminder about the Stylus styles, since those can't be symlinked.

## Adding new dotfiles later

1. Place the file inside a package folder, mirroring its real path under `$HOME`.
   Example: a new `kitty` config would go in `kitty/.config/kitty/kitty.conf`.
2. If it's a brand-new package, run `stow <package-name>` from the repo root to create the symlink.
3. Commit and push as usual: `git add`, `git commit`, `git push`.

If the file already exists for real (not yet a symlink) in `$HOME`, move it into the repo first — Stow will refuse to overwrite a real file, so you'll get a warning instead of silent data loss.

## Third-party themes and icons

The GTK theme (`themes/sunrise`, my fork of Sunrise GTK) and the icon set (`icons/gruvbox-plus`) are tracked as git submodules rather than copied in directly, so upstream history is preserved and updates can be pulled with:

```bash
git submodule update --remote themes/sunrise
git submodule update --remote icons/gruvbox-plus
```

They still need to be linked into the right system location manually (e.g. `~/.themes/` and `~/.icons/`), since that varies by distro and isn't a straight Stow package.

## Zsh plugins

`zsh-autosuggestions` and `zsh-syntax-highlighting` are also submodules, sourced directly from `.zshrc`:

```zsh
source ~/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
```

## Stylus styles (Wikipedia / Wiktionary)

Stylus stores styles in the browser's internal storage, not as files on disk, so they can't be symlinked. The `stylus/wikipedia-styles.json` file is just a backup exported from Stylus's management panel. To restore it on a new machine:

1. Install the Stylus browser extension.
2. Open Stylus's management page → **Import**.
3. Select `stylus/wikipedia-styles.json` from this repo.
