{ pkgs, ... }: let
  def-font-family = "JetBrainsMono Nerd Font";
in {
  programs.alacritty = {
    enable = true;
    theme = "nord";

    settings = {
      window = {
        padding = {
          x = 10;
          y = 10;
        };
      };
      
      font = {
        normal = {
          family = def-font-family;
          style = "Regular";
        };

        bold = {
          family = def-font-family;
          style = "Bold";
        };

        italic = {
          family = def-font-family;
          style = "Italic";
        };

        bold_italic = {
          family = def-font-family;
          style = "Bold Italic";
        };
      };

      terminal = {
        shell = "${pkgs.zsh}/bin/zsh";
      };
    };
  };
}
