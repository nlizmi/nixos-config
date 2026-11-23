let
  colors = import ../data/greenflow.nix;
in
{
  enable = true;
  package = null;
  settings = {
    "input" = {
      "keyboard" = {
        "layout" = "us";
        "options" = "compose:ralt";
        "numlock_toggle" = true;
      };
      "touchpad" = {
        "tap" = true;
        "natural_scroll" = true;
      };
      "focus" = {
        "follows_mouse" = "off";
      };
    };
    "output" = {
      "eDP-1" = {
        "scale" = 1.0;
        "transform" = "normal";
      };
    };
    "layout" = {
      "mode" = "scrolling";
      "gap" = 8;
      "extent_presets" = [ 0.33 0.5 0.67 1.0 ];
      "struts" = {
        "left" = 8;
        "right" = 8;
      };
      "scrolling" = {
        "default_extent_fraction" = 0.5;
        "center_focused" = "never";
        "center_underfull_strip" = true;
      };
    };
    "appearance" = {
      "prefer_no_csd" = false;
      "border_width" = 4;
      "corner_radius" = 12;
      "title_bar" = {
        "mode" = "off";
      };
      "shadow" = {
        "enabled" = false;
      };
      "blur" = {
        "enabled" = true;
        "optimized" = false;
        "passes" = 2;
        "radius" = 3;
        "noise" = 0.03;
        "saturation" = 1.0;
        "brightness" = 1.0;
        "contrast" = 1.0;
      };
    };
    "colors" = {
      "border" = {
        "focused" = colors.lime;
        "unfocused" = colors.bright;
        "outer" = colors.darker;
      };
    };
    "window_rule" = [
      {
        "blur" = true;
        "blur_optimized" = false;
      }
      {
        "match" = {
          "app_id" = "firefox$";
          "title" = "^Picture-in-Picture$";
        };
        "default_floating" = true;
      }
      {
        "match" = {
          "app_id" = "^dev[.]noctalia[.]Noctalia$";
        };
        "default_floating" = true;
        "default_floating_size_px" = {
          "width" = 1080;
          "height" = 920;
        };
      }
    ];
    "layer_rule" = [
      {
        "match" = {
          "namespace" = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";
        };
        "blur_optimized" = false;
      }
      {
        "match" = {
          "namespace" = "noctalia-window-switcher";
        };
        "blur" = true;
        "blur_optimized" = false;
      }
    ];
    "keybinds" = {
      "Mod+T" = {
        "action" = "spawn xdg-terminal-exec";
      };
      "Mod+Shift+T" = {
        "action" = "spawn xdg-terminal-exec -- todo";
      };
      "Mod+Slash" = {
        "action" = "spawn xdg-open ~";
      };
      "Mod+Shift+Escape" = {
        "action" = "spawn xdg-terminal-exec -- btop";
      };
      "XF86AudioPlay" = {
        "action" = "spawn playerctl play-pause";
        "allow_when_locked" = true;
      };
      "XF86AudioStop" = {
        "action" = "spawn playerctl stop";
        "allow_when_locked" = true;
      };
      "XF86AudioPrev" = {
        "action" = "spawn playerctl previous";
        "allow_when_locked" = true;
      };
      "XF86AudioNext" = {
        "action" = "spawn playerctl next";
        "allow_when_locked" = true;
      };
      "Mod+O" = {
        "action" = "overview-toggle";
        "repeat" = false;
      };
      "Mod+Q" = {
        "action" = "window-close";
        "repeat" = false;
      };
      "Mod+Left" = {
        "action" = "window-focus-left";
      };
      "Mod+Down" = {
        "action" = "window-focus-down";
      };
      "Mod+Up" = {
        "action" = "window-focus-up";
      };
      "Mod+Right" = {
        "action" = "window-focus-right";
      };
      "Mod+H" = {
        "action" = "window-focus-left";
      };
      "Mod+J" = {
        "action" = "window-focus-down";
      };
      "Mod+K" = {
        "action" = "window-focus-up";
      };
      "Mod+L" = {
        "action" = "window-focus-right";
      };
      "Mod+Ctrl+Left" = {
        "action" = "column-move-left";
      };
      "Mod+Ctrl+Down" = {
        "action" = "window-move-down";
      };
      "Mod+Ctrl+Up" = {
        "action" = "window-move-up";
      };
      "Mod+Ctrl+Right" = {
        "action" = "column-move-right";
      };
      "Mod+Ctrl+H" = {
        "action" = "column-move-left";
      };
      "Mod+Ctrl+J" = {
        "action" = "window-move-down";
      };
      "Mod+Ctrl+K" = {
        "action" = "window-move-up";
      };
      "Mod+Ctrl+L" = {
        "action" = "column-move-right";
      };
      "Mod+Home" = {
        "action" = "column-focus-first";
      };
      "Mod+End" = {
        "action" = "column-focus-last";
      };
      "Mod+Ctrl+Home" = {
        "action" = "column-move-to-first";
      };
      "Mod+Ctrl+End" = {
        "action" = "column-move-to-last";
      };
      "Mod+Shift+Left" = {
        "action" = "output-focus-left";
      };
      "Mod+Shift+Down" = {
        "action" = "output-focus-down";
      };
      "Mod+Shift+Up" = {
        "action" = "output-focus-up";
      };
      "Mod+Shift+Right" = {
        "action" = "output-focus-right";
      };
      "Mod+Shift+H" = {
        "action" = "output-focus-left";
      };
      "Mod+Shift+J" = {
        "action" = "output-focus-down";
      };
      "Mod+Shift+K" = {
        "action" = "output-focus-up";
      };
      "Mod+Shift+L" = {
        "action" = "output-focus-right";
      };
      "Mod+Shift+Ctrl+Left" = {
        "action" = "column-move-to-output-left";
      };
      "Mod+Shift+Ctrl+Down" = {
        "action" = "column-move-to-output-down";
      };
      "Mod+Shift+Ctrl+Up" = {
        "action" = "column-move-to-output-up";
      };
      "Mod+Shift+Ctrl+Right" = {
        "action" = "column-move-to-output-right";
      };
      "Mod+Shift+Ctrl+H" = {
        "action" = "column-move-to-output-left";
      };
      "Mod+Shift+Ctrl+J" = {
        "action" = "column-move-to-output-down";
      };
      "Mod+Shift+Ctrl+K" = {
        "action" = "column-move-to-output-up";
      };
      "Mod+Shift+Ctrl+L" = {
        "action" = "column-move-to-output-right";
      };
      "Mod+Page_Down" = {
        "action" = "workspace-next";
      };
      "Mod+Page_Up" = {
        "action" = "workspace-previous";
      };
      "Mod+U" = {
        "action" = "workspace-next";
      };
      "Mod+I" = {
        "action" = "workspace-previous";
      };
      "Mod+Ctrl+Page_Down" = {
        "action" = "column-move-to-workspace-next";
      };
      "Mod+Ctrl+Page_Up" = {
        "action" = "column-move-to-workspace-previous";
      };
      "Mod+Ctrl+U" = {
        "action" = "column-move-to-workspace-next";
      };
      "Mod+Ctrl+I" = {
        "action" = "column-move-to-workspace-previous";
      };
      "Mod+Shift+Page_Down" = {
        "action" = "workspace-move-down";
      };
      "Mod+Shift+Page_Up" = {
        "action" = "workspace-move-up";
      };
      "Mod+Shift+U" = {
        "action" = "workspace-move-down";
      };
      "Mod+Shift+I" = {
        "action" = "workspace-move-up";
      };
      "Mod+WheelDown" = {
        "action" = "workspace-next";
        "cooldown_ms" = 150;
      };
      "Mod+WheelUp" = {
        "action" = "workspace-previous";
        "cooldown_ms" = 150;
      };
      "Mod+Ctrl+WheelDown" = {
        "action" = "column-move-to-workspace-next";
        "cooldown_ms" = 150;
      };
      "Mod+Ctrl+WheelUp" = {
        "action" = "column-move-to-workspace-previous";
        "cooldown_ms" = 150;
      };
      "Mod+WheelRight" = {
        "action" = "window-focus-right";
      };
      "Mod+WheelLeft" = {
        "action" = "window-focus-left";
      };
      "Mod+Ctrl+WheelRight" = {
        "action" = "column-move-right";
      };
      "Mod+Ctrl+WheelLeft" = {
        "action" = "column-move-left";
      };
      "Mod+Shift+WheelDown" = {
        "action" = "window-focus-right";
      };
      "Mod+Shift+WheelUp" = {
        "action" = "window-focus-left";
      };
      "Mod+Ctrl+Shift+WheelDown" = {
        "action" = "column-move-right";
      };
      "Mod+Ctrl+Shift+WheelUp" = {
        "action" = "column-move-left";
      };
      "Mod+1" = {
        "action" = "workspace-switch 1";
      };
      "Mod+2" = {
        "action" = "workspace-switch 2";
      };
      "Mod+3" = {
        "action" = "workspace-switch 3";
      };
      "Mod+4" = {
        "action" = "workspace-switch 4";
      };
      "Mod+5" = {
        "action" = "workspace-switch 5";
      };
      "Mod+6" = {
        "action" = "workspace-switch 6";
      };
      "Mod+7" = {
        "action" = "workspace-switch 7";
      };
      "Mod+8" = {
        "action" = "workspace-switch 8";
      };
      "Mod+9" = {
        "action" = "workspace-switch 9";
      };
      "Mod+Ctrl+1" = {
        "action" = "column-move-to-workspace 1";
      };
      "Mod+Ctrl+2" = {
        "action" = "column-move-to-workspace 2";
      };
      "Mod+Ctrl+3" = {
        "action" = "column-move-to-workspace 3";
      };
      "Mod+Ctrl+4" = {
        "action" = "column-move-to-workspace 4";
      };
      "Mod+Ctrl+5" = {
        "action" = "column-move-to-workspace 5";
      };
      "Mod+Ctrl+6" = {
        "action" = "column-move-to-workspace 6";
      };
      "Mod+Ctrl+7" = {
        "action" = "column-move-to-workspace 7";
      };
      "Mod+Ctrl+8" = {
        "action" = "column-move-to-workspace 8";
      };
      "Mod+Ctrl+9" = {
        "action" = "column-move-to-workspace 9";
      };
      "Mod+BracketLeft" = {
        "action" = "window-consume-or-expel-left";
      };
      "Mod+BracketRight" = {
        "action" = "window-consume-or-expel-right";
      };
      "Mod+Comma" = {
        "action" = "window-consume-from-right";
      };
      "Mod+Period" = {
        "action" = "window-consume-or-expel-right";
      };
      "Mod+R" = {
        "action" = "window-cycle-primary-extent";
      };
      "Mod+Shift+R" = {
        "action" = "window-cycle-primary-extent-back";
      };
      "Mod+Ctrl+Shift+R" = {
        "action" = "window-cycle-secondary-extent-back";
      };
      "Mod+Ctrl+R" = {
        "action" = "window-cycle-secondary-extent";
      };
      "Mod+F" = {
        "action" = "window-toggle-maximize";
      };
      "Mod+Shift+F" = {
        "action" = "window-toggle-fullscreen";
      };
      "Mod+M" = {
        "action" = "window-toggle-maximize-to-edges";
      };
      "Mod+C" = {
        "action" = "column-center";
      };
      "Mod+Minus" = {
        "action" = "window-modify-primary-extent -0.1";
      };
      "Mod+Equal" = {
        "action" = "window-modify-primary-extent 0.1";
      };
      "Mod+Ctrl+Minus" = {
        "action" = "window-modify-secondary-extent -0.1";
      };
      "Mod+Ctrl+Equal" = {
        "action" = "window-modify-secondary-extent 0.1";
      };
      "Mod+V" = {
        "action" = "window-toggle-floating";
      };
      "Mod+Shift+V" = {
        "action" = "window-focus-switch-floating";
      };
      "Mod+W" = {
        "action" = "column-toggle-tabbed";
      };
      "Print" = {
        "action" = "spawn noctalia msg screenshot-region";
      };
      "Ctrl+Print" = {
        "action" = "spawn noctalia msg screenshot-fullscreen";
      };
      "Alt+Print" = {
        "action" = "spawn noctalia msg screenshot-window";
      };
      "Mod+Escape" = {
        "action" = "shortcuts-inhibit-toggle";
        "allow_when_inhibited" = true;
      };
      "Mod+Shift+E" = {
        "action" = "session-quit";
      };
      "Ctrl+Alt+Delete" = {
        "action" = "session-quit";
      };
      "Mod+Shift+P" = {
        "action" = "dpms-off";
      };
      "Mod+Space" = {
        "action" = "spawn noctalia msg panel-toggle launcher";
      };
      "Mod+S" = {
        "action" = "spawn noctalia msg panel-toggle control-center";
      };
      "Mod+Grave" = {
        "action" = "spawn noctalia msg settings-toggle";
      };
      "Alt+Tab" = {
        "action" = "spawn noctalia msg window-switcher";
      };
      "XF86AudioRaiseVolume" = {
        "action" = "spawn noctalia msg volume-up";
      };
      "XF86AudioLowerVolume" = {
        "action" = "spawn noctalia msg volume-down";
      };
      "XF86AudioMute" = {
        "action" = "spawn noctalia msg volume-mute";
      };
      "XF86AudioMicMute" = {
        "action" = "spawn noctalia msg mic-mute";
      };
      "XF86MonBrightnessUp" = {
        "action" = "spawn noctalia msg brightness-up";
      };
      "XF86MonBrightnessDown" = {
        "action" = "spawn noctalia msg brightness-down";
      };
    };
  };
}

