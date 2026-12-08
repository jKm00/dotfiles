--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.o`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.o.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
vim.o.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = "a"

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)

-- Enable break indent
vim.o.breakindent = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.smartindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.o.signcolumn = "yes"

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.o.list = true
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.o.inccommand = "split"

-- Show which line your cursor is on
vim.o.cursorline = true

-- Folding: use Treesitter to fold along syntax (functions, blocks, etc.).
-- foldlevelstart = 99 opens every file fully unfolded; fold when you want to.
--  See `:help fold-expr` and `:help vim.treesitter.foldexpr()`
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.o.confirm = true

-- Automatically reload files that have been changed outside of Neovim
-- (e.g. by another tool/agent), as long as the buffer has no unsaved changes.
-- See `:help 'autoread'`
vim.o.autoread = true

-- How long (ms) the cursor must be idle before CursorHold fires. Lower values
-- make the external-change reload (and LSP hover/diagnostics) feel snappier.
-- See `:help 'updatetime'`
vim.o.updatetime = 250

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "<leader>sv", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>sh", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Close buffer" })

-- Close all buffers
vim.keymap.set("n", "<leader>ba", function()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
      vim.api.nvim_buf_delete(buf, {})
    end
  end
end, { desc = "Close [B]uffers: [A]ll" })

-- Close all buffers except the current one
vim.keymap.set("n", "<leader>bo", function()
  local current = vim.api.nvim_get_current_buf()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if buf ~= current and vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
      vim.api.nvim_buf_delete(buf, {})
    end
  end
end, { desc = "Close [B]uffers: [O]thers" })

-- Folding (Treesitter-based, e.g. function blocks)
vim.keymap.set("n", "<leader>zt", "za", { desc = "[Z] [T]oggle fold under cursor" })
vim.keymap.set("n", "<leader>zc", "zM", { desc = "[Z] [C]lose all folds" })
vim.keymap.set("n", "<leader>zo", "zR", { desc = "[Z] [O]pen all folds" })

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
vim.keymap.set("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Show line [D]iagnostics" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Check for external file changes and reload the buffer automatically.
-- `autoread` only reloads when Neovim notices a change; these events make it
-- check at useful moments (regaining focus, entering a buffer, idle cursor),
-- so edits made by other tools/agents show up without manually reopening.
vim.api.nvim_create_autocmd(
	{ "FocusGained", "BufEnter", "WinEnter", "CursorHold", "CursorHoldI", "TermClose", "TermLeave" },
	{
		desc = "Reload buffer if the file changed on disk",
		group = vim.api.nvim_create_augroup("auto-checktime", { clear = true }),
		callback = function()
			if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
				vim.cmd("checktime")
			end
		end,
	}
)

-- Notify when a file is reloaded due to an external change.
vim.api.nvim_create_autocmd("FileChangedShellPost", {
	desc = "Notify when a file was changed on disk and reloaded",
	group = vim.api.nvim_create_augroup("auto-checktime-notify", { clear = true }),
	callback = function()
		vim.notify("File changed on disk. Buffer reloaded.", vim.log.levels.WARN)
	end,
})

vim.api.nvim_create_autocmd("BufNewFile", {
	desc = "Add the package declaration to new Kotlin files",
	group = vim.api.nvim_create_augroup("kotlin-package", { clear = true }),
	pattern = "*.kt",
	callback = function(args)
		local directory = vim.fs.dirname(vim.api.nvim_buf_get_name(args.buf))
		-- Android projects keep Kotlin sources under src/<set>/java/.
		local package_path = directory
			and (directory:match("/src/[^/]+/kotlin/(.+)$") or directory:match("/src/[^/]+/java/(.+)$"))
		if not package_path then
			return
		end

		local package_name = package_path:gsub("/", ".")
		vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, { "package " .. package_name, "", "" })
		vim.api.nvim_win_set_cursor(0, { 3, 0 })
	end,
})

-- Ensure Terraform files always get the `terraform` filetype, even when blank.
--
-- Neovim's built-in detection for the ambiguous `.tf` extension is
-- content-based: an existing file with HCL in it resolves to `terraform`, but
-- a brand-new *empty* `.tf` buffer falls back to the `tf` filetype. Because
-- terraform-ls and the treesitter parser are registered for `terraform` (not
-- `tf`), new files got no LSP or highlighting until you typed something and
-- saved (which re-ran content-based detection). Mapping the extension
-- explicitly makes even blank `.tf` files resolve to `terraform` right away.
vim.filetype.add({
	extension = {
		tf = "terraform",
		tfvars = "terraform-vars",
	},
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require("lazy").setup({
	-- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
	"NMAC427/guess-indent.nvim", -- Detect tabstop and shiftwidth automatically

	-- NOTE: Plugins can also be added by using a table,
	-- with the first argument being the link and the following
	-- keys can be used to configure plugin behavior/loading/etc.
	--
	-- Use `opts = {}` to automatically pass options to a plugin's `setup()` function, forcing the plugin to be loaded.
	--

	-- Alternatively, use `config = function() ... end` for full control over the configuration.
	-- If you prefer to call `setup` explicitly, use:
	--    {
	--        'lewis6991/gitsigns.nvim',
	--        config = function()
	--            require('gitsigns').setup({
	--                -- Your gitsigns configuration here
	--            })
	--        end,
	--    }
	--
	-- Here is a more advanced example where we pass configuration
	-- options to `gitsigns.nvim`.
	--
	-- See `:help gitsigns` to understand what the configuration keys do
	{ -- Adds git related signs to the gutter, as well as utilities for managing changes
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		},
	},

	-- NOTE: Plugins can also be configured to run Lua code when they are loaded.
	--
	-- This is often very useful to both group configuration, as well as handle
	-- lazy loading plugins that don't need to be loaded immediately at startup.
	--
	-- For example, in the following configuration, we use:
	--  event = 'VimEnter'
	--
	-- which loads which-key before all the UI elements are loaded. Events can be
	-- normal autocommands events (`:help autocmd-events`).
	--
	-- Then, because we use the `opts` key (recommended), the configuration runs
	-- after the plugin has been loaded as `require(MODULE).setup(opts)`.

	{ -- Useful plugin to show you pending keybinds.
		"folke/which-key.nvim",
		event = "VimEnter", -- Sets the loading event to 'VimEnter'
		opts = {
			-- delay between pressing a key and opening which-key (milliseconds)
			-- this setting is independent of vim.o.timeoutlen
			delay = 0,
			icons = {
				-- set icon mappings to true if you have a Nerd Font
				mappings = vim.g.have_nerd_font,
				-- If you are using a Nerd Font: set icons.keys to an empty table which will use the
				-- default which-key.nvim defined Nerd Font icons, otherwise define a string table
				keys = vim.g.have_nerd_font and {} or {
					Up = "<Up> ",
					Down = "<Down> ",
					Left = "<Left> ",
					Right = "<Right> ",
					C = "<C-…> ",
					M = "<M-…> ",
					D = "<D-…> ",
					S = "<S-…> ",
					CR = "<CR> ",
					Esc = "<Esc> ",
					ScrollWheelDown = "<ScrollWheelDown> ",
					ScrollWheelUp = "<ScrollWheelUp> ",
					NL = "<NL> ",
					BS = "<BS> ",
					Space = "<Space> ",
					Tab = "<Tab> ",
					F1 = "<F1>",
					F2 = "<F2>",
					F3 = "<F3>",
					F4 = "<F4>",
					F5 = "<F5>",
					F6 = "<F6>",
					F7 = "<F7>",
					F8 = "<F8>",
					F9 = "<F9>",
					F10 = "<F10>",
					F11 = "<F11>",
					F12 = "<F12>",
				},
			},

			-- Document existing key chains
			spec = {
				{ "<leader>s", group = "[S]earch" },
				{ "<leader>t", group = "[T]oggle" },
				{ "<leader>z", group = "[Z] Fold" },
				{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } },
				{ "<leader>r", group = "[R]est (http)" },
				{ "<leader>g", group = "[G]oto / Git" },
				{ "<leader>c", group = "[C]ode", mode = { "n", "x" } },
				{ "<leader>f", group = "[F]ind" },
				{ "<leader>k", group = "[K]otlin" },
			},
		},
	},

	-- NOTE: Plugins can specify dependencies.
	--
	-- The dependencies are proper plugin specifications as well - anything
	-- you do for a plugin at the top level, you can do for a dependency.
	--
	-- Use the `dependencies` key to specify the dependencies of a particular plugin

	{ -- Fuzzy Finder (files, lsp, etc)
		"nvim-telescope/telescope.nvim",
		event = "VimEnter",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ -- If encountering errors, see telescope-fzf-native README for installation instructions
				"nvim-telescope/telescope-fzf-native.nvim",

				-- `build` is used to run some command when the plugin is installed/updated.
				-- This is only run then, not every time Neovim starts up.
				build = "make",

				-- `cond` is a condition used to determine whether this plugin should be
				-- installed and loaded.
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
			{ "nvim-telescope/telescope-ui-select.nvim" },

			-- Useful for getting pretty icons, but requires a Nerd Font.
			{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
		},
		config = function()
			-- Telescope is a fuzzy finder that comes with a lot of different things that
			-- it can fuzzy find! It's more than just a "file finder", it can search
			-- many different aspects of Neovim, your workspace, LSP, and more!
			--
			-- The easiest way to use Telescope, is to start by doing something like:
			--  :Telescope help_tags
			--
			-- After running this command, a window will open up and you're able to
			-- type in the prompt window. You'll see a list of `help_tags` options and
			-- a corresponding preview of the help.
			--
			-- Two important keymaps to use while in Telescope are:
			--  - Insert mode: <c-/>
			--  - Normal mode: ?
			--
			-- This opens a window that shows you all of the keymaps for the current
			-- Telescope picker. This is really useful to discover what Telescope can
			-- do as well as how to actually do it!

			-- [[ Configure Telescope ]]
			-- See `:help telescope` and `:help telescope.setup()`
			require("telescope").setup({
				-- You can put your default mappings / updates / etc. in here
				--  All the info you're looking for is in `:help telescope.setup()`
				defaults = {
					-- Hide noisy, high-volume directories from ALL pickers.
					-- (Lua patterns, matched against the file path.)
					file_ignore_patterns = {
						"%.git[/\\]",
						"node_modules[/\\]",
						"%.venv[/\\]",
						"__pycache__[/\\]",
						"%.next[/\\]",
						"dist[/\\]",
						"build[/\\]",
						"target[/\\]",
					},
				},
				pickers = {
					-- Show dotfiles (.env) and git-ignored files (e.g. AGENT.md);
					-- the bloat above is still filtered out.
					find_files = {
						hidden = true,
						no_ignore = true,
					},
				},
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown(),
					},
				},
			})

			-- Enable Telescope extensions if they are installed
			pcall(require("telescope").load_extension, "fzf")
			pcall(require("telescope").load_extension, "ui-select")

			-- See `:help telescope.builtin`
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "[F]ind [H]elp" })
			vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "[F]ind [K]eymaps" })
			vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "[F] Find existing buffers" })
			vim.keymap.set("n", "<leader>fs", builtin.builtin, { desc = "[F]ind [S]elect Telescope" })
			vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = "[F]ind current [W]ord" })
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "[F]ind by [G]rep" })
			vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "[F]ind [D]iagnostics" })
			vim.keymap.set("n", "<leader>fr", builtin.resume, { desc = "[F]ind [R]esume" })
			vim.keymap.set("n", "<leader>f.", builtin.oldfiles, { desc = '[F]ind Recent Files ("." for repeat)' })
			vim.keymap.set("n", "<leader><leader>", builtin.find_files, { desc = "[F]ind [F]iles" })

			-- Slightly advanced example of overriding default behavior and theme
			vim.keymap.set("n", "<leader>/", function()
				-- You can pass additional configuration to Telescope to change the theme, layout, etc.
				builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
					winblend = 10,
					previewer = false,
				}))
			end, { desc = "[/] Fuzzily search in current buffer" })

			-- It's also possible to pass additional configuration options.
			--  See `:help telescope.builtin.live_grep()` for information about particular keys
			vim.keymap.set("n", "<leader>s/", function()
				builtin.live_grep({
					grep_open_files = true,
					prompt_title = "Live Grep in Open Files",
				})
			end, { desc = "[S]earch [/] in Open Files" })

			-- Shortcut for searching your Neovim configuration files
			vim.keymap.set("n", "<leader>fn", function()
				builtin.find_files({ cwd = vim.fn.stdpath("config") })
			end, { desc = "[F]ind [N]eovim files" })
		end,
	},

	-- LSP Plugins
	{
		-- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
		-- used for completion, annotations and signatures of Neovim apis
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		-- Main LSP Configuration
		"neovim/nvim-lspconfig",
		dependencies = {
			-- Automatically install LSPs and related tools to stdpath for Neovim
			-- Mason must be loaded before its dependents so we need to set it up here.
			-- NOTE: `opts = {}` is the same as calling `require('mason').setup({})`
			{ "mason-org/mason.nvim", opts = {} },
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",

			-- Useful status updates for LSP.
			{ "j-hui/fidget.nvim", opts = {} },

			-- Allows extra capabilities provided by blink.cmp
			"saghen/blink.cmp",
		},
		config = function()
			-- Brief aside: **What is LSP?**
			--
			-- LSP is an initialism you've probably heard, but might not understand what it is.
			--
			-- LSP stands for Language Server Protocol. It's a protocol that helps editors
			-- and language tooling communicate in a standardized fashion.
			--
			-- In general, you have a "server" which is some tool built to understand a particular
			-- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
			-- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
			-- processes that communicate with some "client" - in this case, Neovim!
			--
			-- LSP provides Neovim with features like:
			--  - Go to definition
			--  - Find references
			--  - Autocompletion
			--  - Symbol Search
			--  - and more!
			--
			-- Thus, Language Servers are external tools that must be installed separately from
			-- Neovim. This is where `mason` and related plugins come into play.
			--
			-- If you're wondering about lsp vs treesitter, you can check out the wonderfully
			-- and elegantly composed help section, `:help lsp-vs-treesitter`

			--  This function gets run when an LSP attaches to a particular buffer.
			--    That is to say, every time a new file is opened that is associated with
			--    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
			--    function will be executed to configure the current buffer
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
				callback = function(event)
					-- NOTE: Remember that Lua is a real programming language, and as such it is possible
					-- to define small helper and utility functions so you don't have to repeat yourself.
					--
					-- In this case, we create a function that lets us more easily define mappings specific
					-- for LSP related items. It sets the mode, buffer and description for us each time.
					local map = function(keys, func, desc, mode)
						mode = mode or "n"
						vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
					end

					-- Rename the variable under your cursor.
					--  Most Language Servers support renaming across files, etc.
					map("<leader>cr", vim.lsp.buf.rename, "[Code] action [R]ename")

					-- Restart the language server(s) attached to this buffer.
					map("<leader>cl", "<cmd>LspRestart<cr>", "[C]ode [L]sp Restart")

					-- Execute a code action, usually your cursor needs to be on top of an error
					-- or a suggestion from your LSP for this to activate.
					map("<leader>ca", vim.lsp.buf.code_action, "Goto [C]ode [A]ction", { "n", "x" })

					-- Find references for the word under your cursor.
					map("<leader>gr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")

					-- Jump to the implementation of the word under your cursor.
					--  Useful when your language has ways of declaring types without an actual implementation.
					map("<leader>gi", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")

					map("<leader>gI", function()
						local symbol = vim.fn.expand("<cword>")
						for line_number, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, -1, false)) do
							local import_path, alias = line:match("^%s*import%s+([%w_%.]+)%s+as%s+([%w_]+)%s*$")
							import_path = import_path or line:match("^%s*import%s+([%w_%.]+)%s*$")
							local imported_name = alias or (import_path and import_path:match("([%w_]+)$"))
							if imported_name == symbol then
								vim.cmd("normal! m'")
								vim.api.nvim_win_set_cursor(0, { line_number, 0 })
								vim.cmd("normal! ^")
								return
							end
						end
						vim.notify("No import found for " .. symbol, vim.log.levels.INFO)
					end, "[G]oto [I]mport")

					-- Jump to the definition of the word under your cursor.
					--  This is where a variable was first declared, or where a function is defined, etc.
					--  To jump back, press <C-t>.
					map("<leader>gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")

					-- WARN: This is not Goto Definition, this is Goto Declaration.
					--  For example, in C this would take you to the header.
					map("<leader>gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

					-- Fuzzy find all the symbols in your current document.
					--  Symbols are things like variables, functions, types, etc.
					map("<leader>fa", function()
						require("telescope.builtin").lsp_document_symbols({
							sorter = require("telescope.config").values.generic_sorter({}),
						})
					end, "[F]ind [A]ll Document Symbols")

					-- Fuzzy find all the symbols in your current workspace.
					--  Similar to document symbols, except searches over your entire project.
					map(
						"<leader>fW",
						require("telescope.builtin").lsp_dynamic_workspace_symbols,
						"[F]ind [W]orkspace Symbols"
					)

					-- Jump to the type of the word under your cursor.
					--  Useful when you're not sure what type a variable is and you want to see
					--  the definition of its *type*, not where it was *defined*.
					map("<leader>gt", require("telescope.builtin").lsp_type_definitions, "[G]oto [T]ype Definition")

					-- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
					---@param client vim.lsp.Client
					---@param method vim.lsp.protocol.Method
					---@param bufnr? integer some lsp support methods only in specific files
					---@return boolean
					local function client_supports_method(client, method, bufnr)
						if vim.fn.has("nvim-0.11") == 1 then
							return client:supports_method(method, bufnr)
						else
							return client.supports_method(method, { bufnr = bufnr })
						end
					end

					-- The following two autocommands are used to highlight references of the
					-- word under your cursor when your cursor rests there for a little while.
					--    See `:help CursorHold` for information about when this is executed
					--
					-- When you move your cursor, the highlights will be cleared (the second autocommand).
					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if
						client
						and client_supports_method(
							client,
							vim.lsp.protocol.Methods.textDocument_documentHighlight,
							event.buf
						)
					then
						local highlight_augroup =
							vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })
						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.document_highlight,
						})

						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.clear_references,
						})

						vim.api.nvim_create_autocmd("LspDetach", {
							group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
							callback = function(event2)
								vim.lsp.buf.clear_references()
								vim.api.nvim_clear_autocmds({ group = "kickstart-lsp-highlight", buffer = event2.buf })
							end,
						})
					end

					-- The following code creates a keymap to toggle inlay hints in your
					-- code, if the language server you are using supports them
					--
					-- This may be unwanted, since they displace some of your code
					if
						client
						and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf)
					then
						map("<leader>th", function()
							vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
						end, "[T]oggle Inlay [H]ints")
					end

					-- Pull diagnostics (LSP 3.17 `textDocument/diagnostic`).
					-- Some servers -- notably the JetBrains Kotlin LSP
					-- (`intellij-server`) -- only support the *pull* diagnostic
					-- model and never send `textDocument/publishDiagnostics`. On
					-- Neovim 0.11 the built-in pull loop isn't kicked off until an
					-- edit event fires, so a freshly opened buffer shows nothing
					-- until you type or save. We request one pull on attach (and on
					-- BufEnter) and let Neovim's own `textDocument/diagnostic`
					-- handler convert and display the results.
					if
						client
						and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_diagnostic, event.buf)
					then
						local method = vim.lsp.protocol.Methods.textDocument_diagnostic
						local function pull()
							if not vim.api.nvim_buf_is_valid(event.buf) then
								return
							end
							client:request(method, {
								textDocument = vim.lsp.util.make_text_document_params(event.buf),
							}, vim.lsp.handlers[method], event.buf)
						end
						-- Defer the initial pull so it runs after the server has
						-- finished `initialize`/`didOpen`; an immediate request on
						-- attach can race ahead of indexing and return nothing.
						vim.defer_fn(pull, 500)
						vim.api.nvim_create_autocmd("BufEnter", {
							buffer = event.buf,
							group = vim.api.nvim_create_augroup("kickstart-lsp-pull-diagnostics", { clear = false }),
							callback = pull,
						})
					end
				end,
			})

			-- Diagnostic Config
			-- See :help vim.diagnostic.Opts
			vim.diagnostic.config({
				severity_sort = true,
				float = { border = "rounded", source = "if_many" },
				underline = { severity = vim.diagnostic.severity.ERROR },
				signs = vim.g.have_nerd_font and {
					text = {
						[vim.diagnostic.severity.ERROR] = "󰅚 ",
						[vim.diagnostic.severity.WARN] = "󰀪 ",
						[vim.diagnostic.severity.INFO] = "󰋽 ",
						[vim.diagnostic.severity.HINT] = "󰌶 ",
					},
				} or {},
				virtual_text = {
					source = "if_many",
					spacing = 2,
					format = function(diagnostic)
						local diagnostic_message = {
							[vim.diagnostic.severity.ERROR] = diagnostic.message,
							[vim.diagnostic.severity.WARN] = diagnostic.message,
							[vim.diagnostic.severity.INFO] = diagnostic.message,
							[vim.diagnostic.severity.HINT] = diagnostic.message,
						}
						return diagnostic_message[diagnostic.severity]
					end,
				},
			})

			-- Cap LSP logging at ERROR. The pre-alpha JetBrains Kotlin server
			-- (`intellij-server`) writes a flood of stderr -- progress dots, JVM
			-- warnings, stack traces -- which lands in lsp.log at the default
			-- WARN level and can grow the file to hundreds of MB.
			vim.lsp.set_log_level("ERROR")

			-- LSP servers and clients are able to communicate to each other what features they support.
			--  By default, Neovim doesn't support everything that is in the LSP specification.
			--  When you add blink.cmp, luasnip, etc. Neovim now has *more* capabilities.
			--  So, we create new capabilities with blink.cmp, and then broadcast that to the servers.
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			-- Enable the following language servers
			--  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
			--
			--  Add any additional override configuration in the following tables. Available keys are:
			--  - cmd (table): Override the default command used to start the server
			--  - filetypes (table): Override the default list of associated filetypes for the server
			--  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
			--  - settings (table): Override the default settings passed when initializing the server.
			--        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
			local servers = {
				-- clangd = {},
				gopls = {},
				basedpyright = {},
				bicep = {},
				-- rust_analyzer = {},
				-- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
				--
				-- Some languages (like typescript) have entire language plugins that can be useful:
				--    https://github.com/pmizio/typescript-tools.nvim
				--
				-- But for many setups, the LSP (`ts_ls`) will work just fine
				ts_ls = {},
				svelte = {},
				tailwindcss = {},
				terraformls = {},

				-- Kotlin LSP (JetBrains official, based on IntelliJ IDEA) is
				-- enabled separately below via vim.lsp.enable(), because it ships
				-- as a new-style `lsp/kotlin_lsp.lua` config and has no old-style
				-- `lspconfig.configs` module for the mason-lspconfig handler to
				-- call setup() on. Leaving it in this table would silently no-op.
				--

				lua_ls = {
					-- cmd = { ... },
					-- filetypes = { ... },
					-- capabilities = {},
					settings = {
						Lua = {
							completion = {
								callSnippet = "Replace",
							},
							-- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
							-- diagnostics = { disable = { 'missing-fields' } },
						},
					},
				},
			}

			-- Ensure the servers and tools above are installed
			--
			-- To check the current status of installed tools and/or manually install
			-- other tools, you can run
			--    :Mason
			--
			-- You can press `g?` for help in this menu.
			--
			-- `mason` had to be setup earlier: to configure its options see the
			-- `dependencies` table for `nvim-lspconfig` above.
			--
			-- You can add other tools here that you want Mason to install
			-- for you, so that they are available from within Neovim.
			local ensure_installed = vim.tbl_keys(servers or {})
			vim.list_extend(ensure_installed, {
				"stylua", -- Used to format Lua code
				"crlfmt", -- Go code formatter
				"ruff", -- Linter for Python
				"black", -- Formatter for Python
				"prettier", -- Formatter for various web related filetypes
				"ktlint", -- Linter/formatter for Kotlin
			})
			require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

			require("mason-lspconfig").setup({
				ensure_installed = {}, -- explicitly set to an empty table (Kickstart populates installs via mason-tool-installer)
				automatic_installation = false,
				handlers = {
					function(server_name)
						local server = servers[server_name] or {}
						-- This handles overriding only values explicitly passed
						-- by the server configuration above. Useful when disabling
						-- certain features of an LSP (for example, turning off formatting for ts_ls)
						server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})
						require("lspconfig")[server_name].setup(server)
					end,
				},
			})

			-- Kotlin LSP (JetBrains `intellij-server`, installed via Mason as
			-- `kotlin-lsp`) uses the new-style vim.lsp.config API shipped by
			-- nvim-lspconfig as `lsp/kotlin_lsp.lua`. It is not wired through the
			-- mason-lspconfig handler above (which relies on the legacy
			-- `lspconfig.configs.*` modules that kotlin_lsp does not have), so we
			-- attach our blink.cmp capabilities and enable it directly here.
			--
			-- WORKAROUND: kotlin_lsp sends a stale `textDocument.version` in the
			-- `documentChanges` of rename (and other) workspace edits. Neovim's
			-- `apply_text_edits` compares that version against the buffer's tracked
			-- version and aborts with "Buffer N newer than edits" when the edit's
			-- version looks older. Stripping the version makes Neovim skip the
			-- check and apply the edit. Scoped to kotlin_lsp via a client handler.
			local function strip_workspace_edit_versions(workspace_edit)
				if workspace_edit and workspace_edit.documentChanges then
					for _, change in ipairs(workspace_edit.documentChanges) do
						if change.textDocument then
							change.textDocument.version = nil
						end
					end
				end
				return workspace_edit
			end

			vim.lsp.config("kotlin_lsp", {
				capabilities = capabilities,
				handlers = {
					["textDocument/rename"] = function(err, result, ctx, config)
						strip_workspace_edit_versions(result)
						return vim.lsp.handlers["textDocument/rename"](err, result, ctx, config)
					end,
				},
			})

			-- WORKAROUND (Kotlin/kotlin-lsp#271): JetBrains ships intellij-server
			-- as time-limited EAP builds, and the version Mason installs from the
			-- GitHub releases is regularly past its hardcoded expiry ("This build
			-- of intellij-server has expired"), so the server exits immediately.
			-- The VS Code Marketplace extension (JetBrains.kotlin-server) ships a
			-- newer, non-expired build. We extract its bundled `intellij-server`
			-- to ~/.local/share/kotlin-lsp/server and prefer it over Mason's copy.
			--
			-- To refresh when it expires again: download the latest platform vsix
			-- (e.g. darwin-arm64) and re-extract, e.g.
			--   url="https://marketplace.visualstudio.com/_apis/public/gallery/publishers/JetBrains/vsextensions/kotlin-server/<VERSION>/vspackage?targetPlatform=darwin-arm64"
			--   curl -sL "$url" | gunzip > ext.vsix && unzip -oq ext.vsix -d ext
			--   rm -rf ~/.local/share/kotlin-lsp/server
			--   cp -R ext/extension/server ~/.local/share/kotlin-lsp/server
			-- (list versions via the Marketplace extensionquery API).
			-- After re-extracting, raise -Xmx in
			-- ~/.local/share/kotlin-lsp/server/bin/intellij-server.vmoptions
			-- (ships as 2048m, which is too small for large multi-module
			-- Gradle/Android projects; 8g is used here).
			local marketplace_server = vim.fn.expand("~/.local/share/kotlin-lsp/server/bin/intellij-server")
			if vim.fn.executable(marketplace_server) == 1 then
				vim.lsp.config("kotlin_lsp", { cmd = { marketplace_server, "--stdio" } })
			end

			vim.lsp.enable("kotlin_lsp")
		end,
	},

	{ -- Autoformat
		"stevearc/conform.nvim",
		event = { "BufReadPre", "BufNewFile" },
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "",
				desc = "[C]ode [F]ormat buffer",
			},
		},
		config = function()
			local conform = require("conform")

			conform.setup({
				formatters_by_ft = {
					javascript = { "prettier" },
					typescript = { "prettier" },
					javascriptreact = { "prettier" },
					typescriptreact = { "prettier" },
					svelte = { "prettier" },
					css = { "prettier" },
					html = { "prettier" },
					json = { "prettier" },
					yaml = { "prettier_yaml" },
					markdown = { "prettier" },
					graphql = { "prettier" },
					liquid = { "prettier" },
					lua = { "stylua" },
					python = { "ruff", "black" },
					-- The dnb/savings server-side codebase has no ktlint/spotless
					-- config; it formats with IntelliJ IDEA's default formatter.
					-- The JetBrains `kotlin_lsp` server IS that same IntelliJ
					-- engine, so LSP formatting matches the codebase exactly.
					--
					-- format_on_save below uses lsp_format = "prefer" for kotlin:
					-- format via kotlin_lsp when a client is attached, otherwise
					-- fall back to this ktlint entry. ktlint is a linter, so even
					-- in `intellij_idea` style it applies some rewrites IntelliJ
					-- won't (e.g. block -> expression body); it's only the
					-- stopgap for when the LSP isn't available.
					kotlin = { "ktlint" },
					terraform = { "terraform_fmt" },
					["terraform-vars"] = { "terraform_fmt" },
				},
				formatters = {
					-- Only run prettier on YAML when the project has a prettier
					-- config (.prettierrc*, prettier.config.*, or a "prettier" key
					-- in package.json). Prettier always indents sequences under
					-- their parent key, which rewrites every file in repos like
					-- dnb/savings server-side that have no YAML formatter and mix
					-- both indentation styles. Without a config, YAML is left as-is.
					prettier_yaml = {
						inherit = "prettier",
						require_cwd = true,
					},
					-- ktlint 1.8 removed the `--code-style` flag, so the IntelliJ
					-- style is supplied via a default .editorconfig passed with
					-- `--editorconfig` (used only for properties the project's own
					-- .editorconfig doesn't set). `--stdin-path` gives ktlint the
					-- buffer's real path so it still discovers the repo's
					-- .editorconfig (indent size, import layout).
					ktlint = {
						-- ktlint exits 1 when unfixable lint violations remain
						-- (e.g. standard:filename) even though it still wrote the
						-- correctly formatted code to stdout. Treat 1 as success so
						-- conform applies the formatting instead of discarding it.
						exit_codes = { 0, 1 },
						prepend_args = function(_, ctx)
							return {
								"--stdin-path=" .. ctx.filename,
								"--editorconfig=" .. vim.fn.stdpath("config") .. "/ktlint-default.editorconfig",
							}
						end,
					},
				},
				format_on_save = function(bufnr)
					-- :FormatDisable (global) / :FormatDisable! (this buffer)
					-- turns this off, e.g. to edit a legacy file without
					-- reformatting unrelated lines. :FormatEnable undoes it.
					if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
						return
					end
					-- Kotlin: prefer the IntelliJ-based kotlin_lsp, fall back to
					-- ktlint. Everything else keeps the previous behavior (run the
					-- configured formatter, else the LSP formatter).
					if vim.bo[bufnr].filetype == "kotlin" then
						return { timeout_ms = 3000, async = false, lsp_format = "prefer" }
					end
					-- YAML: never fall back to LSP formatting (yamlls also
					-- formats via prettier), see prettier_yaml above.
					if vim.bo[bufnr].filetype == "yaml" then
						return { timeout_ms = 3000, async = false, lsp_format = "never" }
					end
					return { timeout_ms = 3000, async = false, lsp_format = "fallback" }
				end,
			})

			vim.api.nvim_create_user_command("FormatDisable", function(args)
				if args.bang then
					vim.b.disable_autoformat = true
				else
					vim.g.disable_autoformat = true
				end
			end, { desc = "Disable format on save (! = this buffer only)", bang = true })

			vim.api.nvim_create_user_command("FormatEnable", function()
				vim.b.disable_autoformat = false
				vim.g.disable_autoformat = false
			end, { desc = "Re-enable format on save" })
		end,
		-- opts = {
		-- 	notify_on_error = false,
		-- 	format_on_save = function(bufnr)
		-- 		-- Disable "format_on_save lsp_fallback" for languages that don't
		-- 		-- have a well standardized coding style. You can add additional
		-- 		-- languages here or re-enable it for the disabled ones.
		-- 		local disable_filetypes = { c = true, cpp = true }
		-- 		if disable_filetypes[vim.bo[bufnr].filetype] then
		-- 			return nil
		-- 		else
		-- 			return {
		-- 				timeout_ms = 500,
		-- 				lsp_format = "fallback",
		-- 			}
		-- 		end
		-- 	end,
		-- 	formatters_by_ft = {
		-- 		lua = { "stylua" },
		-- 		-- Conform can also run multiple formatters sequentially
		-- 		python = { "ruff", "black", stop_after_first = true },
		-- 		--
		-- 		-- You can use 'stop_after_first' to run the first available formatter from the list
		-- 		javascript = { "prettierd", "prettier", stop_after_first = true },
		-- 	},
		-- },
	},

	{ -- Autocompletion
		"saghen/blink.cmp",
		event = "VimEnter",
		version = "1.*",
		dependencies = {
			-- Snippet Engine
			{
				"L3MON4D3/LuaSnip",
				version = "2.*",
				build = (function()
					-- Build Step is needed for regex support in snippets.
					-- This step is not supported in many windows environments.
					-- Remove the below condition to re-enable on windows.
					if vim.fn.has("win32") == 1 or vim.fn.executable("make") == 0 then
						return
					end
					return "make install_jsregexp"
				end)(),
				dependencies = {
					-- `friendly-snippets` contains a variety of premade snippets.
					--    See the README about individual language/framework/plugin snippets:
					--    https://github.com/rafamadriz/friendly-snippets
					-- {
					--   'rafamadriz/friendly-snippets',
					--   config = function()
					--     require('luasnip.loaders.from_vscode').lazy_load()
					--   end,
					-- },
				},
				opts = {},
			},
			"folke/lazydev.nvim",
		},
		--- @module 'blink.cmp'
		--- @type blink.cmp.Config
		opts = {
			keymap = {
				-- 'default' (recommended) for mappings similar to built-in completions
				--   <c-y> to accept ([y]es) the completion.
				--    This will auto-import if your LSP supports it.
				--    This will expand snippets if the LSP sent a snippet.
				-- 'super-tab' for tab to accept
				-- 'enter' for enter to accept
				-- 'none' for no mappings
				--
				-- For an understanding of why the 'default' preset is recommended,
				-- you will need to read `:help ins-completion`
				--
				-- No, but seriously. Please read `:help ins-completion`, it is really good!
				--
				-- All presets have the following mappings:
				-- <tab>/<s-tab>: move to right/left of your snippet expansion
				-- <c-space>: Open menu or open docs if already open
				-- <c-n>/<c-p> or <up>/<down>: Select next/previous item
				-- <c-e>: Hide menu
				-- <c-k>: Toggle signature help
				--
				-- See :h blink-cmp-config-keymap for defining your own keymap
				preset = "none",

				-- Completion navigation
				["<C-j>"] = { "select_next", "fallback" },
				["<C-k>"] = { "select_prev", "fallback" },

				-- Accept completion
				["<C-y>"] = { "accept", "fallback" },

				-- Optional but recommended:
				["<C-e>"] = { "cancel", "fallback" }, -- close menu
				["<C-Space>"] = { "show", "fallback" }, -- open completion manually

				-- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
				--    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
			},

			appearance = {
				-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
				-- Adjusts spacing to ensure icons are aligned
				nerd_font_variant = "mono",
			},

		completion = {
			-- By default, you may press `<c-space>` to show the documentation.
			-- Optionally, set `auto_show = true` to show the documentation after a delay.
			documentation = { auto_show = false, auto_show_delay_ms = 500 },
		},

			sources = {
				default = { "lsp", "path", "snippets", "lazydev" },
				providers = {
					lazydev = { module = "lazydev.integrations.blink", score_offset = 100 },
				},
			},

			snippets = { preset = "luasnip" },

			-- Blink.cmp includes an optional, recommended rust fuzzy matcher,
			-- which automatically downloads a prebuilt binary when enabled.
			--
			-- By default, we use the Lua implementation instead, but you may enable
			-- the rust implementation via `'prefer_rust_with_warning'`
			--
			-- See :h blink-cmp-config-fuzzy for more information
			fuzzy = { implementation = "lua" },

			-- Shows a signature help window while you type arguments for a function
			signature = { enabled = true },
		},
	},

	{
		"uhs-robert/oasis.nvim",
		priority = 1000, -- Make sure to load this before all the other start plugins.
		config = function()
			require("oasis").setup({
				style = "twilight",
				transparent = true,
				styles = {
					italic = false,
				},
			})

			vim.cmd.colorscheme("oasis")

			local transparent_groups = {
				"Normal",
				"NormalNC",
				"NormalFloat",
				"FloatBorder",
				"SignColumn",
				"LineNr",
				"CursorLineNr",
				"EndOfBuffer",
				"StatusLine",
				"StatusLineNC",
				"NvimTreeNormal",
				"NvimTreeNormalNC",
				"NvimTreeEndOfBuffer",
				"NvimTreeWinSeparator",
				"NvimTreeStatusLine",
				"NvimTreeStatusLineNC",
				"NvimTreeCursorLine",
			}

			for _, group in ipairs(transparent_groups) do
				local ok, highlight = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
				if not ok then
					highlight = {}
				end
				highlight.bg = nil
				highlight.ctermbg = nil
				vim.api.nvim_set_hl(0, group, highlight)
			end
		end,
	},

	-- Highlight todo, notes, etc in comments
	{
		"folke/todo-comments.nvim",
		event = "VimEnter",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false },
	},

	{ -- Collection of various small independent plugins/modules
		"echasnovski/mini.nvim",
		config = function()
			-- Better Around/Inside textobjects
			--
			-- Examples:
			--  - va)  - [V]isually select [A]round [)]paren
			--  - yinq - [Y]ank [I]nside [N]ext [Q]uote
			--  - ci'  - [C]hange [I]nside [']quote
			require("mini.ai").setup({ n_lines = 500 })

			-- Add/delete/replace surroundings (brackets, quotes, etc.)
			--
			-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
			-- - sd'   - [S]urround [D]elete [']quotes
			-- - sr)'  - [S]urround [R]eplace [)] [']
			require("mini.surround").setup()

			-- Simple and easy statusline.
			--  You could remove this setup call if you don't like it,
			--  and try some other statusline plugin
			local statusline = require("mini.statusline")
			-- set use_icons to true if you have a Nerd Font
			statusline.setup({ use_icons = vim.g.have_nerd_font })

			-- You can configure sections in the statusline by overriding their
			-- default behavior. For example, here we set the section for
			-- cursor location to LINE:COLUMN
			---@diagnostic disable-next-line: duplicate-set-field
			statusline.section_location = function()
				return "%2l:%-2v"
			end

			-- ... and there is more!
			--  Check out: https://github.com/echasnovski/mini.nvim
		end,
	},
	{ -- Highlight, edit, and navigate code
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		lazy = false,
		build = ":TSUpdate",
		-- [[ Configure Treesitter ]] See `:help nvim-treesitter`
		config = function()
			---@diagnostic disable-next-line: missing-fields
			require("nvim-treesitter.configs").setup({
				ensure_installed = {
					"bash",
					"bicep",
					"c",
					"css",
					"dockerfile",
					"diff",
					"hcl",
					"html",
					"http",
					"java",
					"javascript",
					"jinja",
					"kotlin",
					"lua",
					"luadoc",
					"markdown",
					"markdown_inline",
					"prisma",
					"python",
					"query",
					"svelte",
					"terraform",
					"toml",
					"tsx",
					"typescript",
					"vim",
					"vimdoc",
					"xml",
					"yaml",
				},
				highlight = {
					enable = true,
				},
			})

			-- Use the terraform treesitter parser for tfvars files
			vim.treesitter.language.register("terraform", "terraform-vars")
		end,
		-- There are additional nvim-treesitter modules that you can use to interact
		-- with nvim-treesitter. You should go explore a few and see what interests you:
		--
		--    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
		--    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
		--    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
	},

	-- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
	-- init.lua. If you want these files, they are in the repository, so you can just download them and
	-- place them in the correct locations.

	-- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
	--
	--  Here are some example plugins that I've included in the Kickstart repository.
	--  Uncomment any of the lines below to enable them (you will need to restart nvim).
	--
	require("kickstart.plugins.debug"),
	require("kickstart.plugins.indent_line"),
	-- require 'kickstart.plugins.lint',
	require("kickstart.plugins.autopairs"),
	-- require 'kickstart.plugins.neo-tree',
	require("kickstart.plugins.gitsigns"), -- adds gitsigns recommend keymaps

	-- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
	--    This is the easiest way to modularize your config.
	--
	--  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
	{ import = "custom.plugins" },
	--
	-- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
	-- Or use telescope!
	-- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
	-- you can continue same window with `<space>sr` which resumes last telescope search
}, {
	ui = {
		-- If you are using a Nerd Font: set icons to an empty table which will use the
		-- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
		icons = vim.g.have_nerd_font and {} or {
			cmd = "⌘",
			config = "🛠",
			event = "📅",
			ft = "📂",
			init = "⚙",
			keys = "🗝",
			plugin = "🔌",
			runtime = "💻",
			require = "🌙",
			source = "📄",
			start = "🚀",
			task = "📌",
			lazy = "💤 ",
		},
	},
})

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
