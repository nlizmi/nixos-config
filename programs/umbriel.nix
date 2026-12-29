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
    output."DP-1".mode = "highest_refresh";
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
      blur.optimized = false;
    };
    keybinds = let
      norepeat = cmd: { action = cmd; repeat = false; };
    in builtins.removeAttrs (defaults.keybinds // {
      "Mod+Return" = norepeat "spawn xdg-terminal-exec";
      "Mod+T" = norepeat "spawn xdg-terminal-exec -- todo";
      "Mod+Slash" = norepeat "spawn xdg-open ~";
      "Mod+Shift+Escape" = norepeat "spawn xdg-terminal-exec -- btop";
      "Mod+B" = norepeat "spawn xdg-open about:blank";
      XF86Calculator = norepeat "spawn gnome-calculator";

      "Mod+F" = norepeat "window-toggle-maximize";
      "Mod+Ctrl+F" = norepeat "window-toggle-maximize-to-edges";
      "Mod+Shift+F" = norepeat "window-toggle-fullscreen";
      "Mod+Alt+F" = norepeat "window-toggle-windowed-fullscreen";
      "Mod+Comma" = "window-consume-or-expel-left";
      "Mod+Period" = "window-consume-or-expel-right";
      "Mod+Grave" = norepeat "scratchpad-toggle";
      "Mod+Shift+Grave" = norepeat "window-move-to-scratchpad";
      "Mod+Ctrl+Grave" = norepeat "window-restore-from-scratchpad";

      "Mod+Space" = norepeat "spawn noctalia msg panel-toggle launcher";
      "Mod+V" = norepeat "spawn noctalia msg panel-toggle clipboard";
      Print = norepeat "spawn noctalia msg screenshot-region";
      "Ctrl+Print" = norepeat "spawn noctalia msg screenshot-fullscreen";
      "Alt+Print" = norepeat "spawn noctalia msg screenshot-window";
      "Mod+Tab" = "spawn noctalia msg window-switcher";
      XF86AudioMicMute = (norepeat "spawn noctalia msg mic-mute") // { allow_when_locked = true; };
    }) ["Mod+Ctrl+Comma" "Mod+Ctrl+Period" "Mod+M" "Mod+Shift+Space" "Mod+Ctrl+Space" "Mod"];
  };
}
