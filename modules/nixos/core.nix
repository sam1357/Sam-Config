{ self, ... }:
{
  flake.modules.generic.core = { pkgs, ... }: {
    # Nix Settings
    nixpkgs.config = {
      allowUnfree = true;
    };

    # Home Manager Global Pkgs
    home-manager.useGlobalPkgs = true;

    # Nix Experimental Features
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    # Fonts
    fonts.packages = with pkgs; [ nerd-fonts.jetbrains-mono ];
  };

  flake.modules.nixos.core = {
    imports = with self.modules.nixos; [
      self.modules.generic.core
      audio
      display
    ];

    # Virtualisation
    virtualisation.vmVariant = {
      virtualisation = {
        memorySize = 4096;
        cores = 2;
      };
    };

    # Networking
    networking.networkmanager.enable = true;

    # Time Zone
    time.timeZone = "Australia/Sydney";

    i18n.defaultLocale = "en_AU.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_AU.UTF-8";
      LC_IDENTIFICATION = "en_AU.UTF-8";
      LC_MEASUREMENT = "en_AU.UTF-8";
      LC_MONETARY = "en_AU.UTF-8";
      LC_NAME = "en_AU.UTF-8";
      LC_NUMERIC = "en_AU.UTF-8";
      LC_PAPER = "en_AU.UTF-8";
      LC_TELEPHONE = "en_AU.UTF-8";
      LC_TIME = "en_AU.UTF-8";
    };

    # Bluetooth
    hardware.bluetooth.enable = true;

    # Power Management
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;
  };
}
