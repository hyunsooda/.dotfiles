
-- Patch inlay hints to render right-aligned instead of inline
do
  local _orig_set_extmark = vim.api.nvim_buf_set_extmark
  local _inlay_ns = nil
  vim.api.nvim_buf_set_extmark = function(bufnr, ns_id, row, col, opts)
    if not _inlay_ns then
      _inlay_ns = vim.api.nvim_get_namespaces()["nvim.lsp.inlayhint"]
    end
    if _inlay_ns and ns_id == _inlay_ns and opts and opts.virt_text then
      opts = vim.tbl_extend("force", opts, { virt_text_pos = "eol" })
      col = 0
    end
    return _orig_set_extmark(bufnr, ns_id, row, col, opts)
  end
end

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- vertical split setting
vim.opt.fillchars:append({ vert = " " })

-- diagnostics error color
vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#FF4848" })

require('gitsigns').setup({
  signs = {
    add          = { text = '│' },
    change       = { text = '│' },
    delete       = { text = '_' },
    topdelete    = { text = '‾' },
    changedelete = { text = '~' },
  },
  current_line_blame = true,  -- blamer.nvim 대체
  current_line_blame_opts = {
    delay = 1000,
    virt_text_pos = 'eol',
  },
  current_line_blame_formatter = '<summary> • <author>, <author_time:%Y-%m-%d>',
})

-- -- Install package manager
-- --    https://github.com/folke/lazy.nvim
-- --    `:help lazy.nvim.txt` for more info
-- local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
-- if not vim.loop.fs_stat(lazypath) then
--   vim.fn.system {
--     'git',
--     'clone',
--     '--filter=blob:none',
--     'https://github.com/folke/lazy.nvim.git',
--     '--branch=stable', -- latest stable release
--     lazypath,
--   }
-- end
-- vim.opt.rtp:prepend(lazypath)

