return {
  "nvim-treesitter/nvim-treesitter",

  -- IMPORTANT: la version "main" ne supporte pas le lazy-loading
  lazy = false,

  build = ":TSUpdate",

  config = function()
    local ts = require("nvim-treesitter")

    -- Installation / emplacement des parsers + queries
    ts.setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
    })

    -- Installer les parsers dont tu as besoin (équivalent de ensure_installed)
    ts.install({
      "json",
      "javascript",
      "typescript",
      "tsx",
      "yaml",
      "html",
      "css",
      "prisma",
      "markdown",
      "markdown_inline",
      "svelte",
      "graphql",
      "bash",
      "lua",
      "vim",
      "dockerfile",
      "gitignore",
      "query",
      "vimdoc",
      "c",
      "cpp",
    }, { summary = false }):wait(300000)

    -- Activer Treesitter (highlight) à l'ouverture des buffers
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function(ev)
        -- démarre Treesitter si un parser existe pour ce buffer
        pcall(vim.treesitter.start, ev.buf)

        -- OPTIONNEL: folds via Treesitter (décommente si tu veux)
        -- vim.wo[ev.buf].foldmethod = "expr"
        -- vim.wo[ev.buf].foldexpr = "v:lua.vim.treesitter.foldexpr()"

        -- OPTIONNEL: indentation via Treesitter (décommente si tu veux)
        -- vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })

    -- Utiliser le parser bash pour zsh
    vim.treesitter.language.register("bash", "zsh")

    -- NOTE: incremental selection "comme avant" n'est plus configuré via
    -- nvim-treesitter.configs.setup() sur la branche main.
    -- Pour retrouver un comportement équivalent, on peut le refaire via keymaps + API Neovim,
    -- mais je te laisse déjà une config fonctionnelle et moderne.
  end,
}
