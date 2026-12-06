{ userHome, hostname, pkgs, brewPrefix, ... }: {
  programs.home-manager.enable = true;
  programs.ripgrep.enable = true;
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
    gitCredentialHelper.enable = false;
  };
  programs.gpg.enable = true;
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [ "config.d/*" ];
    settings."*".ForwardAgent = true;
  };
  programs.zsh = import ./zsh.nix { inherit hostname brewPrefix userHome; };
  programs.bash = {
    enable = true;
    initExtra = ''
      [ -f "$HOME/.config/env_exports" ] && source "$HOME/.config/env_exports"
      export NVM_DIR="$HOME/.nvm"
      if [ -s "${brewPrefix}/opt/nvm/nvm.sh" ]; then
        \. "${brewPrefix}/opt/nvm/nvm.sh" --no-use
        nvm deactivate --silent >/dev/null 2>&1 || true
        nvm use --silent default >/dev/null 2>&1 || true
      fi
      [ -s "${brewPrefix}/opt/nvm/etc/bash_completion.d/nvm" ] && \. "${brewPrefix}/opt/nvm/etc/bash_completion.d/nvm"
    '';
  };
}
