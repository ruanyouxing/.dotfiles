{pkgs, ...}: let
  barConfig = pkgs.runCommand "quickshell-bar-config" {} ''
    cp -r ${./.} $out
    chmod -R u+w $out
    cp ${./Theme.qml} $out/Theme.qml
  '';
in {
  home.packages = with pkgs; [
    spotifyd
    playerctl
    nerd-fonts.jetbrains-mono
  ];

  programs.quickshell = {
    enable = true;
    configs.bar = barConfig;
    activeConfig = "bar";
    systemd.enable = true;
  };
}
