{ inputs, pkgs, ... }: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      extra-substituters = [
        "https://noctalia.cachix.org"
        "https://retorquere.cachix.org"
      ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "retorquere.cachix.org-1:DXyflyaoVSgamtgmzgZk1L1m868q6c/zN89ewzEwmqQ="
      ];
    };
    optimise.automatic = true;
  };
 
  system.stateVersion = "25.11";

  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.nlizmi = ./home.nix;
  };

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 3;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  networking = {
    networkmanager = {
      enable = true;
      plugins = with pkgs; [
        networkmanager-openconnect
      ];
    };
    firewall = {
      allowedTCPPorts = [
        57621 # Spotify: mobile sync
        25565 # Minecraft: LAN server
      ];
      allowedUDPPorts = [
        5353 # Spotify: Google Cast device discovery
      ];
    };
  };

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  services = {
    xserver = {
      enable = true;
      excludePackages = with pkgs; [
        xterm
      ];
      xkb.layout = "us";
    };
    displayManager.noctalia-greeter = import programs/noctalia-greeter.nix;
    gnome = {
      core-apps.enable = true;
      gnome-keyring.enable = true;
    };
    printing = {
      enable = true;
      drivers = with pkgs; [
        hplip
      ];
    };
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };
    openssh.enable = true;
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
    gvfs.enable = true;
    upower.enable = true;
    flatpak = {
      enable = true;
      packages = [
        "org.vinegarhq.Sober"
      ];
    };
  };

  security.rtkit.enable = true;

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
      gnome-contacts
      gnome-maps
      gnome-weather
      gnome-color-manager
      papers
      nautilus
      gnome-system-monitor
      gnome-software
      gnome-music
    ];
    shells = [
      pkgs.bash
      pkgs.nushell
    ];
  };

  programs = {
    dconf.enable = true;
    steam = import programs/steam.nix;
    nix-ld = import programs/nix-ld.nix pkgs;
    nh = import programs/nh.nix;
    umbriel.enable = true;
    nm-applet.enable = true;
    kdeconnect.enable = true;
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

  xdg.mime.defaultApplications = {
    "application/xhtml+xml" = "zen.desktop";
    "application/x-extension-*" = "zen.desktop";
    "x-scheme-handler/http" = "zen.desktop";
    "x-scheme-handler/https" = "zen.desktop";
    "x-scheme-handler/chrome" = "zen.desktop";
    "x-scheme-handler/about" = "zen.desktop";
    "text/*" = "Helix.desktop";
    "application/x-shellscript" = "Helix.desktop";
    "application/pdf" = "org.pwmt.zathura-pdf-mupdf.desktop";
    "image/*" = "org.gnome.Loupe.desktop";
    "inode/directory" = "dev.noctalia.luciole.desktop";
    "application/zip" = "dev.noctalia.luciole.desktop";
  };
}
