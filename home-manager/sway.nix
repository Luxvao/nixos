{ config, pkgs, mypkgs, system, ... }:

{
  wayland.windowManager.sway = {
    enable = true;
    package = null;

    wrapperFeatures = {
      gtk = true;
    };

    # Window rules & SwayFX config
    extraConfig = ''
      for_window [title="run-dialog"] floating enable
    '';
  
    config = {
      # Main modifier
      modifier = "Mod1";
      terminal = "${pkgs.alacritty}/bin/alacritty";
      menu = "${pkgs.alacritty}/bin/alacritty --title 'run-dialog' -e ${pkgs.sway-launcher-desktop}/bin/sway-launcher-desktop";

      defaultWorkspace = "1";

      # Startup programs
      startup = [
        {
          command = "${pkgs.autotiling}/bin/autotiling";
        }
      ];

      # Inputs
      input = {
        "*" = {
          xkb_layout = "us";
        };
      };

      # Output
      output = {
        DP-1 = {
          mode = "2560x1440@180Hz";
          bg = "${mypkgs.packages.${system}.nord-nixos-wallpaper}/wallpaper.png center #2e3440";
        };
      };

      keybindings = let
        modifier = config.wayland.windowManager.sway.config.modifier;
        terminal = config.wayland.windowManager.sway.config.terminal;
        menu = config.wayland.windowManager.sway.config.menu;
        left = config.wayland.windowManager.sway.config.left;
        down = config.wayland.windowManager.sway.config.down;
        up = config.wayland.windowManager.sway.config.up;
        right = config.wayland.windowManager.sway.config.right;
      in {
        # Basic keybindings
        "${modifier}+q" = "kill";
        "${modifier}+f" = "fullscreen toggle";
        "${modifier}+Return" = "exec ${terminal}";
        "${modifier}+Space" = "exec ${menu}";
        "${modifier}+${left}" = "focus left";
        "${modifier}+${down}" = "focus down";
        "${modifier}+${up}" = "focus up";
        "${modifier}+${right}" = "focus right";

        # Workspace related keybindings
        "${modifier}+1" = "workspace 1";
        "${modifier}+2" = "workspace 2";
        "${modifier}+3" = "workspace 3";
        "${modifier}+4" = "workspace 4";
        "${modifier}+5" = "workspace 5";
        "${modifier}+6" = "workspace 6";
        "${modifier}+7" = "workspace 7";
        "${modifier}+8" = "workspace 8";
        "${modifier}+9" = "workspace 9";
        "${modifier}+0" = "workspace 10";

        "${modifier}+Shift+1" = "move container to workspace 1";
        "${modifier}+Shift+2" = "move container to workspace 2";
        "${modifier}+Shift+3" = "move container to workspace 3";
        "${modifier}+Shift+4" = "move container to workspace 4";
        "${modifier}+Shift+5" = "move container to workspace 5";
        "${modifier}+Shift+6" = "move container to workspace 6";
        "${modifier}+Shift+7" = "move container to workspace 7";
        "${modifier}+Shift+8" = "move container to workspace 8";
        "${modifier}+Shift+9" = "move container to workspace 9";
        "${modifier}+Shift+0" = "move container to workspace 10";
      };

      # Window aesthetics
      window = {
        titlebar = false;
      };

      # Gaps for windows
      gaps = {
        bottom = 5;
        horizontal = 5;
        inner = 5;
        left = 5;
        outer = 5;
        right = 5;
        top = 5;
        vertical = 5;
      };

      # Colors (nord)
      colors = let
        background = "#2e3440";
        active_main = "#88c0d0";
        inactive_main = "#3b4252";
      in {
        inherit background;
        focused = {
          background = active_main;
          border = active_main;
          childBorder = active_main;
          indicator = active_main;
          text = "#ffffff";
        };
        focusedInactive = {
          inherit background;
          border = inactive_main;
          childBorder = inactive_main;
          indicator = inactive_main;
          text = "#888888";
        };
        unfocused = {
          inherit background;
          border = inactive_main;
          childBorder = inactive_main;
          indicator = inactive_main;
          text = "#888888";
        };
      };

      # Bar
      bars = [
        {
          position = "top";
          workspaceNumbers = true;
          workspaceButtons = true;

          statusCommand = "${mypkgs.packages.${system}.swaybar-script}/bin/swaybar.sh";

          extraConfig = ''
            gaps 10
          '';

          # Color config
          colors = let
            background = "#3b4252";
            active_main = "#88c0d0";
          in {
            focusedWorkspace = {
              background = active_main;
              border = active_main;
              text = background;
            };
            inherit background;
            inactiveWorkspace = {
              inherit background;
              border = background;
              text = "#e5e9f0";
            };
          };

          fonts = {
            names = [ "JetBrainsMono Nerd Font" ];
            style = "Regular";
            size = 11.0;
          };
        }
      ];
    };
  };
}