-- NOTE: Here is where you install your plugins.
--  You can configure plugins using the `config` key.
--
--  You can also configure plugins after the setup call,
--    as they will be available in your neovim runtime.
-- require('lazy').setup({
--   -- Tagbar
--   'preservim/tagbar',
--
--   -- NOTE: First, some plugins that don't require any configuration
--
--   -- Git related plugins
--   'tpope/vim-fugitive',
--   'tpope/vim-rhubarb',
--
--   -- Detect tabstop and shiftwidth automatically
--   'tpope/vim-sleuth',
--
--   -- NOTE: This is where your plugins related to LSP can be installed.
--   --  The configuration is done below. Search for lspconfig to find it below.
--   { -- LSP Configuration & Plugins
--     'neovim/nvim-lspconfig',
--     dependencies = {
--       -- Automatically install LSPs to stdpath for neovim
--       'williamboman/mason.nvim',
--       'williamboman/mason-lspconfig.nvim',
--
--       -- Useful status updates for LSP
--       -- NOTE: `opts = {}` is the same as calling `require('fidget').setup({})`
--       { 'j-hui/fidget.nvim', opts = {} },
--
--       -- Additional lua configuration, makes nvim stuff amazing!
--       'folke/neodev.nvim',
--     },
--   },
--
--   { -- Autocompletion
--     'hrsh7th/nvim-cmp',
--     dependencies = { 'hrsh7th/cmp-nvim-lsp', 'L3MON4D3/LuaSnip', 'saadparwaiz1/cmp_luasnip' },
--   },
--
--   -- Useful plugin to show you pending keybinds.
--   { 'folke/which-key.nvim', opts = {} },
--   { -- Adds git releated signs to the gutter, as well as utilities for managing changes
--     'lewis6991/gitsigns.nvim',
--     opts = {
--       -- See `:help gitsigns.txt`
--       signs = {
--         add = { text = '+' },
--         change = { text = '~' },
--         delete = { text = '_' },
--         topdelete = { text = '‾' },
--         changedelete = { text = '~' },
--       },
--     },
--   },
--
--   -- { -- Theme inspired by Atom
--   --   'navarasu/onedark.nvim',
--   --   priority = 1000,
--   --   config = function()
--   --     vim.cmd.colorscheme 'onedark'
--   --   end,
--   -- },
--
--   { -- Set lualine as statusline
--     'nvim-lualine/lualine.nvim',
--     -- See `:help lualine.txt`
--     opts = {
--       options = {
--         icons_enabled = false,
--         theme = 'onedark',
--         component_separators = '|',
--         section_separators = '',
--       },
--     },
--   },
--
--   { -- Add indentation guides even on blank lines
--     'lukas-reineke/indent-blankline.nvim',
--     -- Enable `lukas-reineke/indent-blankline.nvim`
--     -- See `:help indent_blankline.txt`
--     opts = {
--       char = '┊',
--       show_trailing_blankline_indent = false,
--     },
--   },
--
--   -- "gc" to comment visual regions/lines
--   { 'numToStr/Comment.nvim', opts = {} },
--
--   -- Fuzzy Finder (files, lsp, etc)
--   { 'nvim-telescope/telescope.nvim', version = '*', dependencies = { 'nvim-lua/plenary.nvim' } },
--
--   -- Fuzzy Finder Algorithm which requires local dependencies to be built.
--   -- Only load if `make` is available. Make sure you have the system
--   -- requirements installed.
--   {
--     'nvim-telescope/telescope-fzf-native.nvim',
--     -- NOTE: If you are having trouble with this installation,
--     --       refer to the README for telescope-fzf-native for more instructions.
--     build = 'make',
--     cond = function()
--       return vim.fn.executable 'make' == 1
--     end,
--   },
--
--   { -- Highlight, edit, and navigate code
--     'nvim-treesitter/nvim-treesitter',
--     dependencies = {
--       'nvim-treesitter/nvim-treesitter-textobjects',
--     },
--     config = function()
--       pcall(require('nvim-treesitter.install').update { with_sync = true })
--     end,
--   },
--
--   -- NOTE: Next Step on Your Neovim Journey: Add/Configure additional "plugins" for kickstart
--   --       These are some example plugins that I've included in the kickstart repository.
--   --       Uncomment any of the lines below to enable them.
--   -- require 'kickstart.plugins.autoformat',
--   -- require 'kickstart.plugins.debug',
--
--   -- NOTE: The import below automatically adds your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
--   --    You can use this folder to prevent any conflicts with this init.lua if you're interested in keeping
--   --    up-to-date with whatever is in the kickstart repo.
--   --
--   --    For additional information see: https://github.com/folke/lazy.nvim#-structuring-your-plugins
-- }, {})

-- [[ Setting options ]]
-- See `:help vim.o`

--require('seoul256')

-- Set highlight on search
-- vim.o.hlsearch = true

-- -- Make line numbers default
-- vim.wo.number = true

-- -- Enable mouse mode
-- vim.o.mouse = 'a'

-- -- Sync clipboard between OS and Neovim.
-- --  Remove this option if you want your OS clipboard to remain independent.
-- --  See `:help 'clipboard'`
-- vim.o.clipboard = 'unnamedplus'

-- -- Enable break indent
-- vim.o.breakindent = true

-- -- Save undo history
-- vim.o.undofile = true

-- -- Case insensitive searching UNLESS /C or capital in search
-- vim.o.ignorecase = true
-- vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = 'yes'

-- Hide cmdline search count ([2/15]) since lualine already shows it
vim.opt.shortmess:append('S')

-- -- Decrease update time
-- vim.o.updatetime = 250
-- vim.o.timeout = true
-- vim.o.timeoutlen = 300

-- -- Set completeopt to have a better completion experience
vim.o.completeopt = "menuone,noinsert,noselect"

-- NOTE: You should make sure your terminal supports this
-- vim.o.termguicolors = true

-- [[ Basic Keymaps ]]

