set noshowmode

" disable netrw at the very start of your init.vim / .vimrc
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

call plug#begin()

Plug 'itchyny/lightline.vim'
Plug 'dense-analysis/ale'
Plug 'nvim-tree/nvim-tree.lua'

Plug 'elzr/vim-json'
Plug 'stevearc/conform.nvim'

call plug#end()

" use spaces for indentation. tab = 2 spaces
set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2

lua require("nvim-tree").setup()

lua << EOF
require("conform").setup({
  formatters_by_ft = {
   lua = { "stylua" },
    -- Conform will run multiple formatters sequentially
    python = { "isort", "black" },
    -- You can customize some of the format options for the filetype (:help conform.format)
    rust = { "rustfmt", lsp_format = "fallback" },
    -- Conform will run the first available formatter
    javascript = { "prettierd", "prettier", stop_after_first = true },
  },
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function(args)
    require("conform").format({ bufnr = args.buf })
  end,
})
EOF
