{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;

    prefix = "C-a";

    mouse = true;

    shell = "${pkgs.zsh}/bin/zsh";

    terminal = "tmux-256color";

    extraConfig = ''
      unbind '"'
      unbind %
      bind s split-window -v
      bind v split-window -h
  
      bind l select-pane -L
      bind h select-pane -R
      bind k select-pane -U
      bind j select-pane -D
  
      unbind ,
      bind r command-prompt -I "#W" "rename-window '%%'"
  
      # DESIGN TWEAKS
      # don't do anything when a 'bell' rings
      set -g visual-activity off
      set -g visual-bell off
      set -g visual-silence off
      setw -g monitor-activity off
      set -g bell-action none
  
      # clock mode
      setw -g clock-mode-colour '#88C0D0'   # Nord frost blue
  
      # copy mode
      setw -g mode-style 'fg=#2E3440 bg=#81A1C1 bold'  # dark bg, light blue text
  
      # panes
      set -g pane-border-style 'fg=#4C566A'           # Nord dark gray
      set -g pane-active-border-style 'fg=#88C0D0'    # Nord frost blue
  
      # statusbar
      set -g status-position bottom
      set -g status-justify left
      set -g status-style 'fg=#D8DEE9 bg=#2E3440'    # light text on dark background
      set -g status-left ""
      set -g status-left-length 10
      set -g status-right-style 'fg=#5e81ac bg=#2e3440'  # dark text on frost blue
      set -g status-right '%Y-%m-%d %H:%M '
      set -g status-right-length 50
      setw -g window-status-current-style 'fg=#2E3440 bg=#81A1C1'  # dark text on light blue
      setw -g window-status-current-format ' #I #W #F '
      setw -g window-status-style 'fg=#D8DEE9 bg=#3B4252'           # light text on dark gray
      setw -g window-status-format ' #I #[fg=#ECEFF4]#W #[fg=#88C0D0]#F '
      setw -g window-status-bell-style 'fg=#BF616A bg=#D08770 bold'  # Nord red/orange for alerts
  
      # messages
      set -g message-style 'fg=#ECEFF4 bg=#5E81AC bold'  # light text on medium blue
    '';
  };
}
