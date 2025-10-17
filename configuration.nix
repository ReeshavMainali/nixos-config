{ config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  # CRITICAL: Intel Core Ultra (Meteor Lake) specific kernel parameters
  # These fix graphics performance issues common with this processor
  boot.kernelParams = [
    "i915.enable_psr=0"  
    "i915.enable_fbc=1"  
  ];

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "zenbook"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;
  
  # Enable flakes permanently
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  # Intel graphics - Essential for Core Ultra
  hardware.graphics = {
    enable = true;
    enable32Bit = true;  # For 32-bit games/apps
  };

  # Allow redistributable firmware (microcode, firmware blobs for devices)
  # This is useful for Intel wifi/bluetooth and firmware updates.
  hardware.enableRedistributableFirmware = true;
  
  # Gaming optimizations
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
  
   # Enable gamemode for better gaming performance
  programs.gamemode.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Kathmandu";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    jack.enable = false;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.reeves = {
    isNormalUser = true;
    description = "Reeshav Mainali";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "docker" ];
    shell = pkgs.zsh; 
  };

  # Ensure wheel group can use sudo. Keep password required for safety.
  security.sudo.enable = true;
  security.sudo.wheelNeedsPassword = true;

  # Enable Zsh as the default shell
  programs.zsh.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim
    git
    wget
    curl
    btop
  ];

  # Programs to be removed from GNOME (optional)
  environment.gnome.excludePackages = with pkgs; [
    gnome-music
    epiphany
  ];
  
  # MongoDB for development
  services.mongodb = {
    enable = true;
    package = pkgs.mongodb;
  };

   # Enable auto-cpufreq service
  services.auto-cpufreq.enable = true;

  # Recommended configuration for better battery/performance balance.
  services.auto-cpufreq.settings = {
    battery = {
      governor = "powersave";
      turbo = "never"; # Disable turbo boost on battery
    };
    charger = {
      governor = "performance";
      turbo = "auto"; # Allow turbo boost when plugged in
    };
  };

  # Environment Variables
  environment.variables = {
    QT_QPA_PLATFORMTHEME = "qt5ct";
    EDITOR = "nvim";
  };

  # CRITICAL: Disable conflicting services
  services.power-profiles-daemon.enable = false;

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
 
  # Allow KDE Connect / GSConnect (discovery & data transfer):
  networking.firewall.allowedTCPPorts = lib.range 1714 1764;
  networking.firewall.allowedUDPPorts = lib.range 1714 1764 ++ [ 5353 ];


  # This value determines the NixOS release from which the default
  system.stateVersion = "25.05"; # Did you read the comment?

}
