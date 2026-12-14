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

            -- Prefer binaries from the active venv (or project .venv) over mason's.
            -- Fallback order: $VIRTUAL_ENV/bin -> <cwd>/.venv/bin -> PATH (mason).
            -- Stored on _G so venv-selector's on_venv_select can reuse it.
            local function venv_bin(name)
                local venv = vim.env.VIRTUAL_ENV
                if venv then
                    local p = venv .. "/bin/" .. name
                    if vim.fn.executable(p) == 1 then
                        return p
                    end
                end
                local p = vim.fn.getcwd() .. "/.venv/bin/" .. name
                if vim.fn.executable(p) == 1 then
                    return p
                end
                return name
            end
            _G.venv_bin = venv_bin

            vim.lsp.config("ruff", {
                cmd = { venv_bin("ruff"), "server" },
            })
            vim.lsp.config("pyright", {
                cmd = { venv_bin("pyright-langserver"), "--stdio" },
            })

            -- Auto-activate project venv (.venv) on entering a directory.
            -- Covers uv, plain venv, and poetry projects configured with
            -- virtualenvs.in-project = true. Restarts ruff/pyright with the
            -- new cmd so the project-local binaries take effect immediately.
            local function auto_venv()
                local venv = vim.fn.getcwd() .. "/.venv"
                if vim.fn.isdirectory(venv) == 1 and vim.env.VIRTUAL_ENV ~= venv then
                    vim.env.VIRTUAL_ENV = venv
                    vim.env.PATH = venv .. "/bin:" .. vim.env.PATH
                    vim.lsp.config("ruff", { cmd = { venv .. "/bin/ruff", "server" } })
                    vim.lsp.config("pyright", { cmd = { venv .. "/bin/pyright-langserver", "--stdio" } })
                    for _, c in ipairs(vim.lsp.get_clients()) do
                        if c.name == "ruff" or c.name == "pyright" then
                            c:stop(false)
                        end
                    end
                    vim.schedule(function()
                        vim.lsp.enable({ "ruff", "pyright" })
                    end)
                end
            end

            vim.api.nvim_create_autocmd({ "VimEnter", "DirChanged" }, {
                callback = auto_venv,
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

    {
        "linux-cultist/venv-selector.nvim",
        dependencies = {
            "neovim/nvim-lspconfig",
            { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
            -- "ibhagwan/fzf-lua", "folke/snacks.nvim", "echasnovski/mini.pick"
        },
        lazy = false,
        ft = "python",
        keys = {
            { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv", ft = "python" }, --
        },
        opts = {
            options = {
                notify_user_on_venv_activation = true,
            },
            on_venv_select = function(_)
                -- Recompute cmd with the new VIRTUAL_ENV and restart the servers
                local bin = _G.venv_bin or function(n) return n end
                vim.lsp.config("ruff", { cmd = { bin("ruff"), "server" } })
                vim.lsp.config("pyright", { cmd = { bin("pyright-langserver"), "--stdio" } })
                for _, c in ipairs(vim.lsp.get_clients()) do
                    if c.name == "ruff" or c.name == "pyright" then
                        c:stop(false)
                    end
                end
                vim.schedule(function()
                    vim.lsp.enable({ "ruff", "pyright" })
                end)
            end,
        },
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
