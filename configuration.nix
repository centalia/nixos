{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix

    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  
  # Turn on Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Hostname
  networking.hostName = "NixPC"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Moscow";

  # Set UPower
  # services.upower.enable = true;

  # Set Greeter
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd start-hyprland";
        user = "greeter";
      };
    };
  };

  # Set UDisk2
  services.udisks2.enable = true;

  # Set Hyprland
  #programs.hyprland = { 
  #  enable = true;
  #  withUWSM = true;
  #};

  # Set sound
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
  };
  
  # Set users
  users.users.centalia = {
    isNormalUser = true;
    description = "Centalia";
    extraGroups = [
      "wheel"
      "video"
      "audio"
      "netdev"
      "networkmanager"
      "libvirtd"
    ];
    shell = pkgs.zsh;
    home = "/home/centalia";
  };

  # Enable libvirt
  programs.virt-manager.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
  };
  virtualisation.spiceUSBRedirection.enable = true;


  # List packages installed in system profile.
  programs.zsh ={
    enable = true;
    ohMyZsh = {
      enable = true;
      plugins =[
        "git"
        "z"
      ];
      theme = "power10k"
    }
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting = true;

    shellAliases = {
      ll = "ls -l"
      edit = "sudo -e"
      update = "sudo nixos-rebuild switch"
    };

    histSize = 10000;
    histFile = "$HOME/.zsh_history";
    setOption = [
      "HIST_IGNORE_ALL_DUPS"
    ];
  };
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # neovim
    mc
    wget
    zsh
    timeshift
    cmake
    gtkmm4
    gcc
    udiskie
    wine
    git
    ffmpeg
    ntfs3g
  ];
  
  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  system.stateVersion = "25.11"; # Did you read the comment?

}
