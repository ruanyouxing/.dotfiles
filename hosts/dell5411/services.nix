{
  services = {
    logind.settings.Login.HandleLidSwitch = "lock";
    upower = {
      enable = true;
      percentageLow = 20;
    };
  };
}
