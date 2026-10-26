{

  cli-core = {
    description = "Baseline CLI toolbox present on every machine.";
    software = [
      "git"
      "openssh"
      "curl"
      "wget"
      "ripgrep"
      "fd"
      "jq"
      "bat"
      "eza"
      "fzf"
      "zoxide"
      "starship"
      "fastfetch"
      "btop"
      "htop"
      "tealdeer"
      "direnv"
      "tmux"
      "gnupg"
      "git-lfs"
      "delta"
      "age"
      "openssl"
      "zsh"
    ];
  };

  cli-extras = {
    description = "Nice-to-have CLI utilities beyond the core.";
    software = [
      "bottom"
      "bandwhich"
      "du-dust"
      "dua"
      "duf"
      "hyperfine"
      "ncdu"
      "procs"
      "jaq"
      "ouch"
      "glow"
      "mtr"
      "lsof"
      "gdu"
      "tig"
      "tokei"
      "yq"
      "just"
      "tree"
      "file"
      "rsync"
      "trash-cli"
      "gum"
      "gping"
      "hexyl"
      "jless"
      "viu"
      "chafa"
      "doggo"
      "taskwarrior"
      "khal"
      "rclone"
      "sd"
      "entr"
      "watchexec"
      "mprocs"
      "pueue"
      "navi"
      "broot"
      "fx"
      "gron"
      "jc"
      "fq"
      "television"
      "pandoc"
      "graphviz"
      "presenterm"
      "croc"
      "magic-wormhole"
      "termscp"
      "asciinema"
      "vhs"
      "onefetch"
      "glances"
      "trippy"
      "lnav"
      "lazyjournal"
      "angle-grinder"
      "kalker"
      "buku"
      "timewarrior"
      "ttyd"
      "gpg-tui"
      "dooit"
    ];
  };

  nix-dev = {
    description = "Nix development and maintenance tooling.";
    software = [
      "nix-output-monitor"
      "deadnix"
      "alejandra"
      "just"
      "nh"
    ];
  };

  dev-langs = {
    description = "Language toolchains and build systems.";
    software = [
      "go"
      "rustup"
      "bun"
      "nodejs"
      "python"
      "php"
      "gcc"
      "gnumake"
      "cmake"
      "meson"
      "gopls"
      "binutils"
      "composer"
      "phpactor"
      "yarn"
      "intelephense"
    ];
  };

  dev-tools = {
    description = "Day-to-day development helpers and clients.";
    software = [
      "gh"
      "lazygit"
      "lazydocker"
      "devenv"
      "claude-code"
      "opencode"
      "codex"
      "herdr"
      "wakatime-cli"
      "git-credential-manager"
      "httpie"
      "insomnia"
      "postman"
      "bruno"
      "jupyter"
      "gh-dash"
      "gotools"
      "atuin"
      "zk"
      "android-tools"
      "comma"
      "difftastic"
      "git-cliff"
      "git-absorb"
      "gitleaks"
      "jujutsu"
      "glab"
      "meld"
      "xh"
      "curlie"
      "grpcurl"
      "websocat"
      "oha"
      "hey"
      "atac"
      "mkcert"
      "scc"
      "dasel"
      "miller"
      "sqlite"
      "sqlite-utils"
      "usql"
      "pgcli"
      "harlequin"
      "lazysql"
      "mods"
      "aichat"
      "tgpt"
    ];
  };

  dev-db = {
    description = "Database clients.";
    software = [
      "dbeaver"
      "mongodb-compass"
      "mongosh"
      "nosqlbooster4mongo"
    ];
  };

  dev-cloud = {
    description = "Cloud and Kubernetes tooling.";
    software = [
      "kubectl"
      "kubernetes-helm"
      "minikube"
      "terraform"
      "awscli"
      "google-cloud-sdk"
      "lens"
      "podman-desktop"
      "k9s"
      "kubectx"
      "stern"
      "dive"
      "skopeo"
      "helmfile"
      "kustomize"
      "trivy"
      "grype"
      "syft"
    ];
  };

  ides = {
    description = "Editors and IDEs beyond the adjudicated editor.";
    software = [
      "vscode"
      "micro"
      "goland"
      "phpstorm"
      "clion"
      "datagrip"
      "webstorm"
      "rustrover"
      "zed"
      "antigravity"
    ];
  };

  containers = {
    description = "Container and virtualisation runtimes.";
    software = [
      "docker"
      "docker-compose"
      "podman"
      "distrobox"
      "virt-manager"
      "podman-compose"
      "virt-viewer"
      "gnome-boxes"
    ];
  };

  media-suite = {
    description = "Media creation and consumption applications.";
    software = [
      "vlc"
      "celluloid"
      "gimp"
      "inkscape"
      "darktable"
      "blender"
      "ffmpeg"
      "amberol"
      "loupe"
      "viewnior"
      "gthumb"
      "krita"
      "audacity"
      "handbrake"
      "obs-studio"
      "playerctl"
      "spotify"
      "yt-dlp"
      "imagemagick"
      "cava"
      "davinci-resolve-studio"
      "termusic"
      "hypnotix"
      "blanket"
      "ffmpeg-full"
      "v4l-utils"
      "freetube"
      "spotify-player"
      "ncspot"
      "plex-desktop"
    ];
  };

  # Opt-in: Ghidra plus a JVM per headless MCP server is heavy, and the MCP
  # servers only load in projects set up with `re-init`. Add
  # "reverse-engineering" to a host's wants.
  reverse-engineering = {
    description = "Reverse engineering: Ghidra with extensions, Rizin/radare2, DOS tooling and their MCP servers.";
    software = [
      "ghidra-re"
      "rea"
      "reva-mcp"
      "pyghidra-mcp"
      "ghidra-mcp"
      "r2mcp"
      "re-init"
      "rizin"
      "radare2"
      "binutils"
      "imhex"
      "hexyl"
      "binwalk"
      "dosbox-x-debug"
      "open-watcom-v2"
      "imagemagick"
      "sox"
      "ffmpeg"
      "nodejs"
      "uv"
    ];
  };

  # Opt-in: most of it is heavy (ComfyUI builds a multi-GB venv on first run,
  # Aseprite compiles locally). Add "game-art" to a host's wants.
  game-art = {
    description = "Agent-driven game art: Aseprite, Blender and ComfyUI with their MCP bridges, sprite tooling and browser QA.";
    software = [
      "aseprite"
      "aseprite-mcp"
      "blender"
      "mcp-for-blender"
      "comfyui"
      "ffmpeg"
      "imagemagick"
      "gifski"
      "oxipng"
      "pngquant"
      "rembg"
      "ktx-tools"
      "meshoptimizer"
      "playwright-mcp"
      "game-art-init"
      "pixel-plugin"
      "codex-imagegen"
      "codex"
    ];
  };

  sync-net = {
    description = "Sync, torrent and VPN clients.";
    software = [
      "syncthing"
      "syncthingtray"
      "qbittorrent"
      "openvpn"
      "wireguard"
      "protonvpn-gui"
      "networkmanager-openvpn"
      "filezilla"
    ];
  };

  office-suite = {
    description = "Office, notes and reading.";
    software = [
      "libreoffice"
      "onlyoffice"
      "xournalpp"
      "zotero"
      "calibre"
      "foliate"
      "marktext"
      "apostrophe"
    ];
  };

  comms = {
    description = "Chat, mail and meetings.";
    software = [
      "discord"
      "slack"
      "telegram"
      "whatsapp"
      "element"
      "zoom"
      "teams"
      "thunderbird"
    ];
  };

  gaming-suite = {
    description = "Gaming platforms and performance tools.";
    software = [
      "steam"
      "lutris"
      "mangohud"
      "bottles"
      "heroic"
      "epic-games-launcher"
      "quiver-launcher"
      "gamemode"
      "gamescope"
      "protontricks"
      "wine"
      "minecraft"
    ];
  };

  wayland-utils = {
    description = "Wayland session utilities (clipboard, idle, brightness...).";
    software = [
      "wl-ocr"
      "hyprshot"
      "screenrec"
      "hyprpicker"
      "swappy"
      "wl-clipboard"
      "cliphist"
      "wlogout"
      "hypridle"
      "hyprpaper"
      "gammastep"
      "wlsunset"
      "grim"
      "slurp"
      "grimblast"
      "brightnessctl"
      "network-manager-applet"
      "blueman"
      "pavucontrol"
      "pulsemixer"
      "helvum"
      "qpwgraph"
    ];
  };

  system-utils = {
    description = "Hardware inspection and system administration.";
    software = [
      "powertop"
      "acpi"
      "dmidecode"
      "hwinfo"
      "lshw-gtk"
      "lm-sensors"
      "pciutils"
      "usbutils"
      "smartmontools"
      "sysstat"
      "gparted"
      "gnome-disk-utility"
      "mission-center"
      "iotop"
      "ntfs3g"
      "exiftool"
      "appimage-run"
      "nix-ld"
      "fwupd"
      "bolt"
      "cpupower"
      "tpm2-pkcs11"
      "czkawka"
      "pika-backup"
    ];
  };

  net-utils = {
    description = "Network diagnostics.";
    software = [
      "nmap"
      "wireshark"
      "iperf3"
      "traceroute"
      "whois"
      "dig"
      "netcat"
      "nethogs"
      "nload"
      "speedtest"
      "socat"
    ];
  };

  archivers = {
    description = "Archive formats coverage.";
    software = [
      "p7zip"
      "unzip"
      "zip"
      "unrar"
      "arj"
      "cabextract"
      "lhasa"
      "xarchiver"
      "file-roller"
    ];
  };

  desktop-utils = {
    description = "Small desktop helpers.";
    software = [
      "yazi"
      "keepassxc"
    ];
  };

  session-services = {
    description = "Graphical-session system services (keyring, portals helpers, splash).";
    software = [
      "flatpak"
      "gnome-keyring"
      "seahorse"
      "avahi"
      "plymouth"
      "geoclue"
    ];
  };

  hardening = {
    description = "Baseline security services.";
    software = [
      "apparmor"
      "fail2ban"
    ];
  };

  # Opt-in offensive/analysis toolkit. Standalone (not pulled by `system`);
  # add "security-tools" to a host's wants. The heavyweights (metasploit,
  # ghidra, seclists) stay out of here - add them per host via `extra`.
  security-tools = {
    description = "Recon, web, network, cracking and RE tooling for security work.";
    software = [
      "masscan"
      "rustscan"
      "amass"
      "subfinder"
      "dnsx"
      "dnsrecon"
      "gobuster"
      "ffuf"
      "feroxbuster"
      "wfuzz"
      "nuclei"
      "httpx"
      "katana"
      "whatweb"
      "nikto"
      "sqlmap"
      "arjun"
      "gau"
      "tcpdump"
      "tshark"
      "ngrep"
      "mitmproxy"
      "bettercap"
      "responder"
      "hashcat"
      "john"
      "thc-hydra"
      "medusa"
      "aircrack-ng"
      "hcxtools"
      "hcxdumptool"
      "testssl"
      "sslscan"
      "radare2"
      "binwalk"
      "yara"
      "trufflehog"
      "proxychains-ng"
      "netexec"
    ];
  };

  laptop-extras = {
    description = "Laptop hardware control.";
    software = [ "asusctl" ];
  };

  # Terminal toys, ASCII art, fetch novelties and small games. Standalone -
  # add "toys" to a host's wants to install them.
  toys = {
    description = "Terminal toys, ASCII art and small games.";
    software = [
      # classics
      "cmatrix"
      "cowsay"
      "nyancat"
      "pipes"
      "sl"
      "fortune"
      "lolcat"
      "asciiquarium"
      "dotacat"
      # visuals and novelty
      "cbonsai"
      "pipes-rs"
      "unimatrix"
      "neo"
      "tmatrix"
      "hollywood"
      "genact"
      "terminal-parrot"
      "gay"
      "rig"
      "oneko"
      "xcowsay"
      # ascii art and text
      "figlet"
      "toilet"
      "boxes"
      "banner"
      "ponysay"
      "neo-cowsay"
      "charasay"
      # sprites
      "krabby"
      "pokemonsay"
      # fetch toys
      "pfetch"
      "nerdfetch"
      "cpufetch"
      "starfetch"
      "nitch"
      "macchina"
      "owofetch"
      # games
      "nsnake"
      "ninvaders"
      "moon-buggy"
      "vitetris"
      "bastet"
      "2048"
      "nudoku"
      "greed"
      "freesweep"
      "nethack"
      "crawl"
      "angband"
      "gnugo"
    ];
  };

  graphics-tools = {
    description = "GPU diagnostics and benchmarks (vendor-neutral).";
    software = [
      "glmark2"
      "mesa-demos"
      "vulkan-tools"
      "libva-utils"
      "clinfo"
      "undervolt"
      "upower"
    ];
  };

  desktop = {
    description = "Daily-driver graphical session.";
    capabilities = [
      "desktop"
      "login-manager"
      "terminal"
      "browser"
      "launcher"
      "notifications"
      "bar"
      "file-manager"
      "screenshot"
      "wallpaper"
      "screen-locker"
      "pdf-viewer"
      "image-viewer"
      "video-player"
      "audio-player"
    ];
    includes = [
      "media-suite"
      "office-suite"
      "comms"
      "wayland-utils"
      "archivers"
      "sync-net"
      "session-services"
      "desktop-utils"
      "graphics-tools"
    ];
  };

  # The desktop want minus what Aqua already is: no login manager, bar,
  # launcher, lock or Wayland utilities. Linux-only members of the included
  # suites drop out on their own (see catalog/default.nix).
  mac-desktop = {
    description = "Daily-driver macOS session: tiling, terminal, browser and desktop apps.";
    capabilities = [
      "desktop"
      "terminal"
      "browser"
    ];
    includes = [
      "media-suite"
      "office-suite"
      "comms"
      "archivers"
      "sync-net"
      "desktop-utils"
    ];
  };

  development = {
    description = "Write, build and ship code.";
    capabilities = [
      "editor"
      "shell"
    ];
    includes = [
      "cli-core"
      "cli-extras"
      "nix-dev"
      "dev-langs"
      "dev-tools"
      "dev-db"
      "dev-cloud"
      "ides"
      "containers"
    ];
  };

  laptop = {
    description = "Portable-machine extras.";
    includes = [
      "desktop-utils"
      "laptop-extras"
    ];
  };

  gaming = {
    description = "Play games.";
    includes = [ "gaming-suite" ];
  };

  system = {
    description = "System administration and diagnostics.";
    includes = [
      "system-utils"
      "net-utils"
      "hardening"
    ];
  };

  server = {
    description = "Headless machine baseline.";
    capabilities = [
      "editor"
      "shell"
    ];
    includes = [
      "cli-core"
      "cli-extras"
      "nix-dev"
    ];
  };
}
