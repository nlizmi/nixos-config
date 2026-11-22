let
  colors = import ../data/greenflow.nix;
in
{
  enable = true;
  systemd.enable = true;
  customPalettes.greenflow = {
    version = 2;
    dark = {
      primary = colors.lime;
      on_primary = colors.darker;

      secondary = colors.periwinkle;
      on_secondary = colors.darker;

      tertiary = colors.orange;
      on_tertiary = colors.darker;

      error = colors.vermillion;
      on_error = colors.darker;

      surface = colors.darker;
      on_surface = colors.white;
      surface_container = colors.dark;
      on_surface_variant = colors.brighter;

      outline_variant = colors.bright;
      shadow = colors.darker;

      hover = colors.med;
      on_hover = colors.white;

      terminal = let
        ansiColors = {
          black = colors.darker;
          red = colors.vermillion;
          green = colors.lime;
          yellow = colors.orange;
          blue = colors.periwinkle;
          magenta = colors.purple;
          cyan = colors.sky;
          white = colors.white;
        };
      in
      {
        background = colors.dark;
        foreground = colors.brighter;
        cursor = colors.brighter;
        cursor_text = colors.darker;
        selection_bg = colors.mint;
        selection_fg = colors.darker;
        
        normal = ansiColors;
        bright = ansiColors // {
          black = colors.med;
        };
      };
    };
  };

  settings.theme = {
    source = "custom";
    custom_palette = "greenflow";
    mode = "dark";
  };
}
