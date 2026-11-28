{
  self,
  ...
}:
{
  flake.modules.nixos."users/sam" = { pkgs, ... }: {
    home-manager.users.sam = {
      imports = [
        self.modules.homeManager."users/sam"
      ];
    };

    # Need this for shell = pkgs.zsh
    programs.zsh.enable = true;

    # Define system user
    users.users.sam = {
      isNormalUser = true;
      initialPassword = "password";
      shell = pkgs.zsh;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

  };

  flake.modules.homeManager."users/sam" = {
    imports = with self.modules.homeManager; [ terminal ];

    # Home State Version
    home.stateVersion = "26.05";
  };
}
