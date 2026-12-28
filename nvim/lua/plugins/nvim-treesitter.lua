return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  dependencies = { "neovim-treesitter/treesitter-parser-registry" },

  config = function()
    require("nvim-treesitter").setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
    })

    require("nvim-treesitter").install({ "c", "cpp", "lua", "vim", "vimdoc", "rust", "javascript", "html", "css", "python", "dart", "bash", "elisp", "json" })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "c", "lua", "vim", "vimdoc", "rust", "go", "cpp", "javascript", "html", "python", "dart", "css", "sh", "json", "emacs-lisp", },
      callback = function(args)
        vim.treesitter.start(args.buf)
      end,
    })
  end,
}
