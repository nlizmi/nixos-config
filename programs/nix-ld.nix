pkgs: {
  enable = true;
  libraries = pkgs.steam-run.args.multiPkgs pkgs;
}
