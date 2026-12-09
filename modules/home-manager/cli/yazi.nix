{pkgs, ...}: {
  programs.yazi = {
    enable = true;
    enableNushellIntegration = true;
    plugins = {
      inherit (pkgs.yaziPlugins) smart-enter ouch;
      smart-tab = pkgs.writeTextDir "main.lua" ''
        --- @sync entry
        return {
          entry = function()
            local h = cx.active.current.hovered
            ya.emit("tab_create", h and h.cha.is_dir and { h.url } or { current = true })
          end,
        }
      '';
    };
    keymap = {
      mgr = {
        prepend_keymap = [
          {
            on = "<Enter>";
            run = "plugin smart-enter";
            desc = "Smart enter";
          }
          {
            on = ["t" "t"];
            run = "plugin smart-tab";
            desc = "Smart-tab";
          }
        ];
      };
    };
    settings = {
      opener = {
        edit = [
          {
            run = "nvim %s";
            block = true;
            for = "unix";
            desc = "Edit";
          }
        ];
        view-image = [
          {
            run = "ristretto %s";
            desc = "View image";
            orphan = true;
            for = "unix";
          }
        ];
        view-video = [
          {
            run = ''mpv %s'';
            desc = "Play video";
            orphan = true;
            for = "unix";
          }
        ];
        play-audio = [
          {
            run = "mpv %s";
            desc = "Play audio";
            orphan = true;
            for = "unix";
          }
        ];
        view-pdf = [
          {
            run = "zathura %s";
            desc = "View PDF";
            orphan = true;
            for = "unix";
          }
        ];
        browse = [
          {
            run = "brave %s";
            desc = "Open in Brave";
            orphan = true;
            for = "unix";
          }
        ];
      };
      open = {
        rules = [
          {
            mime = "text/html";
            use = "browse";
          }
          {
            mime = "text/*";
            use = "edit";
          }
          {
            mime = "image/*";
            use = "view-image";
          }
          {
            mime = "video/*";
            use = "view-video";
          }
          {
            mime = "audio/*";
            use = "play-audio";
          }
          {
            mime = "application/pdf";
            use = "view-pdf";
          }
          {
            mime = "application/epub+zip";
            use = "view-pdf";
          }
          {
            mime = "*";
            use = "edit";
          }
        ];
      };
      mgr = {
        show_hidden = true;
        sort_by = "mtime";
        sort_reverse = true;
        sort_dir_first = false;
      };
    };
  };
}
