require("csvview").setup({})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "csv", "tsv" },
  callback = function()
    vim.cmd.CsvViewEnable()
  end,
})
