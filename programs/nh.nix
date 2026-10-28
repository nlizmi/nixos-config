{
  enable = true;
  flake = builtins.toString ./.;
  clean = {
    enable = true;
    extraArgs = "--keep 3";
    dates = "03:45";
  };
}