-- Keymaps for better default experience
-- See `:help vim.keymap.set()`
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Remap for dealing with word wrap
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`
local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
  end,
  group = highlight_group,
  pattern = '*',
})

-- [[ Configure Telescope ]]
-- See `:help telescope` and `:help telescope.setup()`
require('telescope').setup {
  defaults = {
    mappings = {
      i = {
        ['<C-u>'] = false,
        ['<C-d>'] = false,
      },
    },
  },
}

-- Enable telescope fzf native, if installed
pcall(require('telescope').load_extension, 'fzf')

-- See `:help telescope.builtin`
vim.keymap.set('n', '<leader>?', require('telescope.builtin').oldfiles, { desc = '[?] Find recently opened files' })
vim.keymap.set('n', '<leader><space>', require('telescope.builtin').buffers, { desc = '[ ] Find existing buffers' })
vim.keymap.set('n', '<leader>/', function()
  -- You can pass additional configuration to telescope to change theme, layout, etc.
  require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end, { desc = '[/] Fuzzily search in current buffer' })

vim.keymap.set('n', '<leader>sf', require('telescope.builtin').find_files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sh', require('telescope.builtin').help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sw', require('telescope.builtin').grep_string, { desc = '[S]earch current [W]ord' })
vim.keymap.set('n', '<leader>sg', require('telescope.builtin').live_grep, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sd', require('telescope.builtin').diagnostics, { desc = '[S]earch [D]iagnostics' })

-- -- [[ Configure Treesitter ]]
-- -- See `:help nvim-treesitter`
-- require('nvim-treesitter.configs').setup {
--   -- Add languages to be installed here that you want installed for treesitter
--   ensure_installed = { 'c', 'cpp', 'go', 'lua', 'python', 'rust', 'tsx', 'typescript', 'help', 'vim' },

--   -- Autoinstall languages that are not installed. Defaults to false (but you can change for yourself!)
--   auto_install = false,

--   highlight = { enable = false },
--   indent = { enable = true, disable = { 'python' } },
--   incremental_selection = {
--     enable = true,
--     keymaps = {
--       init_selection = '<c-space>',
--       node_incremental = '<c-space>',
--       scope_incremental = '<c-s>',
--       node_decremental = '<M-space>',
--     },
--   },
--   textobjects = {
--     select = {
--       enable = true,
--       lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
--       keymaps = {
--         -- You can use the capture groups defined in textobjects.scm
--         ['aa'] = '@parameter.outer',
--         ['ia'] = '@parameter.inner',
--         ['af'] = '@function.outer',
--         ['if'] = '@function.inner',
--         ['ac'] = '@class.outer',
--         ['ic'] = '@class.inner',
--       },
--     },
--     move = {
--       enable = true,
--       set_jumps = true, -- whether to set jumps in the jumplist
--       goto_next_start = {
--         [']m'] = '@function.outer',
--         [']]'] = '@class.outer',
--       },
--       goto_next_end = {
--         [']M'] = '@function.outer',
--         [']['] = '@class.outer',
--       },
--       goto_previous_start = {
--         ['[m'] = '@function.outer',
--         ['[['] = '@class.outer',
--       },
--       goto_previous_end = {
--         ['[M'] = '@function.outer',
--         ['[]'] = '@class.outer',
--       },
--     },
--     swap = {
--       enable = true,
--       swap_next = {
--         ['<leader>a'] = '@parameter.inner',
--       },
--       swap_previous = {
--         ['<leader>A'] = '@parameter.inner',
--       },
--     },
--   },
-- }

-- -- [[ Configure Treesitter ]]
-- require('nvim-treesitter.configs').setup {
--   ensure_installed = { 'rust' },
--   auto_install = false,
--   highlight = { enable = true },
-- }

-- Diagnostic keymaps
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic message" })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = "Go to next diagnostic message" })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

-- LSP settings.
--  This function gets run when an LSP connects to a particular buffer.
local on_attach = function(_, bufnr)
    _.server_capabilities.semanticTokensProvider = nil

  -- NOTE: Remember that lua is a real programming language, and as such it is possible
  -- to define small helper and utility functions so you don't have to repeat yourself
  -- many times.
  --
  -- In this case, we create a function that lets us more easily define mappings specific
  -- for LSP related items. It sets the mode, buffer and description for us each time.
  local nmap = function(keys, func, desc)
    if desc then
      desc = 'LSP: ' .. desc
    end

    vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
  end

  nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
  nmap('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')

  -- See `:help K` for why this keymap
  nmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')

  -- Lesser used LSP functionality
  nmap('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
  nmap('<leader>wa', vim.lsp.buf.add_workspace_folder, '[W]orkspace [A]dd Folder')
  nmap('<leader>wr', vim.lsp.buf.remove_workspace_folder, '[W]orkspace [R]emove Folder')
  nmap('<leader>wl', function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end, '[W]orkspace [L]ist Folders')

  -- Create a command `:Format` local to the LSP buffer
  vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
    vim.lsp.buf.format()
  end, { desc = 'Format current buffer with LSP' })
end

-- Enable the following language servers
--  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
--
--  Add any additional override configuration in the following tables. They will be passed to
--  the `settings` field of the server config. You must look up that documentation yourself.
local servers = {
  rust_analyzer = {
    ['rust-analyzer'] = {
      check = { command = 'clippy' },
    },
  },
  clangd = {},
  gopls = {},
  hls = {},
  ts_ls = {},
  solidity_ls_nomicfoundation = {},
  -- Auto-import candidates index the whole tt-metal tree + site-packages and
  -- blow basedpyright's 4GB node heap (OOM ~30s after the first plain-word completion).
  basedpyright = {
    basedpyright = {
      analysis = { autoImportCompletions = false },
    },
  },

  lua_ls = {
    Lua = {
      workspace = { checkThirdParty = false },
      telemetry = { enable = false },
    },
  },
}

-- Setup neovim lua configuration
-- require('neodev').setup()

-- nvim-cmp supports additional completion capabilities, so broadcast that to servers.
-- default_capabilities() returns a standalone completion-only fragment, not a merge
-- of what's passed in, so deep-extend it onto the base capabilities instead of
-- overwriting them (overwriting was silently dropping workspace/textDocument
-- capabilities outside of completion, e.g. workspace.inlayHint.refreshSupport).
local capabilities = vim.tbl_deep_extend(
  'force',
  vim.lsp.protocol.make_client_capabilities(),
  require('cmp_nvim_lsp').default_capabilities()
)

-- Setup mason so it can manage external tooling
require('mason').setup()

-- Ensure the servers above are installed
local mason_lspconfig = require 'mason-lspconfig'

mason_lspconfig.setup {
  ensure_installed = vim.tbl_keys(servers),
  automatic_enable = false,
}

-- Keep clangd from eating all CPU/RAM while indexing large C++ projects
vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index', '--background-index-priority=low', '-j=4', '--pch-storage=disk', '--malloc-trim' },
})

for server_name, server_settings in pairs(servers) do
  vim.lsp.config(server_name, {
    capabilities = capabilities,
    on_attach = on_attach,
    settings = server_settings,
  })
  vim.lsp.enable(server_name)
end

-- nvim-cmp setup
local cmp = require 'cmp'
local luasnip = require 'luasnip'

luasnip.config.setup {}

cmp.setup {
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert {
    ['<C-d>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete {},
    ['<CR>'] = cmp.mapping.confirm {
      behavior = cmp.ConfirmBehavior.Replace,
      select = true,
    },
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
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  },
}


vim.keymap.set('n', 'gr', function()
  require('telescope.builtin').lsp_references()
end, { desc = 'LSP: [G]oto [R]eferences' })

vim.keymap.set('n', 'gd', function()
  vim.lsp.buf.definition()
end, { desc = 'LSP: [G]oto [D]efinition' })

vim.keymap.set('n', 'gI', function()
  vim.lsp.buf.implementation()
end, { desc = 'LSP: [G]oto [I]mplementation' })

vim.keymap.set('n', '<leader>D', vim.lsp.buf.type_definition, { desc = 'LSP: Type [D]efinition' })

vim.keymap.set('n', '<leader>ds', function()
  require('telescope.builtin').lsp_document_symbols()
end, { desc = 'LSP: [D]ocument [S]ymbols' })

vim.keymap.set('n', '<leader>ws', function()
  require('telescope.builtin').lsp_dynamic_workspace_symbols()
end, { desc = 'LSP: [W]orkspace [S]ymbols' })

vim.keymap.set('n', 'K', function()
  vim.lsp.buf.hover({
    border = "rounded",
    focusable = false,
    syntax = "plain"
  })
end, { desc = "LSP 도움말 보기 (에러 방지)" })

vim.diagnostic.config({
  virtual_text = true,
  -- virtual_lines = true, -- too verbose
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Disable lint diagnostics for Python files (LSP itself remains active)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function(args)
    vim.diagnostic.enable(false, { bufnr = args.buf })
  end,
})

-- Auto-open quickfix for Rust errors on save (vim-go style)
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.rs",
  callback = function(args)
    -- Wait for rust-analyzer's cargo check to finish (async)
    vim.defer_fn(function()
      local errors = vim.diagnostic.get(args.buf, { severity = vim.diagnostic.severity.ERROR })
      if #errors > 0 then
        local items = vim.diagnostic.toqflist(errors)
        vim.fn.setqflist({}, ' ', { title = 'Diagnostics', items = items })
        vim.cmd('copen')
      else
        vim.cmd('cclose')
      end
    end, 1500)
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end
    if client.name == "rust_analyzer" or client.name == "clangd" or client.name == "solidity_ls_nomicfoundation" then
      client.server_capabilities.semanticTokensProvider = nil
    end
    if client.server_capabilities.inlayHintProvider and client.name == "rust_analyzer" then
      vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })

      -- Known nvim/rust-analyzer issue: hints requested before rust-analyzer
      -- finishes initial indexing come back empty, and nvim's decoration cache
      -- doesn't reliably repaint once real hints arrive later via the server's
      -- workspace/inlayHint/refresh push (neovim/neovim#26511, #28624,
      -- nvim-lspconfig#2876). Re-enabling after a delay is the standard workaround.
      vim.defer_fn(function()
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
      end, 2500)

      vim.api.nvim_create_autocmd("InsertEnter", {
        buffer = bufnr,
        callback = function() vim.lsp.inlay_hint.enable(false, { bufnr = bufnr }) end,
      })
      vim.api.nvim_create_autocmd("InsertLeave", {
        buffer = bufnr,
        callback = function() vim.lsp.inlay_hint.enable(true, { bufnr = bufnr }) end,
      })
    end
  end,
})



-- Render markdown in buffer
vim.api.nvim_set_hl(0, 'MyMdH1Bg', { bg = '#3a5c3a' })
vim.api.nvim_set_hl(0, 'MyMdH2Bg', { bg = '#2e4a2e' })
vim.api.nvim_set_hl(0, 'MyMdH3Bg', { bg = '#27402a' })
vim.api.nvim_set_hl(0, 'MyMdH4Bg', { bg = '#223825' })
vim.api.nvim_set_hl(0, 'MyMdH1',   { fg = '#d7ffd7', bold = true })
vim.api.nvim_set_hl(0, 'MyMdH2',   { fg = '#b0d7b0' })
vim.api.nvim_set_hl(0, 'MyMdH3',   { fg = '#87c787' })
vim.api.nvim_set_hl(0, 'MyMdH4',   { fg = '#6aaf6a' })

require('render-markdown').setup({
  heading = {
    icons = {},
    backgrounds = { 'MyMdH1Bg', 'MyMdH2Bg', 'MyMdH3Bg', 'MyMdH4Bg' },
    foregrounds = { 'MyMdH1',   'MyMdH2',   'MyMdH3',   'MyMdH4'   },
  },
})

-- Calude code setting
require("claudecode").setup()

vim.keymap.set('n', '<leader>ac', '<cmd>ClaudeCode<cr>',             { desc = 'Toggle Claude' })
vim.keymap.set('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>',        { desc = 'Focus Claude' })
vim.keymap.set('n', '<leader>ar', '<cmd>ClaudeCode --resume<cr>',    { desc = 'Resume Claude' })
vim.keymap.set('n', '<leader>aC', '<cmd>ClaudeCode --continue<cr>',  { desc = 'Continue Claude' })
vim.keymap.set('n', '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>',  { desc = 'Select Claude model' })
vim.keymap.set('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>',        { desc = 'Add current buffer' })
vim.keymap.set('v', '<leader>as', '<cmd>ClaudeCodeSend<cr>',         { desc = 'Send to Claude' })
vim.keymap.set('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>',   { desc = 'Accept diff' })
vim.keymap.set('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>',     { desc = 'Deny diff' })
vim.keymap.set('t', '<C-h>',      '<C-\\><C-n><C-w>h',               { desc = 'Move to nvim panel' })

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'NvimTree', 'neo-tree', 'oil', 'minifiles', 'netrw' },
  callback = function()
    vim.keymap.set('n', '<leader>as', '<cmd>ClaudeCodeTreeAdd<cr>', { buffer = true, desc = 'Add file' })
  end,
})

local lualine_theme = {
  normal = {
    a = { fg = '#000000', bg = '#dfff00', gui = 'bold' },
    b = { fg = '#ffffff', bg = '#444444' },
    c = { fg = '#19e619', bg = '#000000' },
    x = { fg = '#19e619', bg = '#000000' },
    y = { fg = '#ffffff', bg = '#888888' },
    z = { fg = '#000000', bg = '#dfff00' },
  },
  insert  = { a = { fg = '#000000', bg = '#00dfff', gui = 'bold' } },
  visual  = { a = { fg = '#000000', bg = '#ffaf00', gui = 'bold' } },
  replace = { a = { fg = '#ffffff', bg = '#af0000', gui = 'bold' } },
  command = { a = { fg = '#000000', bg = '#00d700', gui = 'bold' } },
  inactive = {
    a = { fg = '#4e4e4e', bg = '#1c1c1c' },
    b = { fg = '#4e4e4e', bg = '#262626' },
    c = { fg = '#4e4e4e', bg = '#303030' },
  },
}

local function lsp_names()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then return '' end
  local names = {}
  for _, c in ipairs(clients) do
    table.insert(names, c.name)
  end
  return table.concat(names, ',')
end

require('lualine').setup({
  options = {
    theme = lualine_theme,
    icons_enabled = false,
    section_separators = '',
    component_separators = '',
    globalstatus = true,
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = {
      'branch',
      {
        'diff',
        diff_color = {
          added    = { fg = '#00d700' },
          modified = { fg = '#e6a319' },
          removed  = { fg = '#ff5555' },
        },
      },
      'diagnostics',
    },
    lualine_c = {
      {
        'filename',
        path = 1,
        color = function()
          return vim.bo.modified and { fg = '#e6a319' } or { fg = '#19e619' }
        end,
      },
    },
    lualine_x = { lsp_names, 'filetype' },
    lualine_y = { 'encoding', 'fileformat' },
    lualine_z = { 'searchcount', 'selectioncount', 'progress', 'location' },
  },
  winbar = {
    lualine_c = {
      {
        'filename',
        path = 1,
        color = function()
          return vim.bo.modified and { fg = '#e6a319' } or { fg = '#19e619' }
        end,
      },
    },
  },
  inactive_winbar = {
    lualine_c = {
      { 'filename', path = 1, color = { fg = '#888888' } },
    },
  },
})

-- Directory listing (`vi .`): v opens in a vertical split, like netrw
vim.api.nvim_create_autocmd('FileType', { pattern = 'directory', callback = function(ev)
  vim.keymap.set('n', 'v', '<Plug>(nvim-dir-vsplit)<C-w>p', { buffer = ev.buf, remap = true })
end })
