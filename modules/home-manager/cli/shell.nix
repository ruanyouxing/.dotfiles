{pkgs, ...}: {
  programs = {
    starship = {
      enable = true;
      enableNushellIntegration = true;
      settings = {
        nix_shell = {
          symbol = "󱄅 ";
          heuristic = true;
        };
      };
    };
    zoxide = {
      enable = true;
      enableNushellIntegration = true;
    };
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableNushellIntegration = true;
    };
    nushell = {
      enable = true;
      shellAliases = {
        lg = "${pkgs.lazygit}/bin/lazygit";
        g = "git";
        nixcheck = "nix flake check";
        nixupdate = "nix flake update";
        #   # record = "${pkgs.ffmpeg_6}/bin/ffmpeg -video_size 1920x1080 -framerate 60 -f x11grab -i :0.0 output.mkv";
        #   startx = "startx ~/.xinitrc > /dev/null out+err>";
        j = "cd (fd --type d | fzf)";
        v = "nvim (fd --type f | fzf)";
        _nv = "nix run $'($env.HOME)/.dotfiles/nvim#devMode'";
        nixos-cleanall = "nh clean all --ask";
        nixos-search = "nh search";
        nix-shell = "nix-shell --command nu";
        cp = "xcp";
      };
      settings = {
        edit_mode = "vi";
        show_banner = false;
      };
      extraLogin = ''
        if (^uwsm check may-start | complete | get exit_code) == 0 {
          exec uwsm start hyprland-uwsm.desktop
        }
      '';
    };
  };
}
