{ inputs, config, pkgs, ... }: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
    gc = {
      automatic = true;
      dates = "daily";
    };
    optimise = {
      automatic = true;
      dates = "daily";
    };
  };
 
  system = {
    stateVersion = "25.11";
  };

  nixpkgs = {
    config.allowUnfree = true;
    overlays = [ inputs.nix-vscode-extensions.overlays.default ];
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.nlizmi = ./home.nix;
  };

  swapDevices = [
    {
      device = "/swapfile";
      size = 16 * 1024;
    }
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 3;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    zswap.enable = true;
    consoleLogLevel = 3;
    initrd.verbose = false;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];
    plymouth.enable = true;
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
    displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ "nlizmi" ];
      settings = {
        appearance = {
          password_style = "random";
          hide_logo = true;
        };
        clock = {
          position = "bottom-center";
          time_format = "%-I:%M %P";
          date_format = "%A, %B %-d";
        };
      };
    };
    desktopManager.gnome.enable = true;
    printing = {
      enable = true;
      drivers = [ pkgs.hplip ];
    };
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    openssh.enable = true;
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
    howdy.enable = true;
    linux-enable-ir-emitter.enable = true;
  };

  security = {
    rtkit.enable = true;
    pam.howdy.enable = false;
  };

  users = {
    users.nlizmi = {
      isNormalUser = true;
      description = "Nolan Lizmi";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
    defaultUserShell = pkgs.nushell;
  };

  environment = {
    etc."ssl/cert.pem".source = "/etc/ssl/certs/ca-bundle.crt";
    gnome.excludePackages = with pkgs; [
      gnome-tour
      yelp
      gnome-console
      epiphany
      gnome-clocks
      gnome-calendar
      gnome-characters
      gnome-contacts
      gnome-maps
      gnome-music
      gnome-weather
      rygel
      gnome-color-manager
    ];
    shells = [
      pkgs.bash
      pkgs.nushell
      pkgs.fish
    ];
  };

  programs = {
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
    nix-ld = {
      enable = true;
      libraries = pkgs.steam-run.args.multiPkgs pkgs;
    };
    niri.enable = true;
    nm-applet.enable = true;
    septabee.enable = true;
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts._0xproto
    arkpandora_ttf
  ];
}
