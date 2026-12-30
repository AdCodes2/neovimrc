require("rose-pine").setup({
  styles = { italic = false, bold = false },
  palette = {
    main = { pine = "#6e9390", iris = "#ccbbd1" },
  },
  highlight_groups = {
    ["@constant.rust"] = { fg = "foam" },
    ["@function.macro"] = { fg = "iris" },
    String = { fg = "#ebb2a0" },
  },
})

function ColorMyPencils(color)
  color = color or "rose-pine"
  -- color = color or "rose-pine-moon"
  vim.cmd.colorscheme(color)

  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

-- Apply on startup
ColorMyPencils()
