return {
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    keys = {
      { "<C-h>", "<cmd><C-U>TmuxNavigateLeft<CR>", desc = "Navigate left (nvim/tmux)" },
      { "<C-j>", "<cmd><C-U>TmuxNavigateDown<CR>", desc = "Navigate down (nvim/tmux)" },
      { "<C-k>", "<cmd><C-U>TmuxNavigateUp<CR>", desc = "Navigate up (nvim/tmux)" },
      { "<C-l>", "<cmd><C-U>TmuxNavigateRight<CR>", desc = "Navigate right (nvim/tmux)" },
      { "<C-\\>", "<cmd><C-U>TmuxNavigatePrevious<CR>", desc = "Navigate previous (nvim/tmux)" },
    },
  },
}
