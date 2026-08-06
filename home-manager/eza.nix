{ ... }:

{
  programs.eza = {
    enable = true;

    enableZshIntegration = true;
    colors = "always";
    extraOptions = [
      "-l"
      "--icons"
    ];
  };
}
