return {
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    config = function()
      local dashboard = require("dashboard")

      dashboard.setup({
        theme = "doom",

        config = {
          header = {
            " ",
            "███╗   ██╗██╗   ██╗██╗███╗   ███╗",
            "████╗  ██║██║   ██║██║████╗ ████║",
            "██╔██╗ ██║██║   ██║██║██╔████╔██║",
            "██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
            "██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
            "╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
            " ",
          },

          center = {
            {
              icon = " ",
              desc = "Find Files",
              key = "f",
              action = "Telescope find_files",
            },
            {
              icon = "󰱼 ",
              desc = "Live Grep",
              key = "g",
              action = "Telescope live_grep",
            },
            {
              icon = " ",
              desc = "Open Neo-tree",
              key = "e",
              action = "Neotree toggle",
            },
            {
              icon = "󰈆 ",
              desc = "Quit",
              key = "q",
              action = "qa",
            },
          },

          footer = {
            "Welcome back Kaan",
          },
        },
      })
    end,
  },
}
