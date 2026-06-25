{ inputs, config, pkgs, ... }:

let
  sys = pkgs.stdenv.hostPlatform.system;
  no-arrows = {
    up = "no_op";
    down = "no_op";
    left = "no_op";
    right = "no_op";
    pageup = "no_op";
    pagedown = "no_op";
    home = "no_op";
    end = "no_op";
  };
in
{
  home = rec {
    username = "nlizmi";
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
    git = {
      enable = true;
      settings = {
        user.name = "Nolan Lizmi";
        init.defaultBranch = "main";
      };
    };
    starship = {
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
    ptyxis.enable = true;
    zed-editor.enable = true;
    helix = {
      enable = true;
      settings = {
        editor = {
          line-number = "relative";
          mouse = false;
          lsp.display-messages = true;
          cursor-shape = {
            normal = "block";
            insert = "bar";
            select = "underline";
          };
          file-picker.hidden = false;
        };
        keys = {
          normal = no-arrows;
          insert = no-arrows;
          select = no-arrows;
        };
      };
    };
    vscode = {
      enable = true;
      profiles.default.extensions = (with pkgs.vscode-extensions; [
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
    distrobox.enable = true;
    uv.enable = true;
    cargo.enable = true;
    gcc.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableBashIntegration = true;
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
    prismlauncher.enable = true;
    home-manager.enable = true;
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "org.gnome.Ptyxis.desktop" ];
  };
}

