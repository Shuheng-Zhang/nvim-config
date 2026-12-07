-- ================================
-- Git 集成
-- ================================

return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
      local sign_icons = {
				add = { text = "┃" },
				change = { text = "┃" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
      }
			require("gitsigns").setup({
				signs = sign_icons,
				signs_staged = sign_icons,
				signs_staged_enable = true,
				signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
				numhl = false, -- Toggle with `:Gitsigns toggle_numhl`
				linehl = false, -- Toggle with `:Gitsigns toggle_linehl`
				word_diff = false, -- Toggle with `:Gitsigns toggle_word_diff`
				watch_gitdir = {
					follow_files = true,
				},
				auto_attach = true,
				attach_to_untracked = false,
				current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
				current_line_blame_opts = {
					virt_text = true,
					virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
					delay = 800,
					ignore_whitespace = false,
					virt_text_priority = 100,
					use_focus = true,
				},
				current_line_blame_formatter = " <author>, <author_time:%R> - <summary>",
				sign_priority = 6,
				update_debounce = 200,
				status_formatter = nil, -- Use default
				max_file_length = 40000, -- Disable if file is longer than this (in lines)
				preview_config = {
					-- Options passed to nvim_open_win
					border = "single",
					style = "minimal",
					relative = "cursor",
					row = 0,
					col = 1,
				},
			})
		end,
		keys = {
			-- {
			-- 	"]h",
			-- 	function()
			-- 		require("gitsigns").nav_hunk("next")
			-- 	end,
			-- 	desc = "Next Hunk",
			-- },
			-- {
			-- 	"[h",
			-- 	function()
			-- 		require("gitsigns").nav_hunk("prev")
			-- 	end,
			-- 	desc = "Prev Hunk",
			-- },
			-- -- Hunk 级操作(LazyVim 体系: g=Git, h=Hunk)
			-- {
			-- 	"<leader>ghs",
			-- 	":Gitsigns stage_hunk<CR>",
			-- 	mode = { "n", "x" },
			-- 	desc = "Stage Hunk",
			-- },
			-- {
			-- 	"<leader>ghr",
			-- 	":Gitsigns reset_hunk<CR>",
			-- 	mode = { "n", "x" },
			-- 	desc = "Reset Hunk",
			-- },
			-- { "<leader>ghS", "<cmd>Gitsigns stage_buffer<cr>",        desc = "Stage Buffer" },
			-- { "<leader>ghR", "<cmd>Gitsigns reset_buffer<cr>",        desc = "Reset Buffer" },
			-- { "<leader>ghu", "<cmd>Gitsigns undo_stage_hunk<cr>",     desc = "Undo Stage Hunk" },
			-- { "<leader>ghp", "<cmd>Gitsigns preview_hunk_inline<cr>", desc = "Preview Hunk Inline" },
			-- -- 追溯与对照
			-- {
			-- 	"<leader>ghb",
			-- 	function()
			-- 		require("gitsigns").blame_line({ full = true })
			-- 	end,
			-- 	desc = "Blame Line (Full)",
			-- },
			-- { "<leader>ghB", "<cmd>Gitsigns toggle_current_line_blame<cr>", desc = "Toggle Line Blame" },
			-- {
			-- 	"<leader>ghd",
			-- 	"<cmd>Gitsigns diffthis<cr>",
			-- 	desc = "Diff This (vs Index)",
			-- },
			-- {
			-- 	"<leader>ghD",
			-- 	function()
			-- 		require("gitsigns").diffthis("~")
			-- 	end,
			-- 	desc = "Diff This (vs HEAD)",
			-- },
			-- -- 文本对象(与操作符组合使用)
			-- {
			-- 	"ih",
			-- 	":<C-U>Gitsigns select_hunk<CR>",
			-- 	mode = { "o", "x" },
			-- 	desc = "Hunk (inner)",
			-- },
			-- {
			-- 	"ah",
			-- 	":<C-U>Gitsigns select_hunk<CR>",
			-- 	mode = { "o", "x" },
			-- 	desc = "Hunk",
			-- },
		},
	},
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
			enhanced_diff_hl = true, -- 词级增强 diff 高亮(默认整行染色,这个更好看)
			use_icons = true,
			view = {
				-- 冲突编辑器:LOCAL | BASE | REMOTE 三栏(可改 "diff4" 四栏 / "diff1_plain" 单栏速览)
				merge_tool = {
					layout = "diff3",
					disable_diagnostics = true, -- 冲突面板里 LSP 诊断只是噪音
					winbar_info = true, -- winbar 显示冲突计数(仅作用于 diffview 自己的窗口)
				},
			},
			file_panel = {
				position = "left",
				width = 35,
				listing_style = "tree", -- 改动文件按目录分组
				tree_options = { flatten_dirs = true, folder_statuses = "only_folded" },
			},
			file_history_panel = {
				position = "top",
				height = 14,
			},
			hooks = {
				-- 关键集成点:diffview 的每个 diff 缓冲区里把 gitsigns 摘掉
				-- (整个窗格本身就是 diff,gitsigns 再画一套 ┃ 标记属于重复噪音)
				diff_buf_read = function(bufnr)
					require("gitsigns").detach(bufnr)
					vim.wo.spell = false
				end,
			},
		},
    cmd = {
			"DiffviewOpen",
			"DiffviewClose",
			"DiffviewRefresh",
			"DiffviewToggleFiles",
			"DiffviewFocusFiles",
			"DiffviewFileHistory",
		},
    keys = {}
  }
}
