{ config, ... }: {
  networking.hostName = "toadinator";
  
  swapDevices = [
    {
      device = "/swapfile";
      size = 16 * 1024;
    }
  ];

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

  # fileSystems = let
  #   folders = [
  #     "Downloads"
  #     "Documents"
  #     "Pictures"
  #     "Videos"
  #     "Music"
  #   ];
  # in builtins.listToAttrs (
  #   map (folder: {
  #     name = "/home/nlizmi/${folder}";
  #     value = {
  #       device = "/data/nlizmi/${folder}";
  #       fsType = "none";
  #       options = [ "bind" ];
  #       depends = [ "/data" ];
  #     };
  #   }) folders
  # );
}
