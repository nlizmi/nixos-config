{
  networking.hostName = "frogtop";

  swapDevices = [
    {
      device = "/swapfile";
      size = 8 * 1024;
    }
  ];

  boot.zswap.enable = true;
}
