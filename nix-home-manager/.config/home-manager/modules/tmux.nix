{ ... }:

{
  programs.tmux = {
    enable = true;

    # Enable mouse support (click panes, drag borders, scroll)
    mouse = true;

    # Faster key response
    escapeTime = 0;

    # Custom keybindings
    extraConfig = ''
      # Vim-like pane navigation with Alt + h/j/k/l (no prefix required)
      bind -n M-h select-pane -L
      bind -n M-j select-pane -D
      bind -n M-k select-pane -U
      bind -n M-l select-pane -R
    '';
  };
}
