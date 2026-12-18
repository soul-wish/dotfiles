return {
	-- Main LSP Configuration
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		-- Mason must be on the runtimepath before mason-lspconfig / tool-installer.
		-- `cmd` keeps :Mason available even before the first buffer is opened.
		{ "mason-org/mason.nvim", cmd = { "Mason", "MasonUpdate", "MasonLog" }, opts = {} },
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",

		-- Useful status updates for LSP.
		{ "j-hui/fidget.nvim", opts = {} },
	},
	config = function()
		-- Buffer-local keymaps, set whenever a language server attaches.
		-- Note: reference highlighting is handled by snacks.words.
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
			callback = function(event)
				local map = function(keys, func, desc, mode)
					vim.keymap.set(mode or "n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
				end

				map("grn", vim.lsp.buf.rename, "[R]e[n]ame")
				map("gca", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
				map("gr", vim.lsp.buf.references, "[G]oto [R]eferences")
				map("gi", vim.lsp.buf.implementation, "[G]oto [I]mplementation")
				map("gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
				map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
				map("gt", vim.lsp.buf.type_definition, "[G]oto [T]ype Definition")

				local client = vim.lsp.get_client_by_id(event.data.client_id)
				if client and client:supports_method("textDocument/inlayHint", event.buf) then
					map("<leader>th", function()
						vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
					end, "[T]oggle Inlay [H]ints")
				end
			end,
		})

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
			virtual_text = { source = "if_many", spacing = 2 },
		})

		-- Language servers (lspconfig names). Values are merged into the defaults
		-- shipped in nvim-lspconfig's `lsp/<name>.lua` via vim.lsp.config().
		-- blink.cmp already registers its capabilities through vim.lsp.config("*").
		local servers = {
			vtsls = {},
			svelte = {},
			pyright = {},
			solidity_ls = {},
			lua_ls = {
				settings = {
					Lua = {
						completion = { callSnippet = "Replace" },
					},
				},
			},
		}
		local server_names = vim.tbl_keys(servers)

		for name, config in pairs(servers) do
			vim.lsp.config(name, config)
		end

		-- Installs the servers and enables ONLY the ones listed above
		-- (otherwise every Mason package, e.g. stylua/ruff, gets auto-enabled).
		require("mason-lspconfig").setup({
			ensure_installed = server_names,
			automatic_enable = server_names,
		})

		-- Non-LSP tools (formatters used by conform.nvim)
		require("mason-tool-installer").setup({
			ensure_installed = { "stylua", "prettierd", "eslint_d" },
		})
	end,
}
