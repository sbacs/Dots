return {
  "RedsXDD/neopywal.nvim",
  name = "neopywal",
  lazy = false,
  priority = 1000,
  version = "*",
  config = function()
    require("neopywal").setup({
      use_wallust = true,
      transparent_background = true,
      -- Cambia questo percorso per puntare al tuo file colors.vim
      wallust_path = vim.fn.stdpath("config") .. "/colors/colors.vim",
    })
    
    -- Carica il colorscheme dopo il setup
    vim.cmd("colorscheme neopywal")
  end,
}