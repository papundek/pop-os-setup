# Pop!_OS Setup

My personal Pop!_OS 26.04 (COSMIC) setup. After a fresh install, one script
restores my packages, shell, prompt, terminal, fonts, and apps.

## Rebuild on a fresh install

1. Install Pop!_OS 26.04 and connect to the internet.
2. Get Git, then clone this repo:

   ```bash
   sudo apt install git
   git clone https://github.com/papundek/pop-os-setup.git
   cd pop-os-setup
   ```

   If the repo is private, install `gh` first (`sudo apt install gh`) and run
   `gh auth login` before cloning.

3. Run the bootstrap (asks for the sudo password; the font download is large,
   so the first run takes a while):

   ```bash
   ./bootstrap.sh
   ```

4. Do the manual steps below.

## What the bootstrap does

1. Updates the system (`apt update`, `apt upgrade`).
2. Installs everything in `packages/apt.txt`: terminal tools (zsh, eza, bat,
   ripgrep, fd, htop), dev tools (Python extras, cmake, gdb, JDK, Node.js,
   npm, rustup), kitty, Starship and wl-clipboard.
3. Copies my config files from `dotfiles/` into place.
4. Downloads the Nerd Fonts listed in `packages/fonts.txt`.
5. Installs the Rust toolchain (`rustup default stable`).
6. Installs Proton VPN, Proton Pass and Proton Mail.
7. Installs Claude Desktop (beta) from the official Anthropic apt repository.

## Repo layout

| Path | What it is |
|---|---|
| `bootstrap.sh` | The main script |
| `packages/apt.txt` | Packages to install, one per line |
| `packages/fonts.txt` | Nerd Fonts to download, one per line |
| `dotfiles/zshrc` | Becomes `~/.zshrc` |
| `dotfiles/starship.toml` | Becomes `~/.config/starship.toml` |
| `dotfiles/kitty/` | Becomes `~/.config/kitty/` |
| `scripts/install-proton-vpn.sh` | Adds Proton's apt repo and installs the VPN |
| `scripts/install-proton-deb.sh` | Installs Proton Pass/Mail from Proton's own download, after checking the checksum |
| `scripts/install-claude-desktop.sh` | Adds the Anthropic apt repo and installs Claude Desktop |

## Manual steps after the bootstrap

- Make zsh the default shell: `chsh -s "$(which zsh)"`, then log out and in.
- Log in to GitHub: `gh auth login`, then set the Git identity:
  `git config --global user.name "..."` and `git config --global user.email "..."`.
- Choose a Nerd Font in COSMIC Terminal's settings (kitty gets its font from its config).
- The kitty shortcut (Super+T) is restored by the bootstrap. If it is missing after a rebuild, add it in Settings > Input Devices > Keyboard > Custom, with the command `kitty`.
- Sign in to the Proton apps.
- Pick a COSMIC theme in Settings > Desktop > Appearance (theme is not tracked here).

## Installed by hand, not yet automated

- Google Chrome (.deb)
- The Grok and ChatGPT apps
- Flatseal (Flatpak)

## Things to know

- **Re-running the bootstrap overwrites** `~/.config/starship.toml` and the kitty
  config with the repo versions. Edit the copies in `dotfiles/` (or copy your
  changes back into the repo first), then run the bootstrap.
- `~/.zshrc` is backed up with a numbered suffix each run (`.zshrc.~1~`).
- Ubuntu names some commands differently: `bat` is `batcat`, `fd` is `fdfind`.
  The `cat` alias in `dotfiles/zshrc` points to `batcat`; use `\cat` for the real one.
- `fcitx5` and `info` can't be removed, because the `pop-desktop` package depends on them.
- Kitty's `background_blur` setting has no effect on COSMIC at the moment
  (the compositor doesn't offer it), so only transparency works.
- Never run `apt autoremove` without simulating it first (`sudo apt autoremove -s`).

## Adding things

- A package: add a line to `packages/apt.txt`.
- A font: add its Nerd Fonts release name to `packages/fonts.txt`.
- Then commit and push.

## Warning: removing packages

Do not remove `im-config` or `fcitx5-config-qt`. Removing them broke login on this
machine twice (an error about `/usr/share/im-config/initializer` at boot). The bootstrap
deliberately has no removal step. Simulating a removal with `apt remove -s` does not catch
this kind of problem, so reboot after any removal before trusting it.

## Tested

The bootstrap was run on a clean Pop!_OS 26.04 install in a virtual machine on 2026-12-16.
