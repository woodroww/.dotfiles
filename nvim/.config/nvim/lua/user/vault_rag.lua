
local M = {}

local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")
local previewers = require("telescope.previewers")

-- Adjust these paths to match your compiled binary and saved index
M.bin_path = vim.fn.expand("~/.local/bin/vault-rag")
M.index_path = vim.fn.expand("~/.cache/vault_index.json")
M.chat_model = "qwen3.5:2b"

function M.search_picker(query)
  if not query or query == "" then
    query = vim.fn.input("Vault Semantic Search: ")
  end
  if query == "" then return end

  local cmd = {
    M.bin_path,
    "--index-path", M.index_path,
    "query", query,
    "--json",
    "-k", "10",
  }

  local raw = vim.fn.system(cmd)
  if vim.v.shell_error ~= 0 then
    vim.notify("vault-rag error: " .. raw, vim.log.levels.ERROR)
    return
  end

  local ok, results = pcall(vim.json.decode, raw)
  if not ok or type(results) ~= "table" then
    vim.notify("Failed to parse vault-rag JSON output", vim.log.levels.ERROR)
    return
  end

  pickers.new({}, {
    prompt_title = "Vault RAG: " .. query,
    finder = finders.new_table({
      results = results,
      entry_maker = function(item)
        local display = string.format("[%.2f] %s", item.score, item.wiki_link)
        return {
          value = item,
          display = display,
          ordinal = item.wiki_link .. " " .. item.text,
          path = item.abs_path,
        }
      end,
    }),
    sorter = conf.generic_sorter({}),
    previewer = previewers.new_buffer_previewer({
      title = "Matched Chunk",
      define_preview = function(self, entry)
        local lines = vim.split(entry.value.text, "\n")
        vim.api.nvim_buf_set_lines(self.state.bufnr, 0, -1, false, lines)
        vim.bo[self.state.bufnr].filetype = "markdown"
      end,
    }),
    attach_mappings = function(prompt_bufnr, map)
      -- Default <CR>: Open the underlying Markdown file and jump to #Heading if present
      actions.select_default:replace(function()
        actions.close(prompt_bufnr)
        local selection = action_state.get_selected_entry()
        if selection then
          local item = selection.value
          vim.cmd("edit " .. vim.fn.fnameescape(item.abs_path))

          -- Extract the heading after '#' from "[[folder/note#Heading]]"
          local heading = item.wiki_link:match("#([^%]]+)%]%]$")
          if heading and heading ~= "" then
            -- Search for the Markdown heading line and center the screen on it
            if vim.fn.search("^#\\+\\s\\+" .. vim.fn.escape(heading, "\\.*$^~"), "w") > 0 then
              vim.cmd("normal! zz")
            end
          end
        end
      end)

      -- <C-l>: Insert the [[wiki_link]] directly into your current buffer
      map({ "i", "n" }, "<C-l>", function()
        actions.close(prompt_bufnr)
        local selection = action_state.get_selected_entry()
        if selection then
          vim.api.nvim_put({ selection.value.wiki_link }, "c", true, true)
        end
      end)

      return true
    end,
  }):find()
end

function M.ask(question)
  if not question or question == "" then
    question = vim.fn.input("Ask Vault: ")
  end
  if question == "" then return end

  vim.notify("Asking vault...", vim.log.levels.INFO)

  local cmd = {
    M.bin_path,
    "--index-path", M.index_path,
    "ask", question,
    "--chat-model", M.chat_model,
  }

  -- Run asynchronously so Neovim doesn't freeze while Ollama generates
  vim.fn.jobstart(cmd, {
    stdout_buffered = true,
    on_stdout = function(_, data)
      if not data or (#data == 1 and data[1] == "") then return end
      vim.schedule(function()
        vim.cmd("vnew")
        local buf = vim.api.nvim_get_current_buf()
        vim.bo[buf].buftype = "nofile"
        vim.bo[buf].bufhidden = "wipe"
        vim.bo[buf].filetype = "markdown"
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, data)
      end)
    end,
    on_stderr = function(_, err)
      local msg = table.concat(err, "\n"):gsub("^%s+", "")
      if msg ~= "" then
        vim.schedule(function()
          vim.notify(msg, vim.log.levels.INFO)
        end)
      end
    end,
  })
end

-- Register Neovim user commands
vim.api.nvim_create_user_command("VaultSearch", function(opts)
  M.search_picker(opts.args)
end, { nargs = "?" })

vim.api.nvim_create_user_command("VaultAsk", function(opts)
  M.ask(opts.args)
end, { nargs = "?" })

return M
