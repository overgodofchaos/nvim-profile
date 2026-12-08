return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            -- Advertise blink.cmp completion capabilities to every server
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            -- lua_ls: recognize the Neovim API when editing this very config
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim" } },
                        workspace = {
                            library = { vim.env.VIMRUNTIME },
                            checkThirdParty = false,
                        },
                    },
                },
            })

            -- Inline diagnostic text is OFF by default since 0.11; enable it
            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true, -- errors before warnings
                update_in_insert = true,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(ev)
                    -- Buffer-local map: exists only while an LSP is attached
                    vim.keymap.set(
                        "n",
                        "gd",
                        vim.lsp.buf.definition,
                        { buffer = ev.buf, desc = "Goto definition" }
                    )

                    ---          vim.keymap.set(
                    ---            { "n", "v" },
                    ---            "<leader>ca",
                    ---            vim.lsp.buf.code_action,
                    ---            { buffer = ev.buf, desc = "Code action" }
                    ---          )
                end,
            })

            -- Prefer a project-local binary (.venv) over the global mason one
            local function prefer_local(root, rel, fallback)
                if root then
                    local p = root .. "/" .. rel
                    if vim.fn.executable(p) == 1 then
                        return p
                    end
                end
                return fallback
            end

            vim.lsp.config("ruff", {
                cmd = function(dispatchers, config)
                    local bin = prefer_local(config.root_dir, ".venv/bin/ruff", "ruff")
                    return vim.lsp.rpc.start({ bin, "server" }, dispatchers)
                end,
            })

            vim.lsp.config("pyright", {
                cmd = function(dispatchers, config)
                    local bin = prefer_local(
                        config.root_dir,
                        ".venv/bin/pyright-langserver",
                        "pyright-langserver"
                    )
                    return vim.lsp.rpc.start({ bin, "--stdio" }, dispatchers)
                end,
            })

            vim.lsp.config("yamlls", {
                filetypes = { "yaml", "yaml.gitlab", "yaml.helm-values" },
            })

            vim.filetype.add({
                extension = {
                    j2 = "jinja",
                    jinja = "jinja",
                    jinja2 = "jinja",
                },
                pattern = {
                    [".*docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
                    [".*compose.*%.ya?ml"] = "yaml.docker-compose",
                },
            })
        end,
    },

    { "mason-org/mason.nvim", opts = {} },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
        opts = {
            -- LSP config names; mason-lspconfig maps them to package names
            ensure_installed = {
                "lua_ls",
                "pyright",
                "ruff",
                "docker_language_server",
                "jinja_lsp",
                "bashls",
                "jsonls",
                "yamlls",
                "html",
                "cssls",
                "ts_ls",
                "marksman",
                "taplo",
            },
            -- automatic_enable = true is the default: installed servers get
            -- vim.lsp.enable() automatically, no manual enable calls needed
        },
    },
}
