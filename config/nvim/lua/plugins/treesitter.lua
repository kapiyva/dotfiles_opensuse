-- main ブランチでは modules（highlight 等）が廃止され、設定 setup() も無い。
-- パーサは install() で取得し、highlight は FileType ごとに vim.treesitter.start() で有効化する。
local ensure_installed = { "lua", "rust", "typescript", "tsx", "markdown", "markdown_inline" }

require("nvim-treesitter").install(ensure_installed)

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local ft = vim.bo[args.buf].filetype
		local lang = vim.treesitter.language.get_lang(ft) or ft
		local ok, added = pcall(vim.treesitter.language.add, lang)
		if ok and added then
			vim.treesitter.start(args.buf, lang)
		end
	end,
})
