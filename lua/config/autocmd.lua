local set = vim.keymap.set
local n = "n"

local group = vim.api.nvim_create_augroup("LspMappings", {
    clear = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(args)
        local opts = {
            buffer = args.buf,
            silent = true,
        }

        -- LSP navigation
        set(n, "gd", vim.lsp.buf.definition, opts)
        set(n, "K", vim.lsp.buf.hover, opts)
        set(n, "<C-S-K>", vim.lsp.buf.signature_help, opts)
        set(n, "gD", vim.lsp.buf.implementation, opts)
        set(n, "1gD", vim.lsp.buf.type_definition, opts)
        set(n, "gr", vim.lsp.buf.references, opts)
        set(n, "<C-]>", vim.lsp.buf.declaration, opts)

        -- LSP actions
        set(n, "<Leader>re", vim.lsp.buf.rename, opts)
        set(n, "<Leader>ca", vim.lsp.buf.code_action, opts)

        -- Inlay hints
        set(n, "<Leader>ih", function()
            local enabled = vim.lsp.inlay_hint.is_enabled({
                bufnr = args.buf,
            })

            vim.lsp.inlay_hint.enable(not enabled, {
                bufnr = args.buf,
            })
        end, opts)

        -- Diagnostics
        set(n, "<Leader>di", vim.diagnostic.open_float, opts)

        set(n, "<Leader>k", function()
            vim.diagnostic.jump({
                float = true,
                count = -1,
            })
        end, opts)

        set(n, "<Leader>j", function()
            vim.diagnostic.jump({
                float = true,
                count = 1,
            })
        end, opts)
    end,
})
