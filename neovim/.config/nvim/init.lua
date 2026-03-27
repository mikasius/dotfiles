-- Neovim configuration using Lua and lazy.nvim
-- Install lazy.nvim: 
-- git clone --depth 1 https://github.com/folke/lazy.nvim.git \
--   ~/.local/share/nvim/lazy/lazy.nvim

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugin configuration
require("lazy").setup({
  -- System & Language Support
  { "dag/vim-fish", ft = "fish" },
  
  -- LSP & Autocompletion
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require('lspconfig')
      
      -- Common LSP settings
      local on_attach = function(client, bufnr)
        local nmap = function(keys, func, desc)
          if desc then
            desc = 'LSP: ' .. desc
          end
          vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
        end
        
        nmap('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
        nmap('gr', vim.lsp.buf.references, '[G]oto [R]eferences')
        nmap('K', vim.lsp.buf.hover, 'Hover Documentation')
        nmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Help')
        nmap('<leader>D', vim.lsp.buf.type_definition, 'Type [D]efinition')
        nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
        nmap('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')
        
        -- Diagnostic mappings
        nmap('[d', vim.diagnostic.goto_next, 'Next [D]iagnostic')
        nmap(']d', vim.diagnostic.goto_prev, 'Previous [D]iagnostic')
        nmap('<leader>e', vim.diagnostic.open_float, 'Show [E]rror')
      end
      
      -- Enable diagnostics with virtual text
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
      
      -- TypeScript/JavaScript LSP (tsserver)
      lspconfig.tsserver.setup({
        on_attach = on_attach,
        filetypes = { "typescript", "typescriptreact", "typescript.tsx", "javascript", "javascriptreact" },
        init_options = {
          preferences = {
            disableSuggestions = false,
          }
        }
      })
      
      -- Add more language servers as needed:
      -- lspconfig.pyright.setup({ on_attach = on_attach })
      -- lspconfig.rust_analyzer.setup({ on_attach = on_attach })
    end,
  },
  
  -- Autocompletion with nvim-cmp
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MONALD3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require('cmp')
      local luasnip = require('luasnip')
      
      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-e>'] = cmp.mapping.abort(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { 'i', 's' }),
          ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { 'i', 's' }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
        }, {
          { name = 'buffer' },
          { name = 'path' },
        }),
      })
    end,
  },
  
  -- Themes
  { "arcticicestudio/nord-vim", lazy = false, priority = 1000 },
  { "itchyny/lightline.vim", config = function() vim.g.lightline = { colorscheme = 'nord' } end },
  
  -- Utility plugins
  { "numToStr/Comment.nvim", config = function() require('Comment').setup() end },
  { "tpope/vim-surround" },
  { "christoomey/vim-tmux-navigator" },
})

-- General settings
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.cursorline = true
vim.opt.background = 'dark'
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Enable syntax highlighting
vim.cmd('syntax enable')
vim.cmd('filetype plugin indent on')

-- Set Nord theme
vim.cmd('colorscheme nord')

-- Leader key
vim.g.mapleader = ' '

-- Key mappings
-- Copy/Paste
vim.keymap.set('v', '<C-c>', '"+y', { desc = 'Copy to clipboard' })
vim.keymap.set('v', '<C-x>', '"+c', { desc = 'Cut to clipboard' })
vim.keymap.set('v', '<C-v>', 'c<ESC>"+p', { desc = 'Paste from clipboard' })
vim.keymap.set('i', '<C-v>', '<ESC>"+pa', { desc = 'Paste from clipboard in insert mode' })

-- Better window navigation (for tmux integration)
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Go to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Go to lower window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Go to upper window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Go to right window' })

-- Resize windows
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', { desc = 'Resize window up' })
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', { desc = 'Resize window down' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', { desc = 'Resize window left' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', { desc = 'Resize window right' })

-- Prettier command (requires coc.nvim or alternative)
vim.api.nvim_create_user_command('Prettier', function()
  vim.lsp.buf.format({ async = true })
end, { desc = 'Format file with LSP' })

-- Format selected text
vim.keymap.set('v', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end, { desc = 'Format selection' })
vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end, { desc = 'Format file' })
