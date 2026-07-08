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
      qgis
      blender
      siril
      zotero
      spotify
      rustc rust-analyzer
      gnumake gdb pkg-config
      inputs.zen-browser.packages.${sys}.default
      inputs.todo.packages.${sys}.default
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
  };

  programs = {
    bash.enable = true;
    git = import ./git.nix;
    ssh = import ./ssh.nix;
    starship = import ./starship.nix;
    ptyxis.enable = true;
    zed-editor.enable = true;
    vscode = import ./vscode.nix { inherit pkgs; };
    helix = import ./helix.nix;
    distrobox.enable = true;
    uv.enable = true;
    cargo.enable = true;
    gcc.enable = true;
    direnv = import ./direnv.nix;
    prismlauncher.enable = true;
    home-manager.enable = true;
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "org.gnome.Ptyxis.desktop" ];
  };
}

