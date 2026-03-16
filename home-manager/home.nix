{config, pkgs, ... }:

{

  imports = [
    ../modules/suckless.nix
  ];

  home.stateVersion = "25.11";

  home.username = "imkabir";
  home.homeDirectory = "/home/imkabir";
  programs.home-manager.enable = true;

  xsession = {
    enable = true;
    windowManager.command = "${pkgs.dwm}/bin/dwm";
  };
  
  home.packages = with pkgs; [
    vim
    xclip
    qutebrowser
    tmux
  ];


  programs.git = {
    enable = true;
    settings.user.name = "ImtiazKabir";
    settings.user.email = "imtiazkabir.imtiaz@gmail.com";
    settings.init.defaultBranch = "main";
  };
}

