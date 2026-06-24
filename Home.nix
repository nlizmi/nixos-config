{ pkgs, inputs, config, ... }:

let
  sys = pkgs.system;
in
{
  home.username = "nlizmi";
  home.homeDirectory = "/home/nlizmi";
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
    # Terminal / system tools
    wget

    # Desktop / GUI apps
    ptyxis
    gnome-boxes
    gnome-tweaks

    # Science / creative
    qgis
    blender
    siril

    # Productivity
    spotify
    zotero

    # Gaming
    prismlauncher

    # Development tools
    uv
    rustc
    cargo
    gcc
    gnumake
    gdb
    pkg-config

    # Containers
    distrobox

    # Flake inputs
    inputs.zen-browser.packages.${sys}.default
    inputs.todo.packages.${sys}.default
  ];

  # Shell
  programs.bash = {
    enable = true;
  };

  # Prompt
  programs.starship = {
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

  # Git
  programs.git = {
    enable = true;
    userName = "Nolan Lizmi";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };

  # Editors
  programs.helix = {
    enable = true;
  };

  programs.vscode = {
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

  # Direnv
  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
    config.global = {
      hide_env_diff = true;
    };
    stdlib = ''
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
        export UV_ACTIVE=1
        export VIRTUAL_ENV
      }
    '';
  };

  # Rust analyzer via home (complements rustc/cargo above)
  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}
