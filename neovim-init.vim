" init.vim
" ----------------------------------------------------------------------------
" Summary: Payton's neovim config file
" URL: https://github.com/sirbrillig/dotfiles
" ----------------------------------------------------------------------------

" ----------------------------------------------------------------------------
" Set up vim-plug
" ----------------------------------------------------------------------------
call plug#begin('~/.vim/bundle')

" ----------------------------------------------------------------------------
" Plugins
" ----------------------------------------------------------------------------
Plug 'vim-scripts/L9'
Plug 'vim-scripts/mru.vim'
Plug 'akinsho/bufferline.nvim' " bufferline (tabline)
Plug 'hoob3rt/lualine.nvim' " statusline
Plug 'kyazdani42/nvim-web-devicons' " icons for lualine, bufferline (and possibly others)
Plug 'tpope/vim-surround' " Add or change surrounding tokens, eg: quotes
Plug 'nvim-lua/plenary.nvim' " Library for some neovim things, I think; required by gitsigns, null-ls, etc.
Plug 'lewis6991/gitsigns.nvim' " Highlight git additions or removals
Plug 'danro/rename.vim' " Adds :Rename command
Plug 'moll/vim-bbye' " alows closing buffers
Plug 'kshenoy/vim-signature' " displays vim marks in signs column
" Plug 'tpope/vim-sleuth' " Sets shiftwidth and expandtab automatically, buggy
" when changing shiftwidth it inexplicably changes it to 4 instead of tabstop.
Plug 'junegunn/vader.vim' " vimscript testing framework
Plug 'windwp/nvim-autopairs' " Adds autopopulating closing parens/brackets/braces/quotes
Plug 'tomtom/tcomment_vim' " Use gc to toggle comments or gcc for a single line
Plug 'neovim/nvim-lspconfig' " starts language servers, I think
Plug 'EinfachToll/DidYouMean' " Shows suggestions when you try to open the wrong filename
Plug 'ruanyl/vim-gh-line' " <leader>gb blame, <leader>go repo on GitHub
Plug '~/Code/remote-gh-line.nvim' " <leader>gh opens the line on GitHub, incl. sandbox-synced dirs
Plug '~/Code/remote-git-signs.nvim' " gitsigns-style signs for sandbox-synced dirs (reuses remote-gh-line roots)
Plug 'karb94/neoscroll.nvim' " smooth scrolling
Plug 'hrsh7th/nvim-cmp' " autocomplete
Plug 'hrsh7th/cmp-nvim-lsp' " lsp source for nvim-cmp
Plug 'hrsh7th/cmp-buffer' " buffer source for nvim-cmp
Plug 'hrsh7th/vim-vsnip' " snippets, required by nvim-cmp
Plug 'hrsh7th/cmp-path' " path source for nvim-cmp
Plug 'nvimtools/none-ls.nvim' " Language server for various misc. linters like phpcs
Plug 'nvimtools/none-ls-extras.nvim' " Extensions to none-ls. Includes eslint_d
Plug 'kyazdani42/nvim-tree.lua' " File explorer
Plug 'nvim-tree/nvim-web-devicons' " Icons for nvim-tree (requires patched Nerd Font)
Plug 'gbprod/substitute.nvim' " Exchange register for text object
Plug 'junegunn/vim-easy-align' " Allow aligning columns in docblocks

