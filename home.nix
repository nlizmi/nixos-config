{ inputs, config, pkgs, lib, ... }:
let
  username = "nlizmi";
  sys = pkgs.stdenv.hostPlatform.system;
in
{
  wayland.windowManager.niri.enable = true;

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
    packages = with pkgs; [
      wl-clipboard
      wl-mirror
      hyprpicker
      wget
      unzip
      ffmpeg
      blender
      # siril
      darktable
      zotero
      spotify
      inkscape
      # freecad
      krita
      # kalamine
      warp
      # celluloid
      legcord
      inputs.zen-browser.packages.${sys}.default
      inputs.todo.packages.${sys}.default
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
    activation.symlinkDotfiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      ${pkgs.nushell}/bin/nu /etc/nixos/symlink.nu
    '';
  };

  programs = {
    noctalia.enable = true;
    # umbriel = import programs/umbriel.nix;
    bash.enable = true;
    nushell = import programs/nushell.nix;
    git = import programs/git.nix;
    ssh = import programs/ssh.nix;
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

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "ghostty" ];
  };
}
