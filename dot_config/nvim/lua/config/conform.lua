-- authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026
return {
  formatters_by_ft = {
    lua = { "stylua" },
    tex = { "tex-fmt" },
    md = { "mdformat" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
}