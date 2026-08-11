{ inputs, config, pkgs, ... }:
let
  username = "nlizmi";
  sys = pkgs.stdenv.hostPlatform.system;
in
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  wayland.windowManager.niri.enable = true;

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
    packages = with pkgs; [
      wl-clipboard
      wget
      ffmpeg
      gnome-tweaks
      gnome-boxes
      blender
      siril
      zotero
      spotify
      aseprite
      # rustc rust-analyzer
      # gnumake gdb pkg-config
      python3
      inkscape
      freecad
      inputs.zen-browser.packages.${sys}.default
      inputs.todo.packages.${sys}.default
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
    file.".icons/Posy_Cursor_Black" = {
      source = .icons/Posy_Cursor_Black;
      recursive = true;
    };
  };

  programs = {
    noctalia.enable = true;
    bash.enable = true;
    nushell.enable = true;
    git = import programs/git.nix;
    ssh = import programs/ssh.nix;
    starship = import programs/starship.nix;
    ghostty = import programs/ghostty.nix;
    zed-editor.enable = true;
    vscode.enable = true;
    helix = import programs/helix.nix;
    distrobox.enable = true;
    # uv.enable = true;
    # cargo.enable = true;
    # gcc.enable = true;
    direnv = import programs/direnv.nix;
    devenv.enable = true;
    prismlauncher.enable = true;
    discord.enable = true;
    home-manager.enable = true;
  };

  xdg = {
    terminal-exec = {
      enable = true;
      settings.default = [ "ghostty" ];
    };
    configFile."niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/.config/niri/config.kdl";
    configFile."noctalia/palettes/Greenflow.json".source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/.config/noctalia/palettes/Greenflow.json";
  };
}
