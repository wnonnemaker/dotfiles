# New machine setup (instructions for Claude)

You are setting up a new laptop to match Will's main machine. This file was
generated on that machine on 2026-12-30. Work through the steps in order, check
each one, and **ask Will before doing anything marked (ASK)**.

## Reference machine

| | |
|---|---|
| OS | Arch Linux, kernel `linux`, GRUB on UEFI, ext4 root, zram swap (`zram-generator`) |
| Hardware | Desktop: AMD Ryzen 5 3600, NVIDIA RTX 2060 Super, Intel AX200 Wi‑Fi |
| Session | No display manager. Log in on a TTY; `.bash_profile` runs `startx`, which runs `i3` from `.xinitrc` |
| Desktop | i3-wm + i3blocks + picom + dunst + dmenu, alacritty terminal, Brave browser |
| Audio | pipewire + wireplumber (+ pulse/alsa/jack shims) |
| Shell | bash, vi mode, neovim as editor |
| User | `will`, groups `wheel i2c` |

The new machine is a **laptop**, so don't copy the hardware-specific parts as they are (see step 2).

## 1. Prerequisites

Assume a base Arch install with a `will` user that can use `sudo`, networking, and `git` + `base-devel`.

```bash
mkdir -p ~/system
git clone git@github.com:wnonnemaker/dotfiles.git ~/system/dotfiles   # needs the SSH key (step 7); use https if it isn't there yet
```

Install `yay` (AUR helper) if it's missing:

```bash
git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin && (cd /tmp/yay-bin && makepkg -si --noconfirm)
```

## 2. Packages

Lists live in `packages/`:

- `packages/pacman.txt`: explicitly installed repo packages (hardware-neutral)
- `packages/aur.txt`: AUR packages
- `packages/pacman-desktop-hardware.txt`: specific to the desktop. **Don't install blindly.**

```bash
sudo pacman -S --needed - < ~/system/dotfiles/packages/pacman.txt
yay -S --needed - < ~/system/dotfiles/packages/aur.txt
```

Hardware substitutions for the laptop. Check with `lscpu`, `lspci | grep -iE 'vga|3d|net'`:

| Desktop package | Laptop equivalent |
|---|---|
| `amd-ucode` | `amd-ucode` on AMD CPUs, `intel-ucode` on Intel. Then regenerate the GRUB config |
| `nvidia-open nvidia-utils` | Only if the laptop has an NVIDIA GPU. Otherwise `mesa vulkan-radeon` (AMD) or `mesa vulkan-intel` (Intel) |
| `cuda cudnn` | Only with an NVIDIA GPU, and only if Will wants CUDA (ASK) |
| `xf86-video-vesa` | Skip |
| `ddcutil` (brightness via external-monitor DDC) | `brightnessctl`. Change the `XF86MonBrightnessUp/Down` bindings in `.config/i3/config` (~line 164) to `brightnessctl set +10%` / `brightnessctl set 10%-` |

Also add for the laptop: `brightnessctl`, `tlp` (enable `tlp.service`), and `acpi` (the i3blocks battery block needs it, see step 6).

Some packages only make sense on the desktop/server. Ask before installing these (ASK): `plex-media-server`, `postgresql`, `cuda`, `cudnn`, `hplip-plugin`/`foo2zjs-nightly` (home printer drivers).

## 3. Dotfiles

```bash
bash ~/system/dotfiles/link.sh
```

This symlinks every config in the repo into `$HOME` (existing files are backed up as `*.pre-dotfiles`). On the reference machine `.config/picom` was not linked yet; `link.sh` links it.

## 4. Services

System services (`sudo systemctl enable --now ...`):

```
NetworkManager bluetooth cups.socket docker fstrim.timer systemd-timesyncd nix-daemon mullvad-daemon
```

Optional (ASK): `plexmediaserver`.

User services (`systemctl --user enable --now ...`):

```
pipewire.socket pipewire-pulse.socket wireplumber syncthing
```

`openclaw-gateway.service` is also a user service on the reference machine. It's created by the `openclaw` setup itself (`~/.config/systemd/user/openclaw-gateway.service`), so run openclaw's onboarding instead of copying the unit (ASK).

Groups and the firewall:

```bash
sudo usermod -aG docker will          # docker without sudo
sudo ufw enable                       # ufw is installed; check rules with Will first if unsure
```

Only on a machine that uses ddcutil: `sudo usermod -aG i2c will` and load `i2c-dev` (`echo i2c-dev | sudo tee /etc/modules-load.d/i2c.conf`).

## 5. Language toolchains

