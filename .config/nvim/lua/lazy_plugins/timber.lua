return {
  "Goose97/timber.nvim",
  version = "*", -- Use for stability; omit to use `main` branch for the latest features
  event = "VeryLazy",
  opts = {
    keymaps = {
      insert_log_below = "<leader>v",
      insert_log_above = "<leader>V",
    },
    log_templates = {
      default = {
        python = [[print(f"%log_marker ### DEBUG: %filename:%line_number {%log_target=}")]],
      }
    }
    -- Configuration here, or leave empty to use defaults
  },
  keys = {
  }
}