" Syntax plugins
Plug 'yuezk/vim-js'
Plug 'leafgarland/typescript-vim'
Plug 'peitalin/vim-jsx-typescript'
Plug 'MaxMEllon/vim-jsx-pretty'
Plug 'elzr/vim-json'
Plug 'mustache/vim-mustache-handlebars'
Plug 'moll/vim-node'
Plug 'cakebaker/scss-syntax.vim'
Plug 'hail2u/vim-css3-syntax'
Plug 'Keithbsmiley/swift.vim'
Plug 'fatih/vim-go'
Plug 'dag/vim-fish'
Plug 'StanAngeloff/php.vim'
Plug 'jxnblk/vim-mdx-js'
Plug 'tjvr/vim-nearley'
Plug 'itspriddle/vim-shellcheck'
Plug 'mrcjkb/rustaceanvim'
Plug 'prettier/vim-prettier', {
  \ 'do': 'yarn install --frozen-lockfile --production',
  \ 'for': ['javascript', 'typescript', 'css', 'less', 'scss', 'json', 'graphql', 'vue', 'svelte', 'yaml', 'html'] }

" Search plugins
Plug 'jremmen/vim-ripgrep' " Broken because of https://github.com/jremmen/vim-ripgrep/pull/58
" Plug 'mi544/vim-ripgrep' " Fork of the one above
Plug '~/Code/vim-grepdef'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'pbogut/fzf-mru.vim'
Plug 'gfanto/fzf-lsp.nvim'
Plug 'sk1418/QFGrep'

" Color scheme plugins
Plug 'tanvirtin/monokai.nvim'
Plug 'folke/tokyonight.nvim'
Plug 'sainnhe/sonokai'
Plug 'EdenEast/nightfox.nvim'
Plug 'catppuccin/nvim'

call plug#end()

" Allow matching ruby do/end blocks
runtime macros/matchit.vim

" ----------------------------------------------------------------------------
" Options
" ----------------------------------------------------------------------------
syntax on
filetype on
filetype plugin on
filetype indent on
set hlsearch "highlight search matches
set autoindent "use previous line's indent level
set preserveindent " when reindenting try to preserve existing indentation as much as possible
set copyindent " when starting a new line use the indent of the previous line
set background=dark "assume dark background.
set hidden "allow edited buffers to be hidden
set switchbuf=useopen "use existing buffer rather than opening a new one
set showtabline=1 "show the tab bar only if more than 1 tab
set smarttab "pressing tab fixes indent.
set noet "use tabs to indent
set softtabstop=0
set shiftwidth=2
set tabstop=2
set showmatch "highlight matching braces, etc.
set ruler "show cursor position
set incsearch "do incremental searches
set ignorecase "case-insensitive searching
set smartcase "do case-sensitive if upper-case characters.
set gdefault "assume the /g flag on :s.
set formatoptions+=crqlj "auto-format comments in code.
" set formatexpr= " prevent lsp from hijacking normal formatting
set textwidth=0 "for wrapping
set backspace=indent,eol,start "allow erasing previously entered characters in insert mode.
set wildmenu " show list instead of just completing
set scrolloff=3 " minimum lines to keep above and below cursor
set laststatus=2 " always show the status line
set cmdheight=2 " slightly more room for notices
let g:netrw_silent=1 " be quiet when using netrw
set cursorline " highlight the current cursor line number
set number " show line numbers
set path+=** " Allow recursive find
set completeopt=menuone,noselect " Configure tab autocomplete
set iskeyword-=\$ " Removes dollar sign from keyword characters
" Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable
" delays and poor user experience.
set updatetime=300
" Resize sign column to show multiple signs
set signcolumn=auto:1

set backupdir=/tmp
set undodir=/tmp
set directory=/tmp

" Allow copy/paste between MacOS and tmux
set clipboard=unnamed

" Display indentation guides
set list
set listchars=tab:\|\ ,trail:·,extends:»,precedes:«,nbsp:×

" Disable JSON quote concealing
let g:vim_json_syntax_conceal = 0

" Help fix syntax issues
" http://vim.wikia.com/wiki/Fix_syntax_highlighting
" Or run :syntax sync fromstart
syntax sync minlines=500

" Disable buggy indenting of leafgarland/typescript-vim
let g:typescript_indent_disable = 1

" Allow auto formatting for files without "@format" or "@prettier" tag
let g:prettier#autoformat = 1
let g:prettier#autoformat_require_pragma = 0

