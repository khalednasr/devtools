let
  name = "yazi";

  customPackage =
    pkgs:
    pkgs.yazi.override {
      flavors = {
        gruvbox-light = pkgs.fetchFromGitHub {
          owner = "Sh00Fly";
          repo = "gruvbox-light.yazi";
          rev = "607dad36fa847be74d1e9efd8f35eb4328e45672";
          hash = "sha256-2Lp6vZ8XfQv13vPuw4+HPP8vORg8ewCtZ5VOOsXVq8E=";
        };
        gruvbox-dark = pkgs.fetchFromGitHub {
          owner = "bennyyip";
          repo = "gruvbox-dark.yazi";
          rev = "71b03f6a382188a37e76d9e0b94332ee7146ea9c";
          hash = "sha256-ctGclLIOVQIXSM+8RJL43hEx1C7ecxAgjPs7BzZHo4A=";
        };
      };

      settings = {
        theme.flavor = {
          light = "gruvbox-light";
          dark = "gruvbox-dark";
        };
        yazi = {
          mgr.ratio = [
            0
            3
            3
          ];

          plugin.prepend_previewers = [
            {
              mime = "video";
              run = "noop";
            }
          ];
        };
      };
    };
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = customPackage pkgs;
    };
}
