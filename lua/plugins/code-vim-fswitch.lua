return {
	"derekwyatt/vim-fswitch",
	keys = {
		{ "<Leader>aa", "<CMD>FSHere<CR>", silent = true },
		{ "<Leader>ar", "<CMD>tab FSRight<CR>", silent = true },
		{ "<Leader>al", "<CMD>tab FSLeft<CR>", silent = true },
		{ "<Leader>aR", "<CMD>tab FSSplitRight<CR>", silent = true },
		{ "<Leader>aL", "<CMD>tab FSSplitLeft<CR>", silent = true },
	},
	init = function()
		vim.cmd([[
            au! BufEnter *.cpp,*.c,*.C,*.cxx,*.cc,*.CC let b:fswitchdst = 'hpp,h,H,hh,HH,hxx' | exe "let b:fswitchlocs = '../inc,../include".",../".expand("%:h:h:t")."'"
            au! BufEnter *.hpp,*.h,*.H,*.hh,*.HH,*.hxx let b:fswitchdst = 'cpp,c,C,cc,CC,cxx' | let b:fswitchlocs = '../src'
            au! BufEnter *.py let b:fswitchdst = 'pyx' | let b:fswitchlocs = './'
            au! BufEnter *.pyx let b:fswitchdst = 'pxd' | let b:fswitchlocs = './'
            au! BufEnter *.pxd let b:fswitchdst = 'pyx' | let b:fswitchlocs = './'
        ]])
	end,
	config = function()
		vim.gfsnonewfiles = 1
	end,
}
