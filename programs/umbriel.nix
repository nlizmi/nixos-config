inputs: let
  colors = import ../data/greenflow.nix;
  defaults = builtins.fromTOML (builtins.readFile "${inputs.umbriel}/examples/config.toml");
in {
  enable = true;
  package = null;
  settings = {
    include.optional.files = [
      "~/.config/umbriel/noctalia.toml"
    ];
    input = {
      keyboard = {
        layout = "us";
        options = "compose:ralt";
      };
      touchpad = {
        tap = true;
        natural_scroll = true;
      };
    };
    layout = {
      extent_presets = [ 0.333 0.5 0.667 1.0 ];
      struts = {
        left = 8;
        right = 8;
      };
    };
    appearance = {
      border_width = 4;
      corner_radius = 12;
      title_bar = {
        mode = "negotiated";
        font = "0xProto Nerd Font 11";
      };
      tab_bar.font = "0xProto Nerd Font 11";
    };
    # colors.border = {
    #   focused = colors.lime;
    #   unfocused = colors.bright;
    #   outer = colors.darker;
    # };
    keybinds = builtins.removeAttrs (defaults.keybinds // {
      "Mod+T" = {
        action = "spawn xdg-terminal-exec";
        repeat = false;
      };
      "Mod+Shift+T" = {
        action = "spawn xdg-terminal-exec -- todo";
        repeat = false;
      };
      "Mod+Slash" = {
        action = "spawn xdg-open ~";
        repeat = false;
      };
      "Mod+Shift+Escape" = {
        action = "spawn xdg-terminal-exec -- btop";
        repeat = false;
      };
      XF86Calculator = {
        action = "spawn gnome-calculator";
        repeat = false;
      };

      "Mod+F" = {
        action = "window-toggle-maximize";
        repeat = false;
      };
      "Mod+Ctrl+F" = {
        action = "window-toggle-maximize-to-edges";
        repeat = false;
      };
      "Mod+Shift+F" = {
        action = "window-toggle-fullscreen";
        repeat = false;
      };
      "Mod+Alt+F" = {
        action = "window-toggle-windowed-fullscreen";
        repeat = false;
      };
      "Mod+Comma" = "window-consume-or-expel-left";
      "Mod+Period" = "window-consume-or-expel-right";

      "Mod+V" = {
        action = "spawn noctalia msg panel-toggle clipboard";
        repeat = false;
      };
      "Mod+Tab" = "spawn noctalia msg window-switcher";

      Print = "spawn noctalia msg screenshot-region";
      "Ctrl+Print" = "spawn noctalia msg screenshot-fullscreen";
      "Alt+Print" = "spawn noctalia msg screenshot-window";
      XF86AudioMicMute = {
        action = "spawn noctalia msg mic-mute";
        allow_when_locked = true;
        repeat = false;
      };
    }) ["Mod+Ctrl+Comma" "Mod+Ctrl+Period" "Mod+M"];
  };
}
