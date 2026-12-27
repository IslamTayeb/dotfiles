return {
  {
    "rebelot/kanagawa.nvim",
    opts = {
      -- Kanagawa Dragon with one flat background: Ghostty's #181616 for the
      -- editor, gutter and floats, so no boxes show behind signs, tree lines or badges.
      colors = {
        theme = {
          dragon = {
            ui = {
              bg_gutter = "none",
              float = { bg = "#181616", bg_border = "#181616" },
            },
          },
        },
      },
    },
  },

  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "kanagawa-dragon" },
  },
}
