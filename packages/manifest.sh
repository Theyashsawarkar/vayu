# Sourced (not run) by install.sh and vayu-verify: everything about this
# system that isn't a package list or a file -- services, masks, groups,
# user-level tools. One list for both, so what gets set up and what gets
# checked can't drift apart. Package lists stay in pacman.txt / aur.txt.

# System units enabled and started now.
SYSTEM_UNITS_NOW=(
  NetworkManager.service
  bluetooth.service
  docker.socket             # docker starts on first use, not at boot
  power-profiles-daemon.service
  earlyoom.service          # closes the biggest memory hog before a freeze (/etc/default/earlyoom)
  vayu-swapfile.service     # keeps the 8 GiB disk swapfile there and on (/etc/vayu/ensure-swapfile)
  systemd-timesyncd.service
  fstrim.timer
  ufw.service
  paccache.timer            # weekly: keep the last 3 versions in pacman's cache
  systemd-boot-update.service  # copies a newer systemd-boot to the ESP at boot
)
# System units enabled only: they take over the console (greetd) or only
# matter at boot (vt-palette, enabled by greeter/apply.sh).
SYSTEM_UNITS_ENABLE=(
  greetd.service
  vt-palette.service
)
# Must stay disabled (docker.service pulled NetworkManager-wait-online into
# every boot; sddm is the login manager greetd replaced).
SYSTEM_UNITS_DISABLED=(
  docker.service
  sddm.service
)
# Hibernate corrupted the amdgpu resume on the Acer this was built on, and
# this setup configures no resume device anyway (docs/ARCHITECTURE.md,
# "Lid-close, suspend vs hibernate"); NvPCR units fail without a systemd
# initramfs.
SYSTEM_UNITS_MASKED=(
  systemd-hibernate.service systemd-hybrid-sleep.service
  systemd-suspend-then-hibernate.service hibernate.target hybrid-sleep.target
  suspend-then-hibernate.target
  systemd-tpm2-setup-early.service systemd-pcrproduct.service
  systemd-pcrlogin@.service
  # systemd-oomd kills whole cgroups, and sway and every app share one
  # (session-N.scope): it would close the desktop. earlyoom replaces it.
  systemd-oomd.service systemd-oomd.socket
)

# User units enabled and started now.
USER_UNITS_NOW=(
  wallpaper.timer
  tmux-autosave.timer
  vishvakarma-snapshot.timer  # the agent stack's daily trail (vishvakarma stats)
  batsignal.service
  battery-warning-dismiss.service
  battery-limit-watch.service
  mpd.service               # the music daemon nāda plays through
  ydotool.service           # ydotoold, for ydotool key/type in pickers
)
# User units enabled only: they start with sway (WantedBy=sway-session.target).
# swayidle, swaylock-on-sleep and sway-audio-idle-inhibit are started by
# sway's own config, so they're not listed.
USER_UNITS_ENABLE=(
  update-check.service
)

# Directories under ~ that must be real directories, never stow "folded"
# links into the repo. Stow links a whole directory when it doesn't exist
# yet, which on a fresh machine meant everything apps write there went
# into ~/dotfiles: nvim's plugins via ~/.local/share, systemctl --user's
# .wants links via ~/.config/systemd/user, Claude Code's settings via
# ~/.claude, TPM plugins via ~/.tmux, GTK bookmarks via gtk-3.0. Taken
# from this machine, where they were real because they existed first.
STOW_REAL_DIRS=(
  .claude
  .config .config/gtk-3.0 .config/gtk-4.0 .config/systemd .config/systemd/user
  # Drop-in dirs must be real: systemd ignores a *.service.d that is a symlink
  # (stow folds it into one), so mpd's prepare-dirs.conf never applied.
  .config/systemd/user/mpd.service.d
  .config/systemd/user/waybar.service.d
  # Background daemons from other repos, moved into background.slice.
  .config/systemd/user/narada.service.d
  .config/systemd/user/vesha.service.d .config/systemd/user/vishvakarma.service.d
  .config/systemd/user/ekatva.service.d .config/systemd/user/sutradhar.service.d
  .local .local/bin .local/share .local/share/applications .local/state
  # vishvakarma fragments: other tools drop theirs here too, so never a link into this repo.
  .local/share/vishvakarma.d
  .tmux .tmux/scripts
  .gradle
)

# Vayu's own tools, each its own repo (github.com/Theyashsawarkar/<name>),
# installed and updated by kosha (install.sh setup_kosha; `kosha list`).
# Vyom and its tools replace wofi and nwg-bar: apps, calculator, clipboard,
# emoji, Wi-Fi + hotspot, Bluetooth, Docker, notifications, YouTube,
# keybindings, battery, power menu, quick settings. Then the music and video
# players, approvals for AI agents (dvarapala) and the system's password
# prompts (pramana), pull requests, mail and chat, ports, Docker.
KOSHA_PACKAGES=(
  vyom dvara ganit smriti bhava tarang setu patra akashvani mudra urja vishram kendra darpana
  nada drishya dvarapala pramana sangam pranali narada pattan nauka darshan vesha varna vinyasa vishvakarma sutradhar dhanvantari
)

# Supplementary groups for the installing user.
#   docker  run docker without sudo
#   input   /dev/uinput, which ydotoold needs (ydotool's 80-uinput.rules)
USER_GROUPS=(docker input)

# Firewall: ufw denies incoming by default; ports to open go here (none:
# ekatva reaches the phone through its tunnel).
UFW_ALLOW=()

# Homebrew formulae (gh lives here rather than as github-cli).
BREW_FORMULAE=(gh)

# zsh plugins/theme cloned into oh-my-zsh's custom dir: "url dest".
ZSH_CLONES=(
  "https://github.com/romkatv/powerlevel10k.git themes/powerlevel10k"
  "https://github.com/zsh-users/zsh-autosuggestions plugins/zsh-autosuggestions"
  "https://github.com/zsh-users/zsh-syntax-highlighting.git plugins/zsh-syntax-highlighting"
)

# GTK theme as GNOME-aware apps read it (dconf), on top of settings.ini.
DCONF_SETTINGS=(
  "/org/gnome/desktop/interface/gtk-theme 'catppuccin-mocha-mauve-standard+default'"
  "/org/gnome/desktop/interface/color-scheme 'prefer-dark'"
  "/org/gnome/desktop/interface/icon-theme 'candy-icons'"
  # The UI font every GTK app and the browsers' tabs, menus and toolbars use.
  # Pinned so a settings tool can't leave it at another size (it was once 24).
  "/org/gnome/desktop/interface/font-name 'Adwaita Sans 11'"
)
