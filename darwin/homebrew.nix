{ hostname, ... }:
let
  casks = [
    "alfred"
    "amethyst"
    "balenaetcher"
    "bitwarden"
    "brave-browser"
    "grok-build-app"
    "figma"
    "firefox"
    "ghostty"
    "gimp"
    "github"
    "google-chrome"
    "iterm2"
    "keepassxc"
    "kitty"
    "megasync"
    "meld"
    "obsidian"
    "postman"
    "slack"
    "spotify"
    "tailscale-app"
    "trezor-suite"
    "vlc"
    "zoom"
  ];
  brews = [
    "herdr"
    "k9s"
    "kind"
    "colima"
    "ripgrep"
    "stow"
    "terragrunt"
    "talosctl"
    "uv"
    "nvm"
    "yq"
  ];
  extraCasks = ./${hostname}/extra-casks.nix;
  mergedCasks = casks ++ import extraCasks;
  extraBrew = ./${hostname}/extra-brews.nix;
  mergedBrews = brews ++ import extraBrew;
in {
  enable = true;
  taps = [
    "oven-sh/bun"
    "facebook/fb"
    "mobile-dev-inc/tap"
  ];
  brews = mergedBrews;
  casks = mergedCasks;
  global = { autoUpdate = true; };
  onActivation = {
    autoUpdate = true;
    upgrade = true;
  };
}
