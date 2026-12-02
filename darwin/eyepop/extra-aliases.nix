{
  rebuild = "sudo darwin-rebuild switch --flake $HOME/.config/nix/darwin#eyepop";
  nixcheck = "darwin-rebuild build --flake $HOME/.config/nix/darwin#eyepop";
  hammerconfig = "cursor $HOME/.hammerspoon";
  keepass = "keepassxc-cli";
  danger = "claude --dangerously-skip-permissions";
  epdanger = "CLAUDE_CONFIG_DIR=~/Code/eyepop/claude-config-home claude --dangerously-skip-permissions";
}
