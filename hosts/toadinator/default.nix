{ config, ... }: {
  networking.hostName = "toadinator";
  
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      open = false;
      modesetting.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    };
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  fileSystems = let
    folders = [
      "Downloads"
      "Documents"
      "Pictures"
      "Videos"
      "Music"
    ];
  in builtins.listToAttrs (
    map (folder: {
      name = "/home/nlizmi/${folder}";
      value = {
        device = "/data/nlizmi/${folder}";
        fsType = "none";
        options = [ "bind" ];
        depends = [ "/data" ];
      };
    }) folders
  );
}