- **OCaml:** `opam init -y && opam switch create default ocaml-base-compiler.5.5.0 && opam install -y utop`. `.bashrc` already sources opam-init.
- **Node:** `nodejs npm` come from pacman. `NPM_CONFIG_PREFIX=~/.npm-global` is set in `.bashrc`. There are no global npm packages on the reference machine.
- **Python:** `python-pip python-virtualenv`; the projects use per-project `.venv`s.
- **Nix:** the `nix` package plus `nix-daemon`; `.config/nix/nix.conf` turns on flakes. No profile packages installed.
- **Racket, CLISP, Go** (`GOPATH=~/.go`): racket/clisp come from pacman. Install `go` if Will wants it (the nvim go ftplugin exists, but go wasn't explicitly installed).
- **Neovim:** plugins come from lazy.nvim and are pinned by `lazy-lock.json`. Open `nvim` once (or run `nvim --headless "+Lazy! restore" +qa`). `telescope-fzf-native` needs `make` (base-devel). There's no LSP/Mason config.

## 6. Things not in this repo (fill the gaps)

The reference machine has these, but they live outside the dotfiles repo, so a fresh clone won't have them:

| Item | What it is | What to do |
|---|---|---|
| `i3-floatterm-focus` (in this repo) | Opens `~/projects/software/pyubix/.venv/bin/ubix-chat` when no floatterm exists | Works once pyubix is set up (row below) |
| `~/.local/bin/blu` | Compiled binary | ASK where it comes from |
| `~/.local/bin/muxtalk`, `ubix`, `wordadder`, `convert_iphone_photos.sh` | Symlinks into Will's own projects under `~/projects/software/` (`muxtalkcli`, `ubix`/`pyubix`, `wordaddercli`) | Clone those projects (ASK for the repos), build the `pyubix` venv, then recreate the symlinks |
| `~/system/scripts/vpn-toggle.sh`, `syncdotfiles.sh` | Bound in the i3 config / for syncing | Copy from the old machine |
| `~/system/nerd-dictation` (+ 68 MB vosk model in `model/`) | Voice dictation, bound to `$mod+Shift+n/m` | `git clone https://github.com/ideasman42/nerd-dictation ~/system/nerd-dictation`, `pip install --user vosk` (or a venv), download a vosk model into `model/`, and put `nerd-dictation` on PATH. **Note:** on the reference machine `nerd-dictation` isn't on PATH and `vosk` isn't installed, so this binding is currently broken there too |
| `i3blocks-battery` | Referenced by `.config/i3blocks/config` but **doesn't exist anywhere** | Write one for the laptop (`acpi -b` or `/sys/class/power_supply/BAT*`), in the style of the other `.local/bin/i3blocks-*` scripts, and add it to the repo |
| `i3-toggle-bar`, `numlockx` | Referenced in the i3 config; missing on the reference machine too | `numlockx` is in the repos; `i3-toggle-bar` needs writing or the binding removed (ASK) |
| `~/system/servarr` | docker-compose media stack (desktop/server only) | Skip unless Will asks |
| Wallpaper | i3 config runs `feh` on `~/desktop/downloads/nixconf/modules/desktop/assets/underwater.png` | Copy the image over or change the path |

## 7. Secrets and keys (Will must transfer these; never put them in the repo)

Ask Will to move these over a secure channel (USB, `scp`, localsend, which is installed):

- `~/.ssh/id_ed25519` (+ `.pub`). Needed for GitHub and the `connlinode` / deploy aliases in `.bashrc`. `chmod 600`.
- GPG secret key `DD4137B6` (Will Nonnemaker <wnonnemaker@gmail.com>, expires 2027-10-22): on the old machine `gpg --export-secret-keys --armor DD4137B6 > key.asc`, then `gpg --import key.asc` on the new one and set trust to ultimate.
- `~/.password-store/` (encrypted with that GPG key). neomutt reads `pass show ubixsoftware.com/email/will`.
- `~/.secrets`: sourced by `.bashrc`, exports `DEEPSEEK_API_KEY`, `ANTHROPIC_API_KEY`, `MOONSHOT_API_KEY`. `chmod 600`.
- `~/.openclaw/` config (or redo openclaw onboarding).
- Mullvad: `mullvad account login` (Will provides the account number).
- Syncthing: pair the new device with the existing ones in the web UI (http://localhost:8384). `.stignore` in this repo shows the sync scope.

## 8. Verify

- [ ] Log in on a TTY → X and i3 start; the i3blocks bar shows every block with no errors
- [ ] `alacritty`, `nvim` (plugins load), `tmux` work
- [ ] Audio: `wpctl status`; volume keys work
- [ ] Brightness keys work (brightnessctl)
- [ ] `pass show ubixsoftware.com/email/will` decrypts; `neomutt` opens the inbox
- [ ] `ssh -T git@github.com` authenticates
- [ ] `docker run --rm hello-world` works without sudo
- [ ] `mullvad status`, `syncthing` reachable, `utop` starts

Then tell Will what you skipped and what still needs his input.
