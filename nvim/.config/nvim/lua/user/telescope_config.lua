-- https://github.com/nvim-telescope/telescope.nvim

local action_layout = require('telescope.actions.layout')
local actions = require('telescope.actions')
local previewers = require("telescope.previewers")
local browser = require "telescope".extensions.file_browser

require('telescope').setup {
	defaults = {
		path_display = { "truncate" },
		previewer = true,
		file_previewer = previewers.vim_buffer_cat.new,
		layout_strategy = "vertical",
		pickers = {
			find_files = {
				theme = "dropdown",
			},
		},
		mappings = {
			n = {
				['<M-p>'] = action_layout.toggle_preview
			},
			i = {
				['<M-p>'] = action_layout.toggle_preview,
				['<M-s>'] = browser.actions.sort_by_date,
        ['<C-f>'] = require('telescope.builtin').live_grep,
				['<C-j>'] = actions.move_selection_next,
				['<C-k>'] = actions.move_selection_previous,
				['<C-/>'] = actions.which_key, -- keys from pressing <C-/>
				--['<C-f>'] = actions.close, -- keys from pressing <C-/>
			},
		},
	}
}

-- https://github.com/nvim-telescope/telescope-file-browser.nvim
require("telescope").load_extension("file_browser")

-- simple path truncation
-- require("telescope").load_extension("file_browser")
-- local fb_utils = require("telescope._extensions.file_browser.utils")
-- fb_utils.redraw_border_title = function(current_picker)
--   local finder = current_picker.finder
--   if current_picker.results_border then
--     local title = vim.fn.fnamemodify(finder.path, ":~") .. "/"
--     current_picker.results_border:change_title(title)
--   end
-- end

local fb_utils = require("telescope._extensions.file_browser.utils")

-- more advanced path truncation
local function truncate_path_segments(path, max_len)
  if vim.fn.strdisplaywidth(path) <= max_len then
    return path
  end

  local is_abs = path:sub(1, 1) == "/"
  local parts = vim.split(path, "/", { trimempty = true })

  -- If there are 2 or fewer folders (e.g., ~/very-long-folder-name/), fall back to character slicing
  if #parts <= 2 then
    local ellipsis = "..."
    local avail = max_len - #ellipsis
    local left_len = math.ceil(avail / 2)
    local right_len = math.floor(avail / 2)
    return vim.fn.strcharpart(path, 0, left_len)
      .. ellipsis
      .. vim.fn.strcharpart(path, vim.fn.strchars(path) - right_len, right_len)
  end

  local prefix = is_abs and "/" or ""
  local left_idx = 1
  local right_idx = #parts

  -- Always keep the root/first segment and the current folder name, then add inward
  local left = { parts[left_idx] }
  local right = { parts[right_idx] }
  left_idx = left_idx + 1
  right_idx = right_idx - 1

  while left_idx <= right_idx do
    -- Try adding the next folder from the right (closest to current folder) first
    local candidate_right = prefix
      .. table.concat(left, "/")
      .. "/.../"
      .. parts[right_idx]
      .. "/"
      .. table.concat(right, "/")
      .. "/"

    if vim.fn.strdisplaywidth(candidate_right) <= max_len then
      table.insert(right, 1, parts[right_idx])
      right_idx = right_idx - 1
    else
      -- Try adding the next folder from the left
      local candidate_left = prefix
        .. table.concat(left, "/")
        .. "/"
        .. parts[left_idx]
        .. "/.../"
        .. table.concat(right, "/")
        .. "/"

      if vim.fn.strdisplaywidth(candidate_left) <= max_len then
        table.insert(left, parts[left_idx])
        left_idx = left_idx + 1
      else
        break
      end
    end
  end

  return prefix .. table.concat(left, "/") .. "/.../" .. table.concat(right, "/") .. "/"
end

fb_utils.redraw_border_title = function(current_picker)
  local finder = current_picker.finder
  if current_picker.results_border then
    local full_path = vim.fn.fnamemodify(finder.path, ":~") .. "/"
    local win_width = vim.api.nvim_win_get_width(current_picker.results_win)
    local max_len = math.max(20, math.floor(win_width * 0.8))

    local title = truncate_path_segments(full_path, max_len)
    current_picker.results_border:change_title(title)
  end
end

require("telescope").load_extension("neoclip")

require("neoclip").setup {
	requires = {
		--{'tami5/sqlite.lua', module = 'sqlite'},
		-- you'll need at least one of these
		{ 'nvim-telescope/telescope.nvim' },
		-- {'ibhagwan/fzf-lua'},
	},
	keys = {
		telescope = {
			i = {
				["<C-j>"] = actions.move_selection_next,
				["<C-k>"] = actions.move_selection_previous,
			}
		}
	}

}
