{ inputs, pkgs, hyprland, ... }:
{
  imports = [
    ./programs
  ];

  home.username = "centalia";
  home.homeDirectory = "/home/centalia";
 
  #Enable Hyprland
  programs.kitty.enable = true;
  wayland.windowManager.hyprland.enable = true;

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    zip
    xz
    unzip
    p7zip
    git
    neofetch
    htop
    rar

    ripgrep # recursively searches directories for a regex pattern
    jq # A lightweight and flexible command-line JSON processor
    filezilla
    flameshot
    remmina
    dsview
    xournalpp
    anydesk
    keepassxc
    droidcam
    nextcloud-client
    playerctl
    brightnessctl
    transmission_4-gtk

    vlc
    feh

    mtr # A network diagnostic tool
    dnsutils  # `dig` + `nslookup`
    ldns # replacement of `dig`, it provide the command `drill`
    nmap # A utility for network discovery and security auditing
    ipcalc  # it is a calculator for the IPv4/v6 addresses
    winbox4

    libreoffice

    #freecad
    kicad
    blender
    obs-studio
    solvespace
    gimp

    firefox
    discord
    ayugram-desktop

    kitty
    superfile
    wofi
    networkmanagerapplet
  ];
  programs.home-manager.enable = true;
  home.stateVersion = "25.11";
}
