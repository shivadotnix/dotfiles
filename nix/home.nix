{ config, pkgs, ... }:

{
  home.username = "rust";
  home.homeDirectory = "/home/rust";
  home.stateVersion = "26.05";

  programs.bash = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch";
    };
    initExtra = ''
      export PS1="╭── (\u❄\h) ─── [\w] ─── \d | \t \n╰──── >>> \$   "
    '';
  };
  home.packages = with pkgs; [
    pfetch
    kitty
    fastfetch
    cmatrix
    lavat
    bat
    neovim
    rustc
    cargo
    rust-analyzer
    gcc
    cmake
    kdePackages.dolphin
    qimgv
    git
    swaybg
    google-chrome
    zed-editor
  ];
}
