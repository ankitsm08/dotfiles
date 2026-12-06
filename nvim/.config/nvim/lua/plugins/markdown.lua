return {
  {
    "selimacerbas/mdkite.nvim",
    cmd = "MarkdownPreview",
    dependencies = { "selimacerbas/kitehost.nvim" },
    config = function()
      require("mdkite").setup({
        instance_mode = "takeover", -- "takeover" (one tab) or "multi" (tab per instance)
        port = 0, -- 0 = auto (8421 for takeover, OS-assigned for multi)
        open_browser = true,
        default_theme = "dark", -- "dark" or "light"; initial preview theme
        debounce_ms = 300,
      })
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      { "nvim-tree/nvim-web-devicons", opts = {} },
    },
    opts = {
      heading = {
        sign = false,
        icons = {},
      },
      code = {
        sign = false,
        width = "block",
        right_pad = 1,
      },
      checkbox = {
        enabled = false,
      },
      latex = {
        enabled = true,
      },
      html = {
        enabled = false,
      },
    },
  },
}
