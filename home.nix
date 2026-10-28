{ inputs, config, pkgs, lib, ... }:
let
  username = "nlizmi";
  sys = pkgs.stdenv.hostPlatform.system;
in
{
  wayland.windowManager.niri.enable = true;

  home = let
    zen = inputs.zen-browser.packages.${sys};
    unwrapped = if zen.zen-browser-unwrapped.version == "1.23.3b"
    then
      zen.zen-browser-unwrapped.override {
        hash = "sha256-uyBF0+IWVNQP6EElAJLurf0sH8gx7vtQkiJ3PIvcoUk=";
      }
    else
      zen.zen-browser-unwrapped;
    zen-pkg = pkgs.callPackage "${inputs.zen-browser}/zen-browser.nix" {
      zen-browser-unwrapped = unwrapped;
    };
  in {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
    packages = with pkgs; [
      wl-clipboard
      wl-mirror
      hyprpicker
      wget
      ffmpeg
      # gnome-boxes
      blender
      # siril
      darktable
      zotero
      spotify
      # aseprite
      # python3
      inkscape
      # freecad
      krita
      # kalamine
      warp
      # inputs.zen-browser.packages.${sys}.default
      zen-pkg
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
    fish.enable = true;
    git = import programs/git.nix;
    ssh = import programs/ssh.nix;
    starship = import programs/starship.nix;
    ghostty = import programs/ghostty.nix;
    libreoffice.enable = true;
    zed-editor.enable = true;
    vscode.enable = true;
    helix = import programs/helix.nix;
    obsidian.enable = true;
    pandoc.enable = true;
    distrobox.enable = true;
    uv.enable = true;
    ty.enable = true;
    cargo.enable = true;
    direnv = import programs/direnv.nix;
    prismlauncher.enable = true;
    discord.enable = true;
    home-manager.enable = true;
  };

  services.mpris-proxy.enable = true;

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "ghostty" ];
  };
}
