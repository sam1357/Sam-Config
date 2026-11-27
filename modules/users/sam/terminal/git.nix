{
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;
      settings.user = {
        email = "samuel.zheng1357@gmail.com";
        name = "Samuel Zheng";
      };
    };
  };
}
