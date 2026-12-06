{
    swapDevices =  [
    {
        device = "/var/lib/swapfile";
        size = 16 * 1024;
      }
    ];
    boot.kernelParams = ["resume_offset=12384256"];
    boot.resumeDevice = "/dev/disk/by-uuid/4132313d-1171-4462-ba3e-22077be1c1ff";
    powerManagement.enable = true;
}
