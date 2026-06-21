{ inputs, config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nix = {
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    gc.automatic = true;
    optimise.automatic = true;
  };

  nixpkgs = {
    overlays = [ inputs.nix-vscode-extensions.overlays.default ];
    config.allowUnfree = true;
  };

  swapDevices = [{
    device = "/swapfile";
    size = 16 * 1024; # 16 GiB
  }];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    zswap.enable = true;
  };

  networking = {
    hostName = "nixos";
    networkmanager = {
      enable = true;
      plugins = [ pkgs.networkmanager-openconnect ];
    };
    firewall = {
      allowedTCPPorts = [ 57621 ];
      allowedUDPPorts = [ 5353 ];
    };
  };

  time.timeZone = "America/New_York";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  services = {
    xserver = {
      enable = true;
      excludePackages = with pkgs; [ xterm ];
      xkb = {
        layout = "us";
        variant = "";
      };
    };
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    printing.enable = true;
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    openssh.enable = true;
  };

  security.rtkit.enable = true;

  users.users.nlizmi = {
    isNormalUser = true;
    description = "Nolan Lizmi";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [];
  };

  environment = {
    systemPackages = (with pkgs; [
      wget
      ptyxis
      gnome-boxes
      qgis
      blender
      siril
      spotify
      gnome-tweaks
      uv
      rustc cargo rust-analyzer
      gcc gnumake gdb pkg-config
      distrobox
      zotero
      prismlauncher
      helix
    ]) ++ (with inputs; [
      zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      todo.packages.${pkgs.stdenv.hostPlatform.system}.default
    ]);
    gnome.excludePackages = with pkgs; [
      gnome-tour
      yelp
      gnome-console
      epiphany
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
  };

  programs = {
    git = {
      enable = true;
      config = {
        user.name = "Nolan Lizmi";
        init.defaultBranch = "main";
      };
    };
    vscode = {
      enable = true;
      extensions = (with pkgs.vscode-extensions; [
        rust-lang.rust-analyzer
        ms-python.python
        ms-python.vscode-pylance
        ms-python.vscode-python-envs
        ms-toolsai.jupyter
        ms-toolsai.jupyter-keymap
        ms-toolsai.jupyter-renderers
        ms-toolsai.vscode-jupyter-slideshow
        ms-toolsai.vscode-jupyter-cell-tags
        ms-vscode-remote.remote-containers
        ms-vscode-remote.remote-ssh
        ms-vscode.cpptools
        jnoortheen.nix-ide
        mkhl.direnv
        tamasfe.even-better-toml
      ]) ++ (with pkgs.vscode-marketplace; [
        ms-vscode.remote-server
      ]);
    };
    starship = {
      enable = true;
      settings = {
        add_newline = true;
        directory = {
          truncate_to_repo = false;
          truncation_length = 0;
          style = "bold blue";
        };
        container.style = "bold cyan";
      };
    };
    direnv = {
      enable = true;
      direnvrcExtra = ''
        layout_uv() {
          if [[ -d ".venv" ]]; then
            VIRTUAL_ENV="$(pwd)/.venv"
          fi
          if [[ -z $VIRTUAL_ENV || ! -d $VIRTUAL_ENV ]]; then
            log_status "No virtual environment exists. Executing \`uv venv\` to create one."
            uv venv
            VIRTUAL_ENV="$(pwd)/.venv"
          fi
          if [ -d ".venv/bin" ]; then
            PATH_add .venv/bin
          elif [ -d ".venv/Scripts" ]; then
            PATH_add .venv/Scripts
          fi
          export UV_ACTIVE=1  # or VENV_ACTIVE=1
          export VIRTUAL_ENV
        }
      '';
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
        openssl
      ];
    };
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [ "org.gnome.Ptyxis.desktop" ];
    };
  };
}
