-- authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026
return {
  "luckasRanarison/tailwind-tools.nvim",
  name = "tailwind-tools",
  build = ":UpdateRemotePlugins",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-telescope/telescope.nvim",
    "neovim/nvim-lspconfig",
  },
  opts = {
    server = {
      override = true, -- Force our settings below

      -- 1. FIX CMD: Ensure it finds the binary you manually installed
      -- Assuming "tailwindcss-language-server" is in your global PATH (npm global bin)
      cmd = { "tailwindcss-language-server", "--stdio" },

      -- 2. FIX ROOT: Force it to attach to package.json (critical for v4)
      root_dir = function(fname)
        local util = require "lspconfig.util"
        return util.root_pattern("tailwind.config.js", "tailwind.config.ts", "package.json", ".git")(fname)
      end,

      settings = {
        tailwindCSS = {
          -- 3. FIX FILETYPES: Tell it .tsx is javascript
          includeLanguages = {
            typescript = "javascript",
            typescriptreact = "javascript",
            ["typescript.tsx"] = "javascript",
          },
          experimental = {
            classRegex = {
              { "cva\\(([^)]*)\")", "[\"'\"]([^"'`]*).*?[\"'\"]" },
              { "cx\\(([^)]*)\")", "(?:'|"|`)([^']*)(?:'|"|`)" },
            },
          },
        },
      },
    },
    document_color = {
      enabled = true,
      kind = "inline",
      inline_symbol = "󰝤 ",
    },
  },
}