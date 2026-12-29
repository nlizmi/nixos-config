{ inputs, pkgs, ... }: let
  username = "nlizmi";
  sys = pkgs.stdenv.hostPlatform.system;
in {
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
    packages = with pkgs; [
      wl-clipboard
      wl-mirror
      hyprpicker
      zenity
      wget
      unzip
      ffmpeg
      imagemagick
      ghostscript
      yazi
      blender
      # siril
      darktable
      tev
      spotifast
      inkscape
      # freecad
      krita
      # kalamine
      warp
      # celluloid
      godot
      lutris
      inputs.zen-browser.packages.${sys}.default
      inputs.todo.packages.${sys}.default
      inputs.zotero.packages.${sys}.zotero
      inputs.discord-phoenix.packages.${sys}.default
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
    pointerCursor = {
      enable = true;
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
      size = 32;
      gtk.enable = true;
      x11.enable = true;
    };
    file.".XCompose".source = data/XCompose;
  };

  programs = {
    noctalia = import programs/noctalia.nix;
    umbriel = import programs/umbriel.nix inputs;
    luciole.enable = true;
    bash.enable = true;
    nushell = import programs/nushell.nix;
    git = import programs/git.nix;
    ssh = import programs/ssh.nix;
    btop.enable = true;
    starship = import programs/starship.nix;
    kitty = import programs/kitty.nix;
    libreoffice.enable = true;
    zed-editor.enable = true;
    vscode.enable = true;
    helix = import programs/helix.nix pkgs;
    obsidian.enable = true;
    pandoc.enable = true;
    zathura.enable = true;
    distrobox.enable = true;
    uv.enable = true;
    ty.enable = true;
    cargo.enable = true;
    direnv.enable = true;
    prismlauncher.enable = true;
    home-manager.enable = true;
  };

  services.mpris-proxy.enable = true;
  xdg.terminal-exec.enable = true;

  gtk = {
    enable = true;
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
}
