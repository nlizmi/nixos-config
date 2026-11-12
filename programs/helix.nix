let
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
pkgs: {
  enable = true;
  defaultEditor = true;
  extraPackages = with pkgs; [
    texlab
    texliveFull
  ];
  languages.language-server.texlab = {
    command = "texlab";
    config.texlab.build = {
      onSave = true;
      executable = "latexmk";
      args = [
        "-xelatex"
        "-interaction=nonstopmode"
        "%f"
      ];
    };
  };
  settings = {
    theme = "greenflow";
    editor = {
      soft-wrap.enable = true;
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
  themes.greenflow = {
    palette = import ../data/greenflow.nix;
    "ui.background" = { fg = "lime"; bg = "dark"; };
    "ui.background.separator" = "lime";
    "ui.text" = "brighter";
    "ui.text.focus" = { fg = "white"; bg = "med"; };
    "ui.text.inactive" = "bright";
    "ui.text.directory" = "orange";
    "ui.cursor.normal" = { fg = "darker"; bg = "periwinkle"; };
    "ui.cursor.insert" = { fg = "darker"; bg = "mint"; };
    "ui.cursor.select" = { fg = "darker"; bg = "orange"; };
    "ui.cursor.primary.normal" = { fg = "darker"; bg = "periwinkle"; modifiers = [ "rapid_blink" ]; underline.style = "line"; };
    "ui.cursor.primary.insert" = { fg = "darker"; bg = "mint"; modifiers = [ "rapid_blink" ]; underline.style = "line"; };
    "ui.cursor.primary.select" = { fg = "darker"; bg = "orange"; modifiers = [ "rapid_blink" ]; underline.style = "line"; };
    "ui.selection" = { fg = "darker"; bg = "orange"; };
    "ui.gutter" = { bg = "darker"; };
    "ui.linenr" = "med";
    "ui.linenr.selected" = "bright";
    "ui.statusline" = { fg = "white"; bg = "med"; };
    "ui.statusline.normal" = { fg = "darker"; bg = "periwinkle"; modifiers = [ "bold" ]; };
    "ui.statusline.insert" = { fg = "darker"; bg = "mint"; modifiers = [ "bold" ]; };
    "ui.statusline.select" = { fg = "darker"; bg = "orange"; modifiers = [ "bold" ]; };
    "ui.bufferline" = { fg = "brighter"; bg = "dark"; };
    "ui.bufferline.active" = { fg = "white"; bg = "med"; };
    "ui.bufferline.background" = { bg = "darker"; };
    "ui.menu" = { fg = "brighter"; bg = "darker"; };
    "ui.menu.selected" = { fg = "white"; bg = "med"; };
    "ui.popup" = { fg = "lime"; bg = "darker"; };
    "ui.help" = { fg = "lime"; bg = "darker"; };
    "ui.window" = "lime";
    "ui.highlight" = "lime";
    "ui.virtual.inlay-hint" = { fg = "bright"; bg = "darker"; };
    "ui.virtual.inlay-hint.parameter" = { fg = "periwinkle"; bg = "darker"; };
    "ui.virtual.inlay-hint.type" = { fg = "sky"; bg = "darker"; };
    "error" = "vermillion";
    "warning" = "orange";
    "info" = "sky";
    "hint" = "periwinkle";
    "diagnostic" = { underline.style = "dashed"; };
    "attribute" = "white";
    "type" = "sky";
    "type.enum.variant" = "orange";
    "constructor" = "sky";
    "constant" = "orange";
    "constant.character.escape" = "lime";
    "constant.numeric" = "purple";
    "string" = "orange";
    "comment" = "bright";
    "comment.line.documentation" = "orange";
    "comment.block.documentation" = "orange";
    "variable" = { fg = "white"; modifiers = [ "italic" ]; };
    "variable.builtin" = "lime";
    "variable.parameter" = "periwinkle";
    "variable.other.member" = "white";
    "label" = "orange";
    "punctuation" = "brighter";
    "punctuation.special" = "vermillion";
    "keyword" = "lime";
    "operator" = "vermillion";
    "function" = "mint";
    "function.macro" = "vermillion";
    "function.special" = "vermillion";
    "tag" = "lime";
    "namespace" = "sky";
    "special" = "vermillion";
    "markup" = "white";
    "diff.plus" = "mint";
    "diff.minus" = "vermillion";
    "diff.delta" = "lime";
    "diff.delta.conflict" = "orange";
  };
}
