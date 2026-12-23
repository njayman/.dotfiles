return {
	"sudo-tee/opencode.nvim",
	dependencies = {
		-- telescope already installed; plugin uses it as its picker
		"nvim-telescope/telescope.nvim",
		{
			"MeanderingProgrammer/render-markdown.nvim",
			opts = { anti_conceal = { enabled = false }, file_types = { "markdown", "opencode_output" } },
			ft = { "markdown", "opencode_output" },
		},
	},
	-- defaults: <leader>oi prompt, <leader>od session diff review
	opts = {},
}