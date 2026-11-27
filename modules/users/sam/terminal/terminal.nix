{ self, moduleWithSystem, ... }:
{
  flake.modules.homeManager.terminal = moduleWithSystem (
    { self', ... }: { pkgs, ... }: {
      imports = with self.modules.homeManager; [
        git
        zsh
      ];

      # Set default editor
      home.sessionVariables.EDITOR = "nvim";

      # Define terminal packages
      home.packages = with pkgs; [
        self'.packages.nvim
        self'.packages.helm
        starship
        eza
        zoxide
        docker
        kubectl
        go
        gradle
        cargo
        rustc
        fnm
        pyenv
        jq
        unzip
        jdk17
        kubectx
      ];

      # Dotfiles
      xdg.configFile."starship.toml".source = ../dotfiles/starship.toml;
    }
  );
}
