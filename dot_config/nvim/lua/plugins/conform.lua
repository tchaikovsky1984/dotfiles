-- authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026
return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  opts = require "config.conform",
}