{ inputs, config, pkgs, ... }:
let
  username = "nlizmi";
  sys = pkgs.stdenv.hostPlatform.system;
in
{
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
    packages = with pkgs; [
      wl-clipboard
      wget
      gnome-tweaks
      gnome-boxes
      blender
      siril
      zotero
      spotify
      aseprite
      rustc rust-analyzer
      gnumake gdb pkg-config
      python3
      ffmpeg
      inkscape
      inputs.zen-browser.packages.${sys}.default
      inputs.todo.packages.${sys}.default
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
  };

  programs = {
    bash.enable = true;
    git = import programs/git.nix;
    ssh = import programs/ssh.nix;
    starship = import programs/starship.nix;
    ptyxis.enable = true;
    zed-editor.enable = true;
    vscode = import programs/vscode.nix { inherit pkgs; };
    helix = import programs/helix.nix;
    distrobox.enable = true;
    uv.enable = true;
    cargo.enable = true;
    gcc.enable = true;
    direnv = import programs/direnv.nix;
    devenv.enable = true;
    prismlauncher.enable = true;
    discord.enable = true;
    home-manager.enable = true;
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "org.gnome.Ptyxis.desktop" ];
  };
}

