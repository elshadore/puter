{
  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    baseIndex = 0;
    prefix = "C-a";
    keyMode = "vi";
    extraConfig = ''
      set-option -sa terminal-features ",xterm*:RGB"

      set -g bell-action none
      set -g status-position top

      setw -g pane-base-index 0

      unbind C-b
      bind C-a send-prefix

      bind '`' select-window -t 0

      bind '"' split-window -c "#{pane_current_path}"
      bind % split-window -h -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"

      set-option -g status-style bg=default
      set-window-option -g mode-keys vi

      set -g allow-passthrough on
      set -g set-titles on
      set -g set-titles-string "#{pane_current_command} - #{pane_current_path}"
    '';
  };
}
