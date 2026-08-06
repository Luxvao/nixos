{ pkgs, ... }:

let
  # Thank you to fxbrit on Github for this zsh theme (I had to modify it to work with the current version of zsh)! https://github.com/fxbrit/nord-extended
  oh-my-zsh = pkgs.oh-my-zsh.overrideAttrs (prevAttrs: {
    installPhase = ''
      ${prevAttrs.installPhase}

      cat <<EOF > $outdir/themes/nord.zsh-theme
      ZSH_THEME_GIT_PROMPT_PREFIX="%F{white} on %F{yellow}\xee\x82\xa0 "
      ZSH_THEME_GIT_PROMPT_SUFFIX="%F{yellow}"
      ZSH_THEME_GIT_PROMPT_DIRTY=" %F{red}*%f"
      ZSH_THEME_GIT_PROMPT_CLEAN=""
      
      PROMPT='%F{blue}%n %F{white}at %F{cyan}%m %F{white}in %F{green}%3c%f
      %F{white}› %f'
      EOF
    '';
  });
in {
  programs.zsh = {
    enable = true;

    enableCompletion = true;

    autosuggestion.enable = true;

    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      package = oh-my-zsh;

      plugins = [
        "podman"
        "git"
        "fzf"
      ];

      # theme = "nord";
    };

    shellAliases = {
      cat = "bat";
    };
  };
}
