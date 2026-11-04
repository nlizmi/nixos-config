{
  enable = true;
  flake = "/etc/nixos";
  clean = {
    enable = true;
    extraArgs = "--keep 3";
    dates = "03:45";
  };
}
