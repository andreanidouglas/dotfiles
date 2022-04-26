--Set highlight on search
vim.o.hlsearch = false

--Set statusbar
vim.g.lightline = {
        colorscheme = 'onedark',
        active = { left = { { 'mode', 'paste' }, { 'gitbranch', 'readonly', 'filename', 'modified' } } },
        component_function = { gitbranch = 'fugitive#head' },
}

-- Highlight on yank
vim.api.nvim_exec(
[[
        augroup YankHighlight
        autocmd!
        autocmd TextYankPost * silent! lua vim.highlight.on_yank()
        augroup end
]],
false
)

local capabilities = require('cmp_nvim_lsp').update_capabilities(vim.lsp.protocol.make_client_capabilities())
local cmp = require'cmp'

cmp.setup({
        mapping = {
                ["<C-e>"] = cmp.mapping.close(),
                ["<C-d>"] = cmp.mapping.scroll_docs(-4),
                ["<C-f>"] = cmp.mapping.scroll_docs(4),
                ["<C-y>"] = cmp.mapping.confirm {
                        behavior = cmp.ConfirmBehavior.Insert,
                        select = true,
                },
                ["<C-space>"] = cmp.mapping.complete(),
        },

        sources = {
                { name = "nvim_lsp" },
                { name = "path" },
                { name = "luasnip" },
                { name = "buffer", keyword_length = 5 },

        },

        snippet = {
                expand = function(args) 
                        require('luasnip').lsp_expand(args.body)
                end,      
        },

        experimental = {
                native_menu = false
        }
})
-- Setup lspconfig.
-- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
require('lspconfig')['gopls'].setup {
	capabilities = capabilities
}

require('lspconfig')['rust_analyzer'].setup {
	capabilities = capabilities
}

require('lspconfig')['jedi_language_server'].setup {
	capabilities = capabilities
}

require('lspconfig')['clangd'].setup {
	capabilities = capabilities
}


