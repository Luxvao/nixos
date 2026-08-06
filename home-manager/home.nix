{ pkgs, mypkgs, system, ... }:
let
  smypkgs = mypkgs.packages.${system};
  nm-cli = smypkgs.nm-cli.override {
    nixosFolderPath = "/home/bor/nixos";
  };

  ghidra-bin = pkgs.ghidra-bin.overrideAttrs (oldAttrs: {
    postFixup = ''
      ${oldAttrs.postFixup}

      # Add the env variable
      wrapProgram $out/bin/ghidra --set _JAVA_AWT_WM_NONREPARENTING 1
    '';
  });

in {
  imports = [
    ./sway.nix
    ./alacritty.nix
    ./helix.nix
    ./git.nix
    ./zsh.nix
    ./starship.nix
    ./eza.nix
    ./walker.nix
    ./jujutsu.nix
    ./tmux.nix
  ];

  home.username = "bor";
  home.homeDirectory = "/home/bor";

  home.stateVersion = "25.05";

  home.packages = [
    # General packages
    pkgs.alacritty
    pkgs.firefox
    pkgs.fzf
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.fastfetch
    pkgs.socat
    pkgs.lf
    pkgs.p7zip
    pkgs.file
    pkgs.binwalk
    pkgs.jq
    pkgs.onlyoffice-desktopeditors
    pkgs.jrnl
    pkgs.croc
    pkgs.bat
    pkgs.just
    pkgs.cosmic-files
    pkgs.cmus
    pkgs.adwaita-icon-theme
    pkgs.gearlever

    # Dev
    pkgs.helix
    pkgs.bash-language-server
    pkgs.gnumake
    pkgs.git
    pkgs.gitui
    pkgs.jjui
    pkgs.github-cli
    pkgs.nixd
    pkgs.nil
    pkgs.zeal
    pkgs.nix-doc
    pkgs.vscodium-fhs
    pkgs.python3
    pkgs.podman-desktop
    pkgs.cambalache

    # Rev eng
    ghidra-bin
    pkgs.imhex

    # Games
    pkgs.prismlauncher
    pkgs.cockatrice
    pkgs.gamescope
    pkgs.starsector
    pkgs.retroarch-full

    # Packages from mypkgs
    nm-cli

    # PCB design stuff
    pkgs.fritzing
    pkgs.kicad

    # ZSH plugins
    pkgs.zsh-completions
    pkgs.zsh-autocomplete
    pkgs.zsh-syntax-highlighting
    pkgs.zsh-autosuggestions
  ];

  home.sessionVariables = {
    fish_greeting = "";
  };

  programs.home-manager.enable = true;
}
