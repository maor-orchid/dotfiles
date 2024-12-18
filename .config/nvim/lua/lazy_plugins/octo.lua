return {
  'pwntester/octo.nvim',
  requires = {
    'nvim-lua/plenary.nvim',
    'nvim-telescope/telescope.nvim',
    -- OR 'ibhagwan/fzf-lua',
    'nvim-tree/nvim-web-devicons',
  },
  opts = {
    use_local_fs = true, -- use local files on right side of reviews
    mappings = {
      submit_win = {
        approve_review = { lhs = "<leader> oa", desc = "approve review" },
        comment_review = { lhs = "<leader> or", desc = "comment review" },
        request_changes = { lhs = "<leader> oc", desc = "request changes review" },
        close_review_tab = { lhs = "<C-c>", desc = "close review tab" },
      },
    },
  }
}
