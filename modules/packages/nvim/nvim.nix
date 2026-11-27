{ inputs, ... }:
{
  perSystem =
    {
      pkgs,
      system,
      ...
    }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      packages.nvim = pkgs.wrapNeovimUnstable pkgs.neovim-unwrapped {
        wrapRc = true;
        withPython3 = false;
        withRuby = false;

        luaRcContent = ''
          require("config.lazy")
        '';
        plugins = with pkgs.vimPlugins; [
          (pkgs.vimUtils.buildVimPlugin {
            pname = "sam-nvim-config";
            version = "0.1.0";
            doCheck = false;

            src = pkgs.runCommand "sam-nvim-config" { } ''
              mkdir -p $out/lua
              cp -r ${./lua}/. $out/lua/
            '';
          })
          lazy-nvim
        ];
      };
    };
}
