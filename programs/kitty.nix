{
  enable = true;
  font.name = "0xProto Nerd Font";

  settings = let
    colors = import ../data/greenflow.nix;
  in {
    cursor_shape = "beam";

    background = colors.dark;
    foreground = colors.brighter;
    cursor = colors.brighter;

    selection_background = colors.mint;
    selection_foreground = colors.darker;

    color0 = colors.darker;
    color1 = colors.vermillion;
    color2 = colors.lime;
    color3 = colors.orange;
    color4 = colors.periwinkle;
    color5 = colors.purple;
    color6 = colors.sky;
    color7 = colors.white;

    color8 = colors.med;
    color9 = colors.vermillion;
    color10 = colors.lime;
    color11 = colors.orange;
    color12 = colors.periwinkle;
    color13 = colors.purple;
    color14 = colors.sky;
    color15 = colors.white;

    enabled_layouts = "splits";
  };

  keybindings = {
    "ctrl+shift+enter" = "launch --type=tab --cwd=current";
    "ctrl+enter" = "launch --location=split --cwd=current";
    "ctrl+o" = "layout_action rotate";
    "ctrl+q" = "close_window";

    "ctrl+h" = "neighboring_window left";
    "ctrl+l" = "neighboring_window right";
    "ctrl+k" = "neighboring_window up";
    "ctrl+j" = "neighboring_window down";

    "ctrl+left" = "neighboring_window left";
    "ctrl+right" = "neighboring_window right";
    "ctrl+up" = "neighboring_window up";
    "ctrl+down" = "neighboring_window down";
  };
}
