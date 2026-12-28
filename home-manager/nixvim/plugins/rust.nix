{ ... }:
{
  programs.nixvim = {
    plugins = {
      # First-class Rust integration
      rustaceanvim = {
        enable = true;
        settings = {
          tools = {
            enable_clippy = true;
            hover_actions = {
              auto_focus = true;
            };
          };
          server = {
            capabilities = {
              general = {
                positionEncodings = [ "utf-16" ];
              };
            };
            default_settings = {
              "rust-analyzer" = {
                cargo = {
                  allFeatures = true;
                  loadOutDirsFromCheck = true;
                  runBuildScripts = true;
                };
                checkOnSave = true;
                check = {
                  command = "clippy";
                  features = "all";
                };
                procMacro = {
                  enable = true;
                };
                inlayHints = {
                  bindingModeHints.enable = false;
                  chainingHints.enable = false;
                  closingBraceHints.enable = true; # Оставляем только удобные подсказки после закрывающих скобок
                  closureReturnTypeHints.enable = "never";
                  lifetimeElisionHints = {
                    enable = "never"; # Отключаем шумные лайфтаймы ('self, 'facts и т.д.)
                  };
                  parameterHints.enable = false; # Отключаем подсказки параметров (buf: и т.д.)
                  typeHints = {
                    enable = false; # Отключаем подсказки типов у переменных (: String, : i64)
                  };
                };
                diagnostics = {
                  enable = true;
                };
              };
            };
          };
        };
      };

      # Cargo.toml crate version and dependency helper (uses in-process LSP)
      crates = {
        enable = true;
        settings = {
          lsp = {
            enabled = true;
            actions = true;
            completion = true;
            hover = true;
          };
        };
      };
    };

    keymaps = [
      # Оставляем только нужные Rust-хоткеи
      {
        mode = "n";
        key = "<leader>rr";
        action = "<cmd>RustLsp runnables<CR>";
        options = {
          silent = true;
          desc = "Rust: Runnables / Tests";
        };
      }
      {
        mode = "n";
        key = "<leader>rm";
        action = "<cmd>RustLsp expandMacro<CR>";
        options = {
          silent = true;
          desc = "Rust: Expand Macro";
        };
      }
    ];
  };
}
