return {
  {
    "ahmedkhalf/project.nvim",
    opts = {
	    manual_mode = false,
      detection_methods = { "lsp", "pattern" },
      patterns = { ".git", ".project", "Makefile", "CMakeLists.txt" },
      datapath = vim.fn.stdpath("cache"),
      silent_chdir = true,
    },
    config = function(_, opts)
      require("project_nvim").setup(opts)
      require("telescope").load_extension("projects")
    end
  },
}
