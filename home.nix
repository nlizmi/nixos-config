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
    ssh = {
      enable = true;
      settings = {
        "*" = {
          ForwardAgent = false;
          AddKeysToAgent = "no";
          Compression = false;
          ServerAliveInterval = 0;
          ServerAliveCountMax = 3;
          HashKnownHosts = false;
          UserKnownHostsFile = "~/.ssh/known_hosts";
          ControlMaster = "no";
          ControlPath = "~/.ssh/master-%r@%n:%p";
          ControlPersist = "no";
        };
        "unilogin" = {
          HostName = "unicorn-login-02.coecis.cornell.edu";
          User = "nbl25";
          IdentityFile = "~/.ssh/id_ed25519_cornell";
          AddKeysToAgent = "yes";
        };
        "unicompute" = {
          HostName = "monakhova-compute-01";
          User = "nbl25";
          IdentityFile = "~/.ssh/id_ed25519_cornell";
          ProxyJump = "unilogin";
        };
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
        theme = "greenflow";
        editor = {
          bufferline = "always";
          color-modes = true;
          line-number = "relative";
          mouse = false;
          lsp.display-inlay-hints = true;
          statusline = {
            left = [ "mode" "spinner" "file-absolute-path" "read-only-indicator" "version-control" ];
            center = [ "position" "selections" "primary-selection-length" "register" ];
            right = [ "diagnostics" "file-encoding" ];
            mode = {
              normal = "normal";
              insert = "insert";
              select = "select";
            };
            separator = "::";
          };
        };
        keys = {
          normal = no-arrows;
          insert = no-arrows;
          select = no-arrows;
        };
      };
      themes.greenflow = let
        darker = "#1e211d";
        dark = "#242823";
        med = "#3d4736";
        bright = "#6a805d";
        brighter = "#9cb68f";
        white = "#ffffff";
        vermillion = "#ff4e24";
        orange = "#ff8d3e";
        lime = "#98ff5e";
        mint = "#00ffab";
        sky = "#00e7ff";
        periwinkle = "#82b2ff";
        purple = "#a281ff";
      in {
        "ui.background" = { fg = lime; bg = dark; };
        "ui.background.separator" = lime;
        "ui.text" = brighter;
        "ui.text.focus" = { fg = white; bg = med; };
        "ui.text.inactive" = bright;
        "ui.text.directory" = orange;
        "ui.cursor.normal" = { fg = darker; bg = periwinkle; };
        "ui.cursor.insert" = { fg = darker; bg = mint; };
        "ui.cursor.select" = { fg = darker; bg = orange; };
        "ui.cursor.primary.normal" = { fg = darker; bg = periwinkle; modifiers = [ "fast_blink" ]; underline.style = "line"; };
        "ui.cursor.primary.insert" = { fg = darker; bg = mint; modifiers = [ "fast_blink" ]; underline.style = "line"; };
        "ui.cursor.primary.select" = { fg = darker; bg = orange; modifiers = [ "fast_blink" ]; underline.style = "line"; };
        "ui.selection" = { fg = darker; bg = orange; };
        "ui.gutter" = { bg = darker; };
        "ui.linenr" = med;
        "ui.linenr.selected" = bright;
        "ui.statusline" = { fg = white; bg = med; };
        "ui.statusline.normal" = { fg = darker; bg = periwinkle; modifiers = [ "bold" ]; };
        "ui.statusline.insert" = { fg = darker; bg = mint; modifiers = [ "bold" ]; };
        "ui.statusline.select" = { fg = darker; bg = orange; modifiers = [ "bold" ]; };
        "ui.bufferline" = { fg = brighter; bg = dark; };
        "ui.bufferline.active" = { fg = white; bg = med; };
        "ui.bufferline.background" = { bg = darker; };
        "ui.menu" = { fg = brighter; bg = darker; };
        "ui.menu.selected" = { fg = white; bg = med; };
        "ui.popup" = { fg = lime; bg = darker; };
        "ui.help" = { fg = lime; bg = darker; };
        "ui.window" = lime;
        "ui.highlight" = lime;
        "ui.virtual.inlay-hint" = { fg = med; bg = darker; };
        "ui.virtual.inlay-hint.parameter" = periwinkle;
        "ui.virtual.inlay-hint.type" = sky;
        "error" = vermillion;
        "warning" = orange;
        "info" = sky;
        "hint" = periwinkle;
        "diagnostic" = { underline.style = "dashed"; };
        "attribute" = white;
        "type" = sky;
        "type.enum.variant" = orange;
        "constructor" = sky;
        "constant" = orange;
        "constant.character.escape" = lime;
        "constant.numeric" = purple;
        "string" = orange;
        "comment" = bright;
        "comment.line.documentation" = orange;
        "comment.block.documentation" = orange;
        "variable" = { fg = white; modifiers = [ "italic" ]; };
        "variable.builtin" = lime;
        "variable.parameter" = periwinkle;
        "variable.other.member" = white;
        "label" = orange;
        "punctuation" = brighter;
        "punctuation.special" = vermillion;
        "keyword" = lime;
        "operator" = vermillion;
        "function" = mint;
        "function.macro" = vermillion;
        "function.special" = vermillion;
        "tag" = lime;
        "namespace" = sky;
        "special" = vermillion;
        "markup" = white;
        "diff.plus" = mint;
        "diff.minus" = vermillion;
        "diff.delta" = lime;
        "diff.delta.conflict" = orange;
        palette = {
          inherit darker dark med bright brighter white vermillion orange lime sky periwinkle purple;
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
        charliermarsh.ruff
      ]) ++ (with pkgs.vscode-marketplace; [
        ms-vscode.remote-server
        astral-sh.ty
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

