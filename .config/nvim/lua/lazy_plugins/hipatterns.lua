
  return {
    "echasnovski/mini.hipatterns",
    event = "BufReadPre",
    config = function()
      require("mini.hipatterns").setup({
        highlighters = {
          -- Hex colours
          hex_colour = require("mini.hipatterns").gen_highlighter.hex_color(),
        }
      })
    end,
  }
