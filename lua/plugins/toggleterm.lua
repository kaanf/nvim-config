return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 20,
        direction = "horizontal",
        shade_terminals = true,
        persist_size = true,
        close_on_exit = true,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
      })

      -- Normal modda terminal aç/kapat
      vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
      vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>", { desc = "Horizontal terminal" })
      vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<CR>", { desc = "Vertical terminal" })
      vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", { desc = "Float terminal" })

      -- Normal modda pencere geçişleri
      vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
      vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
      vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
      vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

      vim.api.nvim_create_autocmd("TermOpen", {
        pattern = "term://*",
        callback = function()
          local opts = { buffer = 0 }

          -- Terminal modundan çık
          vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)

          -- Terminal içinden pencere geçişi
          vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], opts)
          vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], opts)
          vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], opts)

          -- Ctrl+h bazı terminallerde backspace gibi davranabiliyor
          vim.keymap.set("t", "<A-h>", [[<C-\><C-n><C-w>h]], opts)
          vim.keymap.set("t", "<A-l>", [[<C-\><C-n><C-w>l]], opts)
        end,
      })
    end,
  },
}
