{ inputs, config, pkgs, ... }: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      extra-substituters = [
        "https://noctalia.cachix.org"
      ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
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
    };
    kernelPackages = pkgs.linuxPackages_latest;
    zswap.enable = true;
  };

  sops = {
    defaultSopsFile = ./secrets.yaml;
    secrets = {
      cu-vpn-password = {};
      cu-vpn-duo = {};  
    };
  };

  networking = {
    hostName = "nixos";
    networkmanager = {
      enable = true;
      plugins = [ pkgs.networkmanager-openconnect ];
      ensureProfiles.secrets.entries = let
        cu-vpn-entry = key: secretsKey: {
          matchId = "CU VPN";
          matchSetting = "vpn";
          matchType = "vpn";
          inherit key;
          file = config.sops.secrets.${secretsKey}.path;
        };
      in [
        (cu-vpn-entry "form:main:password" "cu-vpn-password")
        (cu-vpn-entry "form:main:secondary_password" "cu-vpn-duo")
      ];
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
    # displayManager.gdm.enable = true;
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
    shell = pkgs.nushell;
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
      pkgs.nushell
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
    noctalia-greeter.enable = true;
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
}