lua << EOF
require('neoscroll').setup()

require('lualine').setup({
  sections = {
    lualine_c = {{
      'filename',
      file_status = true,
      path = 1,
    }},
    lualine_x = {'filetype'},
  },
  options = {
    theme = 'wombat',
  },
})

require("bufferline").setup({
  options = {
    show_buffer_close_icons = false,
    offsets = {},
  }
})

require("substitute").setup({})
EOF

" ----------------------------------------------------------------------------
" LSP
" ----------------------------------------------------------------------------

lua << EOF

-- Use an on_attach function to only map the following keys
-- after the language server attaches to the current buffer
local on_attach = function(client, bufnr)
  -- Enable completion triggered by <c-x><c-o>
  -- vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'

  -- Mappings.
  local opts = { buffer = bufnr, silent = true }

  -- See `:help vim.lsp.*` for documentation on any of the below functions
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
  vim.keymap.set('n', '<C-k>', function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
  vim.keymap.set('n', '<C-j>', function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)

  -- list all symbols in document in quickfix
  vim.keymap.set('n', '<space>s', vim.lsp.buf.document_symbol, opts)

	-- list all lsp errors in quickfix
  vim.keymap.set('n', '<space>e', vim.diagnostic.setloclist, opts)
end

-- Set up LspAttach autocmd to call on_attach for all LSP servers
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    on_attach(client, bufnr)
  end,
})

local null_ls = require("null-ls")

local sources = {
	-- Use vendor phpcs if it exists
	null_ls.builtins.diagnostics.phpcs.with({
		dynamic_command = function(params, done)
			local local_phpcs = params.root .. "/vendor/bin/phpcs"
			if vim.fn.executable(local_phpcs) == 1 then
				done(local_phpcs)
			else
				done("phpcs")
			end
		end,
	}),
}

-- Force eslint_d to use legacy (.eslintrc.*) config. ESLint 9+ defaults to flat
-- config; repos that only have .eslintrc.js (e.g. wp-calypso) need this or the
-- eslint_d daemon fails to find a config.
vim.env.ESLINT_USE_FLAT_CONFIG = "false"

-- Check if .eslintrc.js exists
local eslint_config_exists = vim.fn.filereadable(".eslintrc.js") == 1
if eslint_config_exists then
  -- eslint_d forwards the daemon's stderr to stdout, so Node warnings (e.g.
  -- ESLint's eslintrc deprecation notice) corrupt the JSON diagnostics output.
  local eslint_d_env = { ESLINT_USE_FLAT_CONFIG = "false", NODE_OPTIONS = "--no-warnings" }
  table.insert(sources, 1, require("none-ls.diagnostics.eslint_d").with({ env = eslint_d_env }))
  table.insert(sources, 1, require("none-ls.formatting.eslint_d").with({ env = eslint_d_env }))
end

-- Setup with conditional sources
null_ls.setup({
  -- diagnostics_format = "[#{c}] #{m} (#{s})",  -- Disabled: causes errors with messages containing %
  -- debug = true,
  -- default_timeout = 50000,
  debounce = 1000,
  sources = sources,
  on_attach = function(client, bufnr)
        -- auto-format on save; see https://github.com/jose-elias-alvarez/null-ls.nvim/wiki/Formatting-on-save
        -- if client.supports_method("textDocument/formatting") then
        --     vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
        --     vim.api.nvim_create_autocmd("BufWritePre", {
        --         group = augroup,
        --         buffer = bufnr,
        --         callback = function()
        --             vim.lsp.buf.format({ bufnr = bufnr })
        --         end,
        --     })
        -- end
        on_attach(client, bufnr);
    end,
})

