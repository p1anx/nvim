return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = false, -- inline text at end of line
        signs = false, -- sign column icons
        underline = false, -- wavy underlines
      },
      servers = {},
    },
  },
}
