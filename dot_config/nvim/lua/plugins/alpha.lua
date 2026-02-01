-- authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026
return {
  "goolord/alpha-nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-lua/plenary.nvim",
  },
  config = function()
    local theta = require "alpha.themes.theta"
    local dashboard = require "alpha.themes.dashboard"
    theta.file_icons.provider = "devicons"
    table.remove(theta.buttons.val, 6) -- Remove Broken Config Button
    table.remove(theta.buttons.val, 3) -- Remove New-File Button
    -- Add Shortcut to Chezmoi Configuration File
    table.insert( 
      theta.buttons.val,
      dashboard.button("c", "  Configuration", "<cmd>cd ~/.local/share/chezmoi/<bar> edit ./README.md<cr>")
    )
    
    theta.header.val = {
      "                                                    ",
      " ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
      " ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
      " ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
      " ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
      " ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
      " ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
      "            (authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026)           ",
    }
    require("alpha").setup(theta.config)
  end,
}
