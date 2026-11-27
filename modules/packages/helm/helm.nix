{
  perSystem =
    {
      pkgs,
      ...
    }:
    {
      packages.helm = pkgs.wrapHelm pkgs.kubernetes-helm {
        plugins = with pkgs.kubernetes-helmPlugins; [
          helm-diff
          helm-schema
        ];
      };
    };
}
