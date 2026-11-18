{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nixvim.nixosModules.nixvim
  ];

  environment.systemPackages = [
    pkgs.nerd-fonts.jetbrains-mono
  ];

  # extraPlugins = [
  #   (pkgs.vimUtils.buildVimPlugin {
  #     name = "neowiki.nvim";
  #     src = pkgs.fetchFromGitHub {
  #       owner = "echaya";
  #       repo = "neowiki.nvim";
  #       rev = "86f705604f9f2e6c1a0f238ebe8df9fb843e71c7";
  #       hash = "sha256-PXJhaX9pqIgDWZZbzK8z9SstW0kQ9SuB5IMPq7EjYic=";
  #     };
  #   })
  # ];
  # extraConfigLua = ''require('neowiki.nvim').setup()'';

  programs.nixvim = {
    enable = true;
    enableMan = true;
    viAlias = true;
    vimAlias = true;
    defaultEditor = true;
    waylandSupport = true;
    editorconfig.enable = false;
    performance = {
      byteCompileLua = {
        enable = true;
        nvimRuntime = true;
        plugins = true;
      };
    };

    colorschemes = {
      bamboo = {
        enable = false;
        settings = {
          style = "multiplex"; # vulgaris, light, multiplex
          transparent = true;
        };
      };
      catppuccin = {
        enable = true;
        settings = {
          flavour = "frappe"; # latte, macchiato, mocha
        };
      };
    };

    opts = {
      guifont = "JetBrains Mono:h12";
      cursorline = true;
      showmode = false;
      number = true;
      confirm = true;
      clipboard = "unnamedplus";
      breakindent = true;
      autoindent = true;
      smartindent = true;
      smarttab = true;
      softtabstop = 2;
      tabstop = 2;
      shiftwidth = 2;
      wrap = true;
      linebreak = true;
      hidden = true;
      gdefault = true;
      lazyredraw = true;
      swapfile = false;
      backup = false;
      writebackup = false;
      undofile = true;
      relativenumber = true;
      hlsearch = true;
      incsearch = true;
      ignorecase = true;
      smartcase = true;
      list = true;
      signcolumn = "yes";
      updatetime = 150;
      timeoutlen = 250;
      scrolloff = 8;
      mouse = "a";
      splitbelow = true;
      splitright = true;
      autoread = true;
      # errorformat.append = "%f(%l:%c)\ Error:\ %m,%-Z%p^"; # odin error messages
    };
    diagnostic = {
      settings = {
        virtual_lines = {
          current_line = true;
        };
        virtual_text = false;
      };
    };
    extraConfigVim = "set errorformat+=%f(%l:%c)\\ Error:\\ %m,%-Z%p^";
    # KEYMAPS
    globals = {
      localleader = " ";
      mapleader = " ";
      netrw_list_style = 3;
    };

    keymaps = [
      ## ZFS
      {
        mode = "n";
        key = "<leader>z";
        action = "";
        options = {
          desc = "[Z]fs";
        };
      }
      {
        mode = "n";
        key = "<leader>zs";
        action.__raw = ''
          function()
                  local cli_return = vim.system({ 'zpool', 'status', '-j' }, { text = true }):wait()
                  local ok, zpool_status = pcall(vim.json.decode, cli_return.stdout)
                  if not ok then
                    error("Failed to parse zpool status: " .. tostring(zpool_status))
                  end
                  local pool_names = {}
                  for k in pairs(zpool_status.pools) do
                    table.insert(pool_names, k)
                  end
                  local pool1_last_scrub = zpool_status.pools[pool_names[1]].scan_stats.end_time
                  local pool1_last_errors = "Errors: ".. zpool_status.pools[pool_names[1]].scan_stats.errors
                  local pool2_last_scrub = zpool_status.pools[pool_names[2]].scan_stats.end_time
                  local pool2_last_errors = "Errors: ".. zpool_status.pools[pool_names[2]].scan_stats.errors

                  local line1 = "" .. pool1_last_scrub .. " " .. pool1_last_errors
                  local line2 = "" .. pool2_last_scrub .. " " .. pool2_last_errors

                  local id = MiniNotify.add("\n" .. pool_names[1] .. ": " .. line1 .. "\n" ..pool_names[2] .. ": " .. line2)
                  vim.defer_fn(function() MiniNotify.remove(id) end, 5000)
                end
        '';
        options = {
          desc = "[Z]fs last [S]crub";
        };
      }
      ## Filemanager
      {
        mode = "n";
        key = "<leader>f";
        action = ":Yazi<CR>";
        options = {
          desc = "Open [F]ilemanager (Yazi)";
        };
      }
      ## LazyGit
      {
        mode = "n";
        key = "<leader>g";
        action = "";
        options = {
          desc = "[G]it";
        };
      }
      {
        mode = "n";
        key = "<leader>gs";
        action = ":LazyGit<CR>";
        options = {
          desc = "LazyGit [S]tatus";
        };
      }
      {
        mode = "n";
        key = "<leader>gl";
        action = ":LazyGitLog<CR>";
        options = {
          desc = "LazyGit [L]og";
        };
      }
      ## LSP
      {
        mode = "n";
        key = "grh";
        action = ":lua vim.lsp.buf.hover()<CR>";
        options = {
          desc = "LSP [H]over";
        };
      }
    ];

    plugins = {
      orgmode = {
        # https://nvim-orgmode.github.io/tutorial#basic-customization
        enable = true;
        settings = {
          org_agenda_files = "~/notes/*";
          org_default_notes_file = "~/notes/todo.org";
        };
      };
      headlines = {
        enable = true;
        settings = {
          # org = {
          #   headline_highlights = true;
          # };
        };
      };
      mini = {
        enable = true;
        mockDevIcons = true;
        modules = {
          icons = {
            style = "glyph";
          };
        };
      };
      mini-statusline = {
        enable = true;
        settings = {
          use_icons = true;
        };
      };
      mini-pairs = {
        enable = true;
      };
      mini-notify = {
        enable = true;
        settings = {
          # content = { };
          lsp_progress = {
            enable = true;
            level = "INFO";
            duration_last = 1000;
          };
          winblend = 100;
          max_width_share = 0.4;
        };
      };
      treesitter = {
        enable = true;
        autoLoad = true;
        settings = {
          highlight.enable = true;
          # indent.enable = true;
          folding.enable = true;
        };
      };
      lazygit = {
        enable = true;
      };
      trouble = {
        enable = true;
      };
      luasnip = {
        enable = false;
      };
      gitsigns = {
        enable = true;
      };
      which-key = {
        enable = true;
      };

      yazi.enable = true;

      ledger = {
        enable = true;
        settings = {
          # All settings are automatically prefixed with "ledger_"
          bin = "hledger";
          is_hledger = true;
          decimal_sep = ".";
          # date_format = "%Y/%m/%d";
        };
      };

      vimwiki = {
        enable = false;
        settings = {
          number = true;
          nocompatible = true;
          # "filetype plugin" = "on"; # global_ext = 0; # disabled because we are only using markdown
          autowriteall = 0;
          hl_cb_checked = 1;
          hl_headers = 1;
          auto_header = 1;
          key_mappings = {
            all_maps = 1;
            global = 1;
            headers = 1; # table_mappings = 0; # only activate if there are issues
          };
          list = [
            {
              path = "~/notes/";
              syntax = "markdown";
              ext = "md";
            }
          ];
          listsym_rejected = "✗";
          listsyms = "○◐●✓"; # use_calendar = 1;
        };
      };

      telescope = {
        enable = true;
        autoLoad = true;
        extensions = {
          fzf-native.enable = true;
          undo.enable = true;
          media-files.enable = true;
        };
        settings = {
          defaults = {
            selection_caret = "  ";
            entry_prefix = "  ";
            layout_strategy = "flex";
            layout_config = {
              horizontal = {
                prompt_position = "top";
              };
            };
            sorting_strategy = "ascending";
          };
          pickers = {
            colorscheme = {
              enable_preview = true;
            };
          };
        };
        keymaps = {
          "<leader>sh" = {
            action = "help_tags";
            options = {
              desc = "[S]earch [H]elp";
            };
          };
          "<leader>u" = {
            action = "undo";
            options = {
              desc = "[U]ndo history";
            };
          };
          "<leader><leader>" = {
            action = "buffers";
            options = {
              desc = "[ ] Find existing buffers";
            };
          };
          "<leader>q" = {
            action = "quickfix";
            options = {
              desc = "[Q]uickfix";
            };
          };
          "<leader>sf" = {
            action = "find_files";
            options = {
              desc = "[S]earch [F]iles";
            };
          };
          "<leader>ss" = {
            action = "builtin";
            options = {
              desc = "[S]earch [S]elect Telescope";
            };
          };
          "<leader>sw" = {
            action = "grep_string";
            options = {
              desc = "[S]earch current [W]ord";
            };
          };
          "<leader>sg" = {
            action = "live_grep";
            options = {
              desc = "[S]earch by [G]rep";
            };
          };
          "<leader>sd" = {
            action = "diagnostics";
            options = {
              desc = "[S]earch [D]iagnostics";
            };
          };
          "<leader>sm" = {
            action = "media_files";
            options = {
              desc = "[S]earch [M]edia";
            };
          };

          "<leader>s." = {
            action = "oldfiles";
            options = {
              desc = "[S]earch recent files";
            };
          };
          "<leader>sr" = {
            action = "resume";
            options = {
              desc = "[S]earch [R]esume";
            };
          };
        };
      };
      todo-comments = {
        enable = true;
      };

      lint = {
        enable = true;
        lintersByFt = {
          kotlin = [ "ktlint" ];
          ledger = [ "hledger" ];
          bash = [ "shellcheck" ];
          sh = [ "shellcheck" ];
          elixir = [ "credo" ];
          go = [ "golangcilint" ];
          languagetool = [ "languagetool" ];
        };
      };
      lsp = {
        enable = true;
        autoLoad = true;
        inlayHints = true;
        servers = {
          nixd.enable = true;
          lua_ls.enable = true;
          gopls.enable = true;
          jdtls.enable = true;
          marksman.enable = true;
          harper_ls.enable = true; # spellcheck
          nimls.enable = false;
          kotlin_language_server.enable = false;
          elixirls.enable = false;
          gleam.enable = false;
          crystalline.enable = false;
          clojure_lsp.enable = false;
          ols.enable = false;
          omnisharp = {
            enable = false;
            cmd = [
              "OmniSharp"
              "-lsp"
            ];
          };
        };
      };
      blink-cmp = {
        enable = true;
        autoLoad = true;
        setupLspCapabilities = true;
        settings.sources.default = [
          "lsp"
          "path"
          "buffer"
        ];
      };
      conform-nvim = {
        enable = true;
        settings = {
          notify_no_formatters = true;
          notify_on_error = true;
          log_level = "warn";
          formatters_by_ft = {
            nix = [ "nixfmt" ];
            bash = [ "shfmt" ];
            sh = [ "shfmt" ];
            nim = [ "nph" ];
            java = [ "google-java-format" ];
            kotlin = [ "ktfmt" ];
            ledger = [ "hledger-fmt" ];
            gleam = [ "gleam format" ];
            elixir = [ "mix format" ];
            erlang = [ "efmt" ];
            odin = [ "odinfmt" ];
            fsharp = [ "fantomas" ];
            lua = {
              __unkeyed-1 = "stylua";
              __unkeyed-2 = "lua-format";
              stop_after_first = true;
            };
            cs = [ "csharpier" ];
            clojure = [ "cljfmt" ];
            go = {
              __unkeyed-1 = "goimports";
              __unkeyed-2 = "gofmt";
              stop_after_first = true;
            };
            python = {
              __unkeyed-1 = "isort";
              __unkeyed-2 = "black";
              stop_after_first = false;
            };
            rust = [ "rustfmt" ];
            html = [ "tidy -m" ];
            javascript = {
              __unkeyed-1 = "prettierd";
              __unkeyed-2 = "prettier";
              stop_after_first = true;
            };
            xml = [ "xmllint" ];
          };
          format_on_save = {
            timeout_ms = 10000;
            lsp_format = "fallback";
          };
        };
      };
    };
  };
}
