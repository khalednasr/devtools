{ inputs, self, ... }:
let
  name = "nvim";

  customPackage =
    pkgs:
    inputs.nixvim.legacyPackages."${pkgs.stdenv.hostPlatform.system}".makeNixvim {
      nixpkgs.source = inputs.nixpkgs;

      extraPackages = with pkgs; [
        ripgrep
        fzf
        fd
        gcc
      ];

      # Vim options
      opts = {
        termguicolors = true;
        number = true;
        relativenumber = true;
        wrap = false;
        tabstop = 2;
        softtabstop = 2;
        shiftwidth = 2;
        expandtab = true;
        autoindent = true;
        ignorecase = true;
        smartcase = true;
        hlsearch = true;
        incsearch = true;
        scrolloff = 8;
        sidescrolloff = 8;
        swapfile = false;
        laststatus = 0;
        autocomplete = false;
        foldenable = true;
        foldmethod = "expr";
        foldexpr = "v:lua.vim.treesitter.foldexpr()";
        foldtext = "";
        foldlevel = 99;
        foldlevelstart = 99;
        foldcolumn = "1";
        fillchars = {
          fold = " ";
          foldopen = "▾";
          foldclose = "▸";
          foldinner = " ";
          foldsep = " ";
        };
      };

      # Colorscheme
      colorschemes.gruvbox-material = {
        enable = true;
        settings = {
          enable_italic = true;
          forground = "original";
          transparent_background = 2;
        };
      };

      # Simple plugins with minimal configuration
      plugins.web-devicons.enable = true;
      # plugins.lualine.enable = true;
      plugins.bufferline.enable = true;
      plugins.sleuth.enable = true;
      plugins.tmux-navigator.enable = true;
      plugins.which-key.enable = true;
      # plugins.noice.enable = true;

      # LSP configuration
      plugins.lsp = {
        enable = true;
        servers = {
          # Nix
          nil_ls.enable = true;

          # C/C++
          clangd.enable = true;

          # Python
          ruff.enable = true;
          ty.enable = true;

          # Rust
          rust_analyzer = {
            enable = true;
            installRustc = true;
            installCargo = true;
            installRustfmt = true;
          };

          # Scala
          metals.enable = true;

          # System verilog
          svlangserver = {
            enable = true;
            package = pkgs.callPackage (
              {
                lib,
                buildNpmPackage,
                fetchFromGitHub,
              }:

              buildNpmPackage {
                pname = "svlangserver";
                version = "0.4.1";

                src = fetchFromGitHub {
                  owner = "imc-trading";
                  repo = "svlangserver";
                  rev = "0e5d6b3bf96412f492efbc0d34957a662a1adb9e";
                  hash = "sha256-E39DIB4XTto3Fv6frgkIlSBIhROfatB9VOURpxBnUfc=";
                };

                npmDepsHash = "sha256-7j9TE1QkqymOWKjE1tSA8n9AJ2nSyjQoDq/8jptIPwY=";
              }
            ) { };
          };

          # Typescript
          ts_ls = {
            enable = true;
          };
        };
      };

      plugins.treesitter = {
        enable = true;
        indent.enable = true;
        folding.enable = true;
        highlight.enable = true;

        settings = {
          ensure_installed = [
            "nix"
            "lua"
            "vim"
            "vimdoc"
            "bash"
            "c"
            "cpp"
            "python"
            "rust"
            "javascript"
            "typescript"
            "tsx"
            "html"
            "css"
            "json"
            "yaml"
            "toml"
            "markdown"
            "markdown_inline"
            "verilog"
            "vhdl"
            "scala"
          ];
        };
      };

      # Debugger
      plugins.dap.enable = true;
      plugins.dap-ui.enable = true;
      plugins.dap-virtual-text.enable = true;
      plugins.dap-python = {
        enable = true;
        adapterPythonPath = "python";
        # adapterPythonPath = "${
        #   pkgs.python3.withPackages (ps: [
        #     ps.debugpy
        #   ])
        # }/bin/python";
      };

      # Yazi
      plugins.yazi.enable = true;
      dependencies.yazi.package = self.packages."${pkgs.stdenv.hostPlatform.system}".yazi;
      plugins.yazi.settings.open_for_directories = false;
      globals.loaded_netrwPlugin = 1;

      # Snacks
      plugins.snacks = {
        enable = true;
        settings = {
          picker.enable = true;
          bufdelete.enable = true;
          words.enable = true;
        };
      };

      # Mini.nvim
      plugins.mini = {
        enable = true;
        modules = {
          basics = { };
          ai = { };
          surround = { };
          indentscope = { };
          move = {
            options.reindent_linewise = true;
            mappings = {
              left = "<C-h>";
              right = "<C-l>";
              down = "<C-j>";
              up = "<C-k>";
              line_left = "<C-h>";
              line_right = "<C-l>";
              line_down = "<C-j>";
              line_up = "<C-k>";
            };
          };
        };
      };

      # Autocomplete
      plugins.blink-cmp = {
        enable = true;
        settings = {
          signature.enabled = true;
          completion.documentation.auto_show = true;
          completion.list.selection.preselect = false;
          completion.list.selection.auto_insert = false;
          keymap = {
            preset = "default";
            "<CR>" = [
              "accept"
              "fallback"
            ];
            "<Tab>" = [
              "select_next"
              "fallback"
            ];
            "<S-Tab>" = [
              "select_prev"
              "fallback"
            ];
            "<C-n>" = [
              "snippet_forward"
              "fallback"
            ];
            "<C-p>" = [
              "snippet_backward"
              "fallback"
            ];
          };
        };
      };

      # Flash
      plugins.flash = {
        enable = true;
        settings.modes.char.enabled = false;
      };

      # Dashboard
      plugins.dashboard = {
        enable = true;
        settings = {
          theme = "hyper";
          config = {
            mru.enable = false;
            project.enable = false;
            header = [
              "███╗   ██╗██╗██╗  ██╗██╗   ██╗██╗███╗   ███╗"
              "████╗  ██║██║╚██╗██╔╝██║   ██║██║████╗ ████║"
              "██╔██╗ ██║██║ ╚███╔╝ ██║   ██║██║██╔████╔██║"
              "██║╚██╗██║██║ ██╔██╗ ╚██╗ ██╔╝██║██║╚██╔╝██║"
              "██║ ╚████║██║██╔╝ ██╗ ╚████╔╝ ██║██║ ╚═╝ ██║"
              "╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝"
            ];
            footer = [
              "Made with ❤️"
            ];
            shortcut = [
              {
                desc = "File Picker";
                key = "f";
                action.__raw = "function() Snacks.picker.files() end";
              }
              {
                desc = "File Explorer";
                key = "e";
                action = "Yazi";
              }
            ];
          };
        };
      };

      # Vim-Slime
      plugins.vim-slime = {
        enable = true;
        settings = {
          target = "tmux";
          no_mappings = 1;
          cell_delimiter = "^\\s*##";
          bracketed_paste = 1;
        };
      };

      extraPlugins = [
        (pkgs.vimUtils.buildVimPlugin {
          name = "vim-slime-cells";
          src = pkgs.fetchFromGitHub {
            owner = "Klafyvel";
            repo = "vim-slime-cells";
            rev = "2252bc83fc0174c8e67bcf9a519edf2d328b8bc9";
            hash = "sha256-d3+uH+LuIbrBFNp5BCHca2m94RN2asGgzQojC2f6yoQ=";
          };
        })
      ];

      # Custom keymaps
      globals.mapleader = " ";
      keymaps = [
        # Multicursor
        {
          key = "^";
          action = "Q";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Mutlicursor add/remove";
        }
        {
          key = "(";
          action = "q=";
          mode = "n";
          options.desc = "Mutlicursor follow mode";
        }
        {
          key = ")";
          action.__raw = ''
            function()
              local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
              vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
            end
          '';
          mode = "n";
          options.desc = "Multicursor Clear";
        }
        {
          key = ",";
          action.__raw = ''
            function()
              vim.cmd("normal! \27")

              local term = vim.fn.input("Search term: ")
              if term == "" then
                  return
              end

              vim.fn.setreg("/", "\\V" .. vim.fn.escape(term, "\\"))
              vim.cmd("normal! gv")
              vim.cmd("normal! zqgn")
              vim.cmd("normal! q=")
            end
          '';
          mode = "v";
          options.desc = "Multicursor search and add";
        }

        # Navigation
        {
          key = "<";
          action = "^";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Start of line (non-whitespace)";
        }
        {
          key = ">";
          action = "$";
          mode = [
            "n"
            "v"
          ];
          options.desc = "End of line";
        }

        # Redo
        {
          key = "U";
          action = "<C-r>";
          mode = [
            "n"
          ];
          options.desc = "Redo";
        }

        # Debugger
        {
          key = "<leader>dc";
          action = "<cmd>lua require('dap').continue()<CR>";
          options.desc = "Debug: Start/Continue";
        }
        {
          key = "<leader>ds";
          action = "<cmd>lua require('dap').step_over()<CR>";
          options.desc = "Debug: Step Over";
        }
        {
          key = "<leader>di";
          action = "<cmd>lua require('dap').step_into()<CR>";
          options.desc = "Debug: Step Into";
        }
        {
          key = "<leader>do";
          action = "<cmd>lua require('dap').step_out()<CR>";
          options.desc = "Debug: Step Out";
        }
        {
          key = "<leader>db";
          action = "<cmd>lua require('dap').toggle_breakpoint()<CR>";
          options.desc = "Debug: Toggle Breakpoint";
        }
        {
          key = "<leader>du";
          action = "<cmd>lua require('dapui').toggle()<CR>";
          options.desc = "Debug: Toggle UI";
        }

        # Buffers
        {
          key = "H";
          action = "<cmd>bp<cr>";
          mode = "n";
          options.desc = "Previous buffer";
        }
        {
          key = "L";
          action = "<cmd>bn<cr>";
          mode = "n";
          options.desc = "Next buffer";
        }
        {
          key = "<leader>x";
          action = "<cmd>bd<cr>";
          mode = "n";
          options.desc = "Next buffer";
        }

        # Horizontal scrolling
        {
          key = "<C-S-h>";
          action = "20zh";
          mode = [ "n" ];
          options.desc = "Scroll left";
        }
        {
          key = "<C-S-l>";
          action = "20zl";
          mode = [ "n" ];
          options.desc = "Scroll right";
        }

        # Flash navigation
        {
          key = "+";
          action.__raw = "function() require(\"flash\").jump() end";
          mode = [
            "n"
            "x"
            "o"
          ];
          options.desc = "Flash jump";
        }

        # Add empty lines in normal mode
        {
          key = "<leader>o";
          action = "o<ESC>";
          mode = [ "n" ];
          options.desc = "Add empty line below";
        }
        {
          key = "<leader>O";
          action = "O<ESC>";
          mode = [ "n" ];
          options.desc = "Add empty line above";
        }

        # Clipboard interaction
        {
          key = "<leader>y";
          action = "\"+y";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Yank to clipboard";
        }
        {
          key = "<leader>d";
          action = "\"+d";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Delete into clipboard";
        }
        {
          key = "<leader>p";
          action = "\"+p";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Paste from clipboard (after)";
        }
        {
          key = "<leader>P";
          action = "\"+P";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Paste from clipboard (before)";
        }
        {
          key = "<leader>a";
          action = "ggVG";
          mode = "n";
          options.desc = "Select all";
        }

        # File explorer and picker
        {
          key = "<leader>e";
          action = "<cmd>Yazi<cr>";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Yazi at current buffer";
        }
        {
          key = "<leader>E";
          action = "<cmd>Yazi cwd<cr>";
          mode = [
            "n"
            "v"
          ];
          options.desc = "Yazi in CWD";
        }
        {
          key = "<leader>f";
          action.__raw = "function() Snacks.picker.files() end";
          mode = [ "n" ];
          options.desc = "Pick file";
        }

        # Search
        {
          key = "-";
          action = "<cmd>nohlsearch<cr>";
          mode = [ "n" ];
          options.desc = "Clear search highlights";
        }
        {
          key = "<leader>sf";
          action.__raw = "function() Snacks.picker.lines() end";
          mode = [ "n" ];
          options.desc = "Search in current file";
        }
        {
          key = "<leader>sw";
          action.__raw = "function() Snacks.picker.grep() end";
          mode = [ "n" ];
          options.desc = "Search files in CWD";
        }
        {
          key = "<leader>sd";
          action.__raw = "function() Snacks.picker.diagnostics_buffer() end";
          mode = [ "n" ];
          options.desc = "Search file diagnostics";
        }
        {
          key = "<leader>sc";
          action.__raw = "function() Snacks.picker.commands() end";
          mode = [ "n" ];
          options.desc = "Search commands";
        }
        {
          key = "<leader>sk";
          action.__raw = "function() Snacks.picker.keymaps() end";
          mode = [ "n" ];
          options.desc = "Search keymaps";
        }
        {
          key = "<leader>sh";
          action.__raw = "function() Snacks.picker.help() end";
          mode = [ "n" ];
          options.desc = "Search help pages";
        }
        {
          key = "<leader>sn";
          action.__raw = "function() Snacks.picker.notifications() end";
          mode = [ "n" ];
          options.desc = "Search notifications";
        }

        # LSP
        {
          key = "<leader>cf";
          action = "<cmd>lua vim.lsp.buf.format({async = true})<cr>";
          options.desc = "Format code";
        }
        {
          key = "<leader>ck";
          action = "<cmd>lua vim.lsp.buf.hover()<cr>";
          options.desc = "Hover Info";
        }
        {
          key = "<leader>cd";
          action = "<cmd>lua vim.lsp.buf.definition()<cr>";
          options.desc = "Go to definition";
        }
        {
          key = "<leader>cD";
          action = "<cmd>lua vim.lsp.buf.declaration()<cr>";
          options.desc = "Go to declaration";
        }
        {
          key = "<leader>cs";
          action = "<cmd>lua vim.lsp.buf.signature_help()<cr>";
          options.desc = "Signature help";
        }
        {
          key = "<leader>cr";
          action = "<cmd>lua vim.lsp.buf.rename()<cr>";
          options.desc = "Rename";
        }
        {
          key = "<leader>ca";
          action = "<cmd>lua vim.lsp.buf.code_action()<cr>";
          options.desc = "Code actions";
        }
        {
          key = "<leader>ct";
          action = "<cmd>lua vim.diagnostic.open_float()<CR>";
          options.desc = "Show line diagnostics";
        }

        # REPL
        {
          key = "<leader>rc";
          action = "<cmd>SlimeConfig<cr>";
          options.desc = "REPL Config";
        }
        {
          key = "<leader>rr";
          action = "<Plug>SlimeCellsSendAndGoToNext";
          options.desc = "REPL send cell and go to next";
        }
        {
          key = "<leader>rR";
          action = "<Plug>SlimeSendCell";
          options.desc = "RELP send cell";
        }
        {
          key = "<leader>rl";
          action = "<Plug>SlimeLineSend";
          options.desc = "REPL send line";
        }
        {
          key = "<leader>rm";
          action = "<Plug>SlimeMotionSend";
          options.desc = "REPL send motion";
        }
        {
          key = "<leader>rr";
          action = ":<C-u>'<;'>SlimeSend<CR>";
          mode = "v";
          options.desc = "REPL send selection";
        }
        {
          key = "<leader>rj";
          action = "<Plug>SlimeCellsNext";
          options.desc = "REPL go to next cell";
        }
        {
          key = "<leader>rk";
          action = "<Plug>SlimeCellsPrev";
          options.desc = "REPL go to previous cell";
        }

        # Disable q: command history shortcut
        {
          key = "q:";
          action = "<nop>";
          options.desc = "Nothing";
        }
      ];
    };
in
{
  flake-file.inputs.nixvim.url = "github:nix-community/nixvim";

  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = customPackage pkgs;
    };
}
