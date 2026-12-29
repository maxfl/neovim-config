return {
	"bkad/camelcasemotion",
	keys = { { ",", mode = "n" } },
	config = function()
		vim.fn["camelcasemotion#CreateMotionMappings"](",")
	end,
}
