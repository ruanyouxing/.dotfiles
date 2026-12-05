{pkgs, ...}: {
  boot = {
    extraModulePackages = [pkgs.linuxPackages.v4l2loopback];
    extraModprobeConfig = ''
      options v4l2loopback devices=1 video_nr=10 card_label="OBS Virtual Cam" exclusive_caps=1
    '';
    supportedFilesystems = [
      "ntfs"
      "exfat"
    ];
    initrd.kernelModules = [
      "ntfs3"
    ];
    kernelModules = [
      "v4l2loopback"
      "ntfs3"
    ];
    loader = {
      timeout = 10;
      efi = {
        canTouchEfiVariables = false;
        efiSysMountPoint = "/boot";
      };
      grub = {
        efiSupport = true;
        device = "nodev";
        efiInstallAsRemovable = true;
        configurationLimit = 10;
        gfxmodeEfi = "1920x1080";
      };
    };
  };
  environment.systemPackages = with pkgs; [ntfs3g];
  security.lockKernelModules = false;
}
