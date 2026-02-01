-- authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026
return {
  "neovim/nvim-lspconfig",
  {
    "luckasRanarivelo/tailwind-tools.nvim",
    name = "tailwind-tools", -- This must match the folder name in ~/.local/share/nvim/lazy/
    dir = vim.fn.stdpath "data" .. "/lazy/tailwind-tools", -- Point directly to the folder you found
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },

  -- dependencies = { "luckasRanarivelo/tailwind-tools.nvim" }, -- Ensure tailwind loads after lspconfig
  config = function()
    -- Native Neovim 0.11+ configuration
    -- This replaces the old lspconfig.server.setup({})

    -- TypeScript
    vim.lsp.config("ts_ls", {
      cmd = { "/home/anshul/.npm-global/bin/typescript-language-server", "--stdio" },
      root_dir = vim.fs.root(0, { "package.json", "tsconfig.json", ".git" }),
    })

    -- C/C++
    vim.lsp.config("clangd", {
      cmd = { "/usr/sbin/clangd" },
      filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
      root_dir = vim.fs.root(0, { ".git", "compile_commands.json", "compile_flags.txt" }),
    })

    -- Markdown
    vim.lsp.config("marksman", {
      cmd = { "/usr/sbin/marksman", "server" },
    })

    -- Enable them globally
    vim.lsp.enable "ts_ls"
    vim.lsp.enable "clangd"
    vim.lsp.enable "marksman"
  end,
}

--[[
return {
  "neovim/nvim-lspconfig",

  -- The config function runs once after the plugin is loaded by Lazy.
  config = function()
    -- We define the configuration using the native API: vim.lsp.config
    -- Get util functions for custom root_dir logic
    local lspconfig_util = require "lspconfig.util"

    local function get_fname(bufnr)
      local fname = vim.api.nvim_buf_get_name(bufnr)
      if fname == "" or vim.bo[bufnr].buftype ~= "" then
        return nil
      end
      return fname
    end

    vim.lsp.config("ts_ls", {
      -- Explicitly configure ts_ls with the absolute path.
      cmd = { "/home/anshul/.npm-global/bin/typescript-language-server", "--stdio" },
      -- Optional: Add other settings directly here
      init_options = {
        hostInfo = "neovim",
      },
      settings = {
        -- ... your ts_ls settings ...
      },
    })

    vim.lsp.config("clangd", {
      cmd = { "/usr/sbin/clangd" },
      filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
      root_dir = function(bufnr)
        local fname = get_fname(bufnr)
        local buftype = vim.bo[bufnr].buftype
        if fname == "" or buftype ~= "" then
          return nil
        end

        local markers = { ".git", "compile_commands.json", "compile_flags.txt" }
        local root = vim.fs.find(markers, { upward = true, stop = vim.env.HOME })[1]
        return root or vim.fs.dirname(fname)
      end,
    })

    vim.lsp.config("marksman", {
      cmd = { "/usr/sbin/marksman", "server" },
      workspace_required = false,
    })
  end,
}]]