-- Enable tsgo LSP (configuration in ~/.config/nvim/lsp/tsgo.lua)
vim.lsp.enable("tsgo")
-- require("lspconfig").ts_ls.setup({
--     on_attach = function(client, bufnr)
--         client.server_capabilities.documentFormattingProvider = false
--         client.server_capabilities.documentRangeFormattingProvider = false
--         on_attach(client, bufnr);
--     end,
-- })
-- require'lspconfig'.phpactor.setup{
--     on_attach = on_attach,
--     init_options = {
--         -- ["language_server_phpstan.enabled"] = false,
--         -- ["language_server_psalm.enabled"] = false,
--     }
-- }

vim.diagnostic.config({
  virtual_text = false,
  update_in_insert = false,
  underline = true,
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = " ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
})

require('gitsigns').setup({})

vim.g.rustaceanvim = {
  server = {
    on_attach = function(client, bufnr)
      -- Call your common on_attach function
      on_attach(client, bufnr)

      -- Add any Rust-specific on_attach configurations here
      -- For example, setting up rust-analyzer specific keymaps or commands
      -- if require('rustaceanvim.config').is_rust_analyzer_client(client) then
      --   vim.keymap.set('n', '<leader>rr', '<cmd>RustaceanvimRun<CR>', { buffer = bufnr, desc = 'Run Rust project' })
      -- end
    end,
  },
  -- Other rustaceanvim configurations
}

-- Rust LSP
-- require('lspconfig').rust_analyzer.setup {
-- 	on_attach = function(client, bufnr)
-- 			vim.keymap.set('n', '<C-k>', '<cmd>lua vim.diagnostic.goto_prev()<CR>', opts)
-- 			vim.keymap.set('n', '<C-j>', '<cmd>lua vim.diagnostic.goto_next()<CR>', opts)
-- 			on_attach(client, bufnr);
-- 		end,
-- }
-- Format on save
-- vim.api.nvim_create_autocmd("BufWritePre", {
-- 	group = augroup,
-- 	buffer = bufnr,
-- 	callback = function()
-- 		vim.lsp.buf.format({ bufnr = bufnr })
-- 	end,
-- })

-- Configure autocomplete
local cmp = require('cmp')
cmp.setup({
  completion = {
    keyword_length = 3,
  },
  formatting = {
    format = function(entry, vim_item)
      -- set a name for each source
      vim_item.menu = ({
        buffer = "[Buffer]",
        nvim_lsp = "[LSP]",
        path = "[Path]",
      })[entry.source.name]
      return vim_item
    end,
  },
  snippet = {
    expand = function(args)
      vim.fn["vsnip#anonymous"](args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
  }),
  sources = {
    { name = 'nvim_lsp' },
    { name = 'buffer' },
    { name = 'path' },
  }
})

require('nvim-autopairs').setup({
    check_ts = true,
    ts_config = {
        javascript = {'template_string'},
    }
})

-- Something needed by cmp-buffer
get_bufnrs = function()
  return vim.api.nvim_list_bufs()
end

require('nvim-tree').setup {
  disable_netrw       = true,
  hijack_netrw        = true,
  open_on_tab         = false,
  hijack_cursor       = false,
  update_cwd          = false,
  filesystem_watchers = {
    enable = false,
  },
  git = {
    enable = false,
  },
  diagnostics = {
    enable = false,
    icons = {
      hint = "",
      info = "",
      warning = "",
      error = "",
    }
  },
  update_focused_file = {
    enable      = false,
    update_cwd  = false,
    ignore_list = {}
  },
  system_open = {
    cmd  = nil,
    args = {}
  },
  filters = {
    dotfiles = false,
    custom = { "^.git$" },
  },
  view = {
    width = 45,
    side = 'left'
  }
}
EOF

" ----------------------------------------------------------------------------
" Keybindings
" ----------------------------------------------------------------------------

" quit with capital Q also
command! -bar -bang Q quit<bang>
command! -bar -bang Qa quitall<bang>
command! Ccl ccl

" reset the mapleader to SPACE
" nnoremap <SPACE> <Nop>
" let mapleader = " "
let mapleader = ";"

" Use leader-; as "repeat last f or t movement"
nnoremap <Leader>; ;

" map leader-q to clear the search highlight.
nnoremap <silent> <leader>q :nohlsearch<CR>

" map leader-S to start a global-replace.
nnoremap <Leader>S :%s///c<Left><Left><Left>
vnoremap <Leader>S :%s///c<Left><Left><Left>

" map leader-s to start a single-line-replace.
noremap <Leader>s :s///c<Left><Left><Left>
vnoremap <Leader>s :s///c<Left><Left><Left>

" map leader-o to insert a new line after the current.
nnoremap <Leader>o o^

" map leader-r to reload the vimrc.
nnoremap <Leader>r :source $MYVIMRC<CR>:echom "vimrc reloaded"<CR>

" map backslash to save.
nnoremap \ :w<CR>

" map leader-w to wordwrap without newlines.
nnoremap <Leader>w gq
vnoremap <Leader>w gq

" map Leader-t to new buffer.
" also map Leader-[ and Leader-] to navigation.
nnoremap <Leader>t :e<space>
nnoremap <Leader>[ :bp<CR>
nnoremap <Leader>] :bn<CR>

" map gp to autoformat
nnoremap gp :lua vim.lsp.buf.format()<CR>

" Alias :DS to :DocumentSymbols to open fzf with all symbols
cnoreabbrev DS DocumentSymbols

" Alias :GD to :GrepDef
cnoreabbrev GD GrepDef

" Function to fix tab and highlight settings when they get screwed up
function! FixThings()
  set noexpandtab copyindent preserveindent softtabstop=0 shiftwidth=2 tabstop=2
  set redrawtime=10000
  syntax enable
  syntax sync fromstart
endfunction
command! FixThings call FixThings()

" map leader-p to toggle paste mode.
nnoremap <silent> <Leader>p :call Paste_on_off()<bar>:set paste?<CR>
set pastetoggle=
let paste_mode = 0 " 0 = normal, 1 = paste
function! Paste_on_off()
  if g:paste_mode == 0
    set paste
    let g:paste_mode = 1
  else
    set nopaste
    let g:paste_mode = 0
  endif
endfunc

" map Leader-n to toggle file explorer (eg: NERDTree)
nnoremap <leader>n <cmd>NvimTreeFindFileToggle<cr>

" Map leader-: to add a semicolon to the end of the line
nnoremap <Leader>: mqA;<esc>`q

" Map leader-, to add a comma to the end of the line
nnoremap <Leader>, mqA,<esc>`q

" Map leader-l to last buffer
nnoremap <Leader>l :b#<CR>

" Map ctrl-p to FZF files
nnoremap <C-p> :Files<CR>
" Map leader-m to the MRU search
nnoremap <Leader>m :FZFMru<CR>
" Map leader-b to the buffer search
nnoremap <Leader>b :Buffers<CR>
" Map leader-x to close the current buffer
nnoremap <Leader>x :Bdelete<CR>

" Map leader-g to grep for the word under the cursor
nnoremap <Leader>g :Rg -w <cword>

" Map leader-G to begin a search
nnoremap <Leader>G :Rg 

" Map leader-y to paste from last register 0 (last yank)
noremap <Leader>y "0p<CR>

" Map leader-cf to copy the current filename
nnoremap <Leader>cf :let @+ = expand("%")<CR>:echom "copied current filename"<CR>

" Function to copy filename with line number(s)
function! CopyFilenameWithLine() range
  let l:filename = expand("%")

  " Check if called from visual mode or normal mode
  if a:firstline == a:lastline
    " Single line (normal mode or single-line visual selection)
    let l:result = l:filename . ":" . a:firstline
  else
    " Multiple lines (visual mode)
    let l:result = l:filename . ":" . a:firstline . "-" . a:lastline
  endif

  let @+ = l:result
  echom "copied " . l:result
endfunction

" Map leader-cl to copy filename with line number(s)
nnoremap <Leader>cl :call CopyFilenameWithLine()<CR>
vnoremap <Leader>cl :call CopyFilenameWithLine()<CR>

" ----------------------------------------------------------------------------
" <leader>gh opens the current file/line on GitHub for any repo (or
" :RemoteGHLine, :RemoteGHLine! to copy). Unison-synced sandbox dirs (dev-mc,
" automattic-sandbox) have no local .git, so those resolve over SSH.
" vim-gh-line keeps <leader>gb (blame) and <leader>go (repo).
" ----------------------------------------------------------------------------
let g:gh_line_map_default = 0
lua << EOF
require('remote-gh-line').setup({
  keymap = '<leader>gh',
  host = 'wpsandbox',
  roots = {
    ['~/Code/dev-mc'] = '/home/missioncontrol/public_html',
    ['~/Code/automattic-sandbox'] = '/home/wpcom/public_html',
  },
})

require('remote-git-signs').setup({
  github_blame = true, -- the sandbox's wpcom clone is shallow
  on_attach = function(bufnr)
    local rgs = require('remote-git-signs')
    local function map(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
    end
    map(']c', function() rgs.next_hunk() end, 'Next hunk (remote)')
    map('[c', function() rgs.prev_hunk() end, 'Previous hunk (remote)')
    map('<leader>hp', rgs.preview_hunk, 'Preview hunk (remote)')
    map('<leader>hr', rgs.reset_hunk, 'Reset hunk (remote)')
    map('<leader>hs', rgs.stage_hunk, 'Stage hunk (remote)')
    map('<leader>hb', function() rgs.blame_line({ full = true }) end, 'Blame line (remote)')
  end,
})
EOF

nmap <Leader>ss :<C-u>SessionSave<CR>
nmap <Leader>sl :<C-u>SessionLoad<CR>

" Keybindings for substitute.nvim
lua << EOF
vim.keymap.set("n", "s", "<cmd>lua require('substitute').operator()<cr>", { noremap = true })
vim.keymap.set("n", "ss", "<cmd>lua require('substitute').line()<cr>", { noremap = true })
vim.keymap.set("n", "S", "<cmd>lua require('substitute').eol()<cr>", { noremap = true })
vim.keymap.set("x", "s", "<cmd>lua require('substitute').visual()<cr>", { noremap = true })
EOF

" Start interactive EasyAlign in visual mode (e.g. vipga)
xmap ga <Plug>(EasyAlign)

" Start interactive EasyAlign for a motion/text object (e.g. gaip)
nmap ga <Plug>(EasyAlign)

" Align jsdoc/phpdoc param lists
xmap gA :EasyAlign */\v\s{2,}/ {'a': 'l', 'ig': []}<CR>

" ----------------------------------------------------------------------------
" Colors
" ----------------------------------------------------------------------------

" Enable "true" colors
if exists('+termguicolors')
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif

" Set the theme
" colorscheme sonokai
colorscheme catppuccin-macchiato

" Make the background transparent
hi Normal guibg=NONE ctermbg=NONE

" ----------------------------------------------------------------------------
" Other
" ----------------------------------------------------------------------------
let g:fzf_mru_relative = 1 " Only list files in the current directory
let g:fzf_preview_window = '' " Disable preview window

" Allow jsonc (json with comments)
autocmd FileType json syntax match Comment +\/\/.\+$+

" Overwrite buggy nvim php indentation which breaks comments
autocmd FileType php setlocal autoindent

" Auto close quickfix after selecting an entry if there is only one entry
function! CloseQuickFixIfOneEntry()
	if len(getqflist()) < 2 | ccl | endif
endfunction
autocmd BufReadPost quickfix nnoremap <buffer> <CR> <CR>:call CloseQuickFixIfOneEntry()<CR>
