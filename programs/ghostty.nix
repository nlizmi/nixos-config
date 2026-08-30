{
  enable = true;
  settings = {
    cursor-style = "bar";
    theme = "greenflow";
    font-family = "0xProto Nerd Font";
  };
  themes.greenflow = let
    colors = import ../data/greenflow.nix;
  in {
    background = colors.dark;
    cursor-color = colors.brighter;
    foreground = colors.brighter;
    palette = [
      "0=${colors.darker}"
      "1=${colors.vermillion}"
      "2=${colors.lime}"
      "3=${colors.orange}"
      "4=${colors.periwinkle}"
      "5=${colors.purple}"
      "6=${colors.sky}"
      "7=${colors.white}"
      "8=${colors.med}"
      "9=${colors.vermillion}"
      "10=${colors.lime}"
      "11=${colors.orange}"
      "12=${colors.periwinkle}"
      "13=${colors.purple}"
      "14=${colors.sky}"
      "15=${colors.white}"
    ];
    selection-background = colors.mint;
    selection-foreground = colors.darker;
  };
}
