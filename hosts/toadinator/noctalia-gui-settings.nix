# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/nlizmi/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./noctalia-gui-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    audio.enable_overdrive = true;
    backdrop = {
      enabled = true;
      tint_intensity = 0.6999999843537807;
    };
    bar.default = {
      background_opacity = 0.6999999843537807;
      capsule = true;
      capsule_fill = "surface";
      capsule_group = [
        {
          accordion = false;
          accordion_direction = "end";
          border_width = 1.0;
          enabled = true;
          fill = "tertiary";
          foreground = "on_tertiary";
          id = "g2";
          members = [ "terminal" "Todo" "clipboard" "widget" "mirror" ];
          opacity = 1.0;
          padding = 6.0;
        }
        {
          accordion = false;
          accordion_direction = "end";
          border_width = 1.0;
          enabled = true;
          fill = "primary";
          foreground = "on_primary";
          id = "g3";
          members = [ "volume" ];
          opacity = 1.0;
          padding = 6.0;
        }
        {
          accordion = false;
          accordion_direction = "end";
          border_width = 1.0;
          enabled = true;
          fill = "secondary";
          foreground = "on_secondary";
          id = "g4";
          members = [ "bluetooth" "network" ];
          opacity = 1.0;
          padding = 6.0;
        }
        {
          accordion = false;
          accordion_direction = "start";
          border_width = 1.0;
          enabled = true;
          fill = "surface";
          id = "g1";
          members = [ "ram" "cpu" "GPU" "network_rx" "btop" ];
          opacity = 1.0;
          padding = 6.0;
        }
      ];
      center = [ "clock" "weather" ];
      concave_edge_corners = false;
      contact_shadow = true;
      dead_zone.actions = {
        left = "panel-toggle control-center home";
        middle = "settings-open bar";
        right = "none";
      };
      end = [ "group:g1" "tray" "group:g4" "group:g3" "bar_2" "settings" "session" ];
      margin_ends = 16;
      padding = 6;
      panel_overlap = 0;
      radius = 80;
      radius_top_left = 0;
      radius_top_right = 0;
      start = [
        "nix-monitor"
        "workspaces"
        "launcher"
        "group:g2"
        "notifications"
        "media"
      ];
    };
    battery = {
      device."/org/freedesktop/UPower/devices/headset_dev_3C_B0_ED_D2_F4_46".warning_threshold = 20;
      warning_threshold = 20;
    };
    bluetooth.connection_notifications = true;
    brightness.minimum_brightness = 0.009999999776482582;
    calendar = {
      account = {
        nbl25 = {
          color = "secondary";
          name = "nbl25";
          type = "google";
        };
        suburbanflats = {
          color = "tertiary";
          name = "suburbanflats";
          type = "google";
        };
      };
      dedupe_events = true;
      enabled = true;
      event_date_format = "%A, %b %-d";
      event_time_format = "%-I:%M %P";
      refresh_minutes = 10;
    };
    config_version = 20;
    control_center = {
      calendar = {
        hide_past_events = true;
        show_events_location = true;
      };
      media.show_visualizer = false;
      shortcuts = [
        {
          type = "notification";
        }
        {
          type = "caffeine";
        }
        {
          type = "nightlight";
        }
        {
          type = "dark_mode";
        }
      ];
      width = 1000;
    };
    desktop_widgets = {
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = { };
      widget_order = [ ];
    };
    dock.inactive_opacity = 0.8499999810010195;
    location.address = "Mount Airy, Maryland";
    lockscreen.transition = [ "disc" "honeycomb" "stripes" "wipe" ];
    lockscreen_widgets = {
      enabled = false;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        "lockscreen-login-box@DP-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "DP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@DP-2" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@DP-3" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 1920.0;
          cy = 1978.0;
          output = "DP-3";
          placement_height = 2160.0;
          placement_width = 3840.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@DP-4" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "DP-4";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@HDMI-A-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 2560.0;
          cy = 1440.0;
          output = "HDMI-A-1";
          placement_height = 1440.0;
          placement_width = 2560.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@eDP-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 1120.0;
          cy = 1218.0;
          output = "eDP-1";
          placement_height = 1400.0;
          placement_width = 2240.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
      };
      widget_order = [
        "lockscreen-login-box@DP-1"
        "lockscreen-login-box@DP-3"
        "lockscreen-login-box@HDMI-A-1"
        "lockscreen-login-box@eDP-1"
        "lockscreen-login-box@DP-2"
        "lockscreen-login-box@DP-4"
      ];
    };
    notification = {
      background_opacity = 0.8499999810010195;
      layer = "overlay";
      position = "top_left";
    };
    plugin_settings = {
      "alexander/screen-toolkit" = {
        panel_open_near_click = true;
        panel_placement = "attached";
        pick_open_near_click = true;
        pick_placement = "attached";
        result_open_near_click = true;
        result_placement = "attached";
      };
      "avivbintangaringga/nix-monitor" = {
        clean_command = "nh clean all --keep 3";
        close_on_enter = false;
        generation_check_interval = 10;
        optimize_command = "nix store optimise";
        system_stats_check_duration_threshold = 5;
        system_stats_check_interval = 10;
        update_check_duration_threshold = 1;
        update_command = "nix flake update --flake /etc/nixos; nh os switch";
      };
      "dmopp/settings-to-nix" = {
        panel_open_near_click = true;
        panel_position = "auto";
        target_path = "/etc/nixos/hosts/toadinator/noctalia-gui-settings.nix";
      };
      "icefish/phone-connect".battery_display = "hidden";
      "mindnbytes/nix-status" = {
        flake_dir = "/etc/nixos";
        nixos_configuration = "nixos";
      };
      "oldirtty/color_picker" = {
        circular-swatch = false;
        lowercase-hex = true;
        panel_open_near_click = true;
        panel_placement = "attached";
      };
    };
    plugins.enabled = [
      "oldirtty/color_picker"
      "elijaharch/wl-screen-mirror"
      "avivbintangaringga/nix-monitor"
      "noctalia/umbriel-companion"
      "alexander/screen-toolkit"
      "dmopp/settings-to-nix"
    ];
    shell = {
      date_format = "%A, %F";
      font_family = "0xProto Nerd Font";
      greeter_sync.auto_sync = true;
      launcher = {
        app_grid = true;
        category_icons_only = true;
        default_view = "pinned";
        layout = "simple";
        pinned = [
          "zen"
          "kitty"
          "dev.noctalia.luciole"
          "code"
          "md.obsidian.Obsidian"
          "spotifast"
        ];
        show_session_button = false;
        show_settings_button = false;
        sort_by_usage = false;
      };
      niri_overview_type_to_launch_enabled = true;
      panel = {
        clipboard_placement = "attached";
        clipboard_position = "auto";
        open_near_click_clipboard = true;
        open_near_click_control_center = true;
      };
      password_style = "random";
      polkit_agent = true;
      screenshot = {
        annotate = true;
        confirm_region = true;
        directory = "/home/nlizmi/Pictures/Screenshots";
        remember_last_region = true;
        skip_annotate_on_copy_save = true;
      };
      time_format = "%-I:%M %P";
      umbriel_overview_type_to_launch_enabled = true;
    };
    theme = {
      builtin = "Kanagawa";
      community_palette = "Oxide";
      custom_palette = "greenflow";
      source = "custom";
      templates.builtin_ids = [ "gtk3" "gtk4" "kcolorscheme" "luciole" "qt" "umbriel" ];
      wallpaper_scheme = "soft";
    };
    weather = {
      effects = false;
      refresh_minutes = 10;
      unit = "imperial";
    };
    widget = {
      GPU = {
        glyph = "chart-grid-dots";
        stat = "gpu_usage";
        type = "sysmon";
      };
      Todo = {
        actions.left = "exec xdg-terminal-exec -- todo";
        glyph = "checkbox";
        type = "launcher";
      };
      audio_visualizer = {
        color_2 = "secondary";
        mirrored = false;
        show_when_idle = true;
      };
      bar_2.type = "noctalia/umbriel-companion:bar";
      battery.actions.right = "power-cycle";
      btop = {
        actions.left = "exec xdg-terminal-exec -- btop";
        color = "tertiary";
        glyph = "heart-rate-monitor";
        type = "custom_button";
      };
      clock.format = "%-I:%M %P on %a, %b %-d";
      launcher.glyph = "rocket";
      media = {
        hide_when_no_media = true;
        show_progress = true;
        title_scroll = "on_hover";
      };
      mirror.type = "elijaharch/wl-screen-mirror:mirror";
      network = {
        show_label = false;
        vpn_status = "both";
      };
      network_rx.network_speed_compact = true;
      nix-monitor = {
        checking_color = "secondary";
        show_text = false;
        type = "avivbintangaringga/nix-monitor:nix-monitor";
        unknown_color = "error";
        up_to_date_color = "on_surface";
        up_to_date_glyph = "snowflake";
        update_available_color = "tertiary";
      };
      notifications.actions.right = "notification-clear-active";
      ram.stat = "ram_pct";
      session = {
        capsule = true;
        capsule_fill = "error";
        capsule_foreground = "on_error";
      };
      terminal = {
        actions.left = "exec xdg-terminal-exec";
        glyph = "terminal";
        type = "custom_button";
      };
      tray.hidden = [ "nm-applet" ];
      widget.type = "oldirtty/color_picker:widget";
    };
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
