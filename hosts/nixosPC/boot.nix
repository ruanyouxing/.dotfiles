{
  pkgs,
  # inputs,
  catppuccinFlavor,
  catppuccinAccent,
  lib,
  ...
}: let
  # bad_apple = inputs.bad-apple-plymouth.packages.${pkgs.system}.default;
in {
  environment.systemPackages = [pkgs.sbctl];
  boot = {
    loader.grub.enable = lib.mkForce false;
    loader.limine = {
      enable = true;
      resolution = "1920x1080";
      secureBoot.enable = true;
      maxGenerations = 5;
      efiInstallAsRemovable = true;
      extraEntries = ''
        /Windows 
        protocol: efi
        resolution:1920x1080
        path: boot():/EFI/Microsoft/Boot/bootmgfw.efi

        /UEFI Shell
        protocol: efi
        resolution:1920x1080
        path: boot():/EFI/BOOT/tools/shellx64.efi

        /MOK Manager
        protocol: efi
        resolution:1920x1080
        path: boot():/EFI/BOOT/tools/MokManager.efi
     '';
    };
    kernelParams = [
      "loglevel=3"
      "quiet"
      "splash"
      "amdgpu"
      "radeon.cik_support=0"
      "amdgpu.cik_support=1"
      "amdgpu.si_support=1"
      "radeon.si_support=0"
      "amdgpu.modeset=1"
      "rd.udev.log_priority=3"
      "vt.global_cursor_default=0"
    ];
    kernelModules = [
      "amdgpu"
      "ntfs3"
      "v4l2loopback"
    ];
    extraModulePackages = [pkgs.linuxPackages.v4l2loopback];
    # lanzaboote = {
    #   enable = true;
    #   pkiBundle = "/var/lib/sbctl/";
    # };
    # plymouth = {
    #   enable = true;
    #   theme = "bad_apple";
    #   themePackages = [bad_apple];
    # };
  };
  # systemd.services.plymouth-quit.serviceConfig.ExecStartPre = "${pkgs.busybox}/bin/sleep 4";
  # catppuccin.plymouth.enable = false;
  catppuccin.limine = {
    enable = true;
    accent = catppuccinAccent;
    flavor = catppuccinFlavor;
  };
}
