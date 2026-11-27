{
  flake.modules.homeManager.zsh = { pkgs, ... }: {
    programs.fzf.enable = true;
    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      history = {
        size = 1000;
        save = 1000;
        append = true;
      };
      shellAliases = {
        py = "python3";
        v = "nvim";
        vim = "nvim";
        c = "z";
        cd = "z";
        d = "docker";
        dc = "docker compose";
        dcu = "docker compose up -d";
        dcub = "docker compose up --build -d";
        dcd = "docker compose down";
        k = "kubectl";
        kc = "kubectx";
        kn = "kubens";
        cl = "clear";
        ld = "eza -lD --icons";
        lf = "eza -lf --color=always --icons | grep -v /";
        lh = "eza -dl .* --group-directories-first --icons";
        ll = "eza -al --group-directories-first --icons";
        ls = "eza --color=always --sort=size --icons";
        l = "eza -l --color=always --sort=size --icons";
        lt = "eza -al --sort=modified --icons";
        goops = "git commit --amend --no-edit";
      };
      plugins = [
        {
          name = "fzf-tab";
          src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
        }
        {
          name = "zsh-defer";
          src = "${pkgs.zsh-defer}/share/zsh-defer";
        }
        {
          name = "evalcache";
          src = pkgs.fetchFromGitHub {
            owner = "mroth";
            repo = "evalcache";
            rev = "7479c02bb524801bb898f7447ea14fd4f5478fa9";
            sha256 = "sha256-o8x/dw+wZPhE+VFrV4Zh6xONTqXIcktvNWBxnkrQOXY=";
          };
          file = "evalcache.plugin.zsh";
        }
      ];
      initContent = ''
        source ${../dotfiles/.zshrc};
      '';
      oh-my-zsh = {
        enable = true;
        plugins = [
          "git"
        ];
      };
    };
  };
}
