{
  programs.nixvim.plugins = {
    treesitter = {
      enable = true;
      nixvimInjections = true;
      settings = {
        highlight.enable = true;
        folding.enable = true;
        indent.enable = true;
      };
    };

    lsp = {
      enable = true;
      inlayHints = true;

      keymaps = {
        silent = true;
        diagnostic = {
          "[d" = "goto_prev";
          "]d" = "goto_next";
          "<leader>e" = "open_float";
        };
        lspBuf = {
          "gd" = "definition";
          "gD" = "declaration";
          "gr" = "references";
          "gi" = "implementation";
          "K" = "hover";
          "<leader>cr" = "rename";
          "<leader>ca" = "code_action";
          "<leader>cf" = "format";
        };
      };

      servers = {
        # Python: Pyright for type checking and analysis, Ruff for linting and code actions
        pyright.enable = true;
        ruff.enable = true;

        # Nix: nixd for language features and formatting
        nixd = {
          enable = true;
          settings = {
            formatting.command = [ "nixfmt" ];
            nixpkgs.expr = "import <nixpkgs> { }";
          };
        };

        # YAML: yamlls with schema support
        yamlls = {
          enable = true;
          settings = {
            yaml = {
              schemas = {
                "https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json" = "docker-compose*.{yml,yaml}";
                "https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/github-workflow.json" = ".github/workflows/*";
                "https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/github-action.json" = ".github/action.{yml,yaml}";
                "https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/kustomization.json" = "kustomization.{yml,yaml}";
                "https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/gitlab-ci.json" = ".gitlab-ci.yml";
              };
              validate = true;
              completion = true;
              hover = true;
            };
          };
        };
      };
    };

    lsp-lines.enable = true;
  };

  programs.nixvim.autoCmd = [
    {
      event = [ "LspAttach" ];
      callback.__raw = ''
        function(args)
          local buf = args.buf
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buf, silent = true, desc = desc })
          end

          map("n", "<leader>cf", function() vim.lsp.buf.format({ bufnr = buf, async = false }) end, "LSP: Format buffer")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "LSP: Code action")
          map("n", "<leader>cr", vim.lsp.buf.rename, "LSP: Rename symbol")
          map("n", "K", vim.lsp.buf.hover, "LSP: Hover")
          map("n", "gd", vim.lsp.buf.definition, "LSP: Definition")
          map("n", "gD", vim.lsp.buf.declaration, "LSP: Declaration")
          map("n", "gr", vim.lsp.buf.references, "LSP: References")
          map("n", "gi", vim.lsp.buf.implementation, "LSP: Implementation")

          -- Автоформатирование при сохранении (:w)
          if client and client.server_capabilities.documentFormattingProvider then
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = buf,
              callback = function()
                vim.lsp.buf.format({ bufnr = buf, id = client.id, timeout_ms = 1000 })
              end,
            })
          end
        end
      '';
    }
  ];
}
