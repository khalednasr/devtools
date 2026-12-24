let
  name = "yazi";

  customPackage =
    pkgs:
    pkgs.yazi.override {
      extraPackages = [
        pkgs.trash-cli
        pkgs.sshfs
      ];

      plugins = with pkgs.yaziPlugins; {
        inherit
          mount
          restore
          compress
          ;

        sshfs = pkgs.fetchFromGitHub {
          owner = "uhs-robert";
          repo = "sshfs.yazi";
          rev = "7ba17a8c8498fca9f0a9c437704e74b56d96ed96";
          hash = "sha256-TS3/xl8jbbCoF1LzPYvmG9BRqvlzPg4EZRErlL7S2/M=";
        };

        what-size = pkgs.fetchFromGitHub {
          owner = "pirafrank";
          repo = "what-size.yazi";
          rev = "179ebf69c9c3ade40cacc0f25e9557a43427c6ca";
          hash = "sha256-7q/45TopqbojNRvYDmP9+hgSGPmiyLHBcV051qpOB2Y=";
        };
      };

      flavors = {
        gruvbox-material = pkgs.fetchFromGitHub {
          owner = "matt-dong-123";
          repo = "gruvbox-material.yazi";
          rev = "e0fd2d800aeb6adb680496b1a5ef125b901b7413";
          hash = "sha256-mfIdFIe++jRDbTQBcLlpAq91JzmgL2SvqPxkYuCnKdQ=";
        };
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

      initLua = pkgs.writeTextFile {
        name = "yazi-init.lua";
        text = ''
          require("sshfs"):setup()
        '';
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

          opener.open = [
            {
              run = "xdg-open %s";
              desc = "Open";
              orphan = true;
            }
          ];

          plugin.prepend_previewers = [
            {
              mime = "video";
              run = "noop";
            }
          ];
        };

        keymap = {
          mgr.prepend_keymap = [
            {
              run = "find";
              on = "ö";
              desc = "Search";
            }

            {
              run = [
                ''shell -- (command -v wl-copy && (for path in %s; do echo "file://$path"; done | wl-copy -t text/uri-list)) || true''
                "yank"
              ];
              on = "y";
              desc = "Yank and copy to clipboard";
            }

            {
              run = "plugin restore";
              on = "u";
              desc = "Restore last deleted files/folders";
            }

            {
              run = "plugin what-size";
              on = [
                "g"
                "s"
              ];
              desc = "What size?";
            }
            {
              run = "plugin mount";
              on = [
                "g"
                "M"
              ];
              desc = "Disks";
            }
            {
              run = "plugin sshfs -- menu";
              on = [
                "g"
                "m"
              ];
              desc = "SSHFS";
            }
            {
              run = "plugin recycle-bin";
              on = [
                "g"
                "b"
              ];
              desc = "Recycle Bin";
            }

            {
              run = "plugin compress";
              on = [
                "C"
                "a"
              ];
              desc = "Archive";
            }
            {
              run = "plugin compress -p";
              on = [
                "C"
                "p"
              ];
              desc = "Archive (password)";
            }
            {
              run = "plugin compress -ph";
              on = [
                "C"
                "h"
              ];
              desc = "Archive (password+header)";
            }
            {
              run = "plugin compress -l";
              on = [
                "C"
                "l"
              ];
              desc = "Archive (compression level)";
            }
            {
              run = "plugin compress -phl";
              on = [
                "C"
                "u"
              ];
              desc = "Archive (password+header+level)";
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
