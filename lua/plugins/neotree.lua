return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    sources = { "filesystem", "buffers" },
    -- sources = { "filesystem", "buffers", "git_status" },
    window = {
      position = "right",
    },
    filesystem = {
      filtered_items = {
        hide_gitignored = false,
      },
    },
  },
}
