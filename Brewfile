# macOS packages, installed with Homebrew by the post-packages hook in
# config.macos.toml (`brew bundle --no-upgrade`). mise's own `brew:` manager
# reimplements Homebrew, so the real Homebrew installs these. Casks Homebrew
# does not ship live in petamorikei/homebrew-tap.

# Taps. Homebrew loads formulae and casks from a non-official tap only once
# they are trusted; brew bundle records `trusted:` before it installs anything.
tap "alexstrnik/browserino", trusted: { casks: ["browserino"] }
# tart depends on softnet from the same tap.
tap "openai/tools", trusted: { formulae: ["tart", "softnet"] }

# Formulae
# Claude Code's shell (CLAUDE_CODE_SHELL in templates/claude-settings.json.tera).
brew "bash"
brew "bat"
brew "bitwarden-cli"
brew "btop"
brew "ccusage"
# Builds Open JTalk for vvsay (config.desktop.toml).
brew "cmake"
brew "coreutils"
brew "devcontainer"
brew "dua-cli"
brew "erdtree"
brew "fastfetch"
brew "fd"
brew "ffmpeg"
brew "ffmpegthumbnailer"
brew "fzf"
brew "gh"
brew "git"
brew "gitui"
brew "helix"
brew "hwatch"
brew "imagemagick"
brew "jnv"
brew "jq"
brew "lsd"
brew "marp-cli"
brew "mas"
brew "media-info"
brew "mise"
brew "mpv"
brew "onefetch"
brew "openai/tools/tart"
brew "pandoc"
brew "peco"
brew "pkgconf"
# Its skill is copied into ~/.claude/skills by the post-tools hook in config.toml.
brew "playwright-cli"
brew "poppler"
brew "procs"
brew "pueue"
brew "regclient"
brew "ripgrep"
brew "ripgrep-all"
brew "rsync"
brew "rustup"
brew "sheldon"
brew "silicon"
brew "spotify_player"
brew "tealdeer"
brew "terminal-notifier"
brew "timg"
brew "tmux"
brew "tokei"
brew "topgrade"
brew "tree"
brew "treemd"
brew "unar"
brew "uv"
brew "watchexec"
brew "webp"
brew "yazi"
brew "yt-dlp"
brew "zoxide"

# Casks
cask "affinity"
cask "alexstrnik/browserino/browserino"
cask "alfred"
cask "alt-tab"
cask "bartender"
cask "bettertouchtool"
cask "betterzip"
cask "bitwarden"
cask "chatgpt"
cask "codex"
cask "coteditor"
cask "crisp"
cask "cyberduck"
cask "dayflow"
cask "deskpad"
cask "discord"
cask "discord@canary"
cask "dropbox"
cask "firefox"
# The font of Ghostty and Zed, with the icons powerlevel10k, lsd, and yazi draw.
cask "font-meslo-lg-nerd-font"
cask "fuwari"
cask "ghostty"
cask "google-chrome"
cask "google-chrome@beta"
cask "google-chrome@canary"
cask "google-chrome@dev"
cask "iina"
cask "istat-menus"
cask "iterm2"
cask "karabiner-elements"
cask "keyboardcleantool"
cask "keycastr"
cask "ladybird"
cask "linear"
cask "microsoft-edge"
cask "mongodb-compass"
cask "mountain-duck"
cask "notion"
cask "obs"
cask "opendisplay"
cask "orbstack"
cask "parsec"
cask "qmk-toolbox"
cask "quicklook-video"
cask "responsively"
cask "screen-studio"
cask "smoothcsv"
cask "soulver"
cask "spacedrive"
cask "spotify"
cask "tableplus"
cask "tailscale-app"
cask "typora"
cask "utm"
cask "visual-studio-code"
cask "visual-studio-code@insiders"
cask "windows-app"
cask "zed"
cask "zoom"

# The hook sets these variables. brew drops environment variables without the
# HOMEBREW_ prefix before it reads the Brewfile, so they carry that prefix.
#
# Mac App Store apps fail to sign in on virtual machines, so the hook sets
# HOMEBREW_BREWFILE_MAS=1 only when the `physical` env is selected.
if ENV["HOMEBREW_BREWFILE_MAS"] == "1"
  mas "Authenticator App - OneAuth", id: 1142928979
  mas "Spark", id: 1176895641
  mas "Pixelmator Pro", id: 1289583905
  mas "Reeder Classic", id: 1529448980
  mas "EdgeView 3", id: 1580323719
  mas "Xcode", id: 497799835
  mas "LINE", id: 539883307
  mas "DaVinci Resolve", id: 571213070
end

# The hook sets HOMEBREW_BREWFILE_MAIN=1 only when the `main` env is selected.
if ENV["HOMEBREW_BREWFILE_MAIN"] == "1"
  cask "altserver"
  cask "voicepeak"
end

# The hook sets HOMEBREW_BREWFILE_WORK=1 only when the `work` env is selected.
# WithSecure installs without a subscription key: enter it once in the
# agent's Preferences > Subscription. Its command-line activator was rejected
# by wsadmind with an authorization error, with or without sudo, and the
# activation state has no documented place to check, so it is not automated.
if ENV["HOMEBREW_BREWFILE_WORK"] == "1"
  tap "petamorikei/tap", trusted: { casks: ["withsecure-elements-agent"] }
  cask "petamorikei/tap/withsecure-elements-agent"
  cask "anydesk"
  cask "github-copilot-app"
  cask "microsoft-office"
  cask "microsoft-teams"
  cask "onedrive"
  cask "rustdesk"
end

# Entries for machines without the `work` env. The hook sets
# HOMEBREW_BREWFILE_PERSONAL=1 only with the `secrets` env and without `work`,
# so the first apply on a new machine, which has neither yet, skips them.
if ENV["HOMEBREW_BREWFILE_PERSONAL"] == "1"
  cask "crossover"
  cask "ogdesign-eagle"
  cask "parallels@20"
  cask "steam"

  # Mac App Store apps, only on physical machines as above.
  if ENV["HOMEBREW_BREWFILE_MAS"] == "1"
    mas "UpNote", id: 1398373917
  end
end
