



local M = {}

M.items = {}

function M.setup(opts)
  M.items = opts.list or {}
end

function M.open()
  -- neuer Scratch Buffer
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_win_set_buf(0, buf)

  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].modifiable = true

  -- Panel Text
  local lines = {
    " Panel",
    "======",
    "",
  }

  for _, item in ipairs(M.items) do
    table.insert(lines, item.desc)
  end

  table.insert(lines, "")
  table.insert(lines, " q: close")

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false

  -- Keymaps pro Item
	for _, item in ipairs(M.items) do
		vim.keymap.set("n", item.trigger, function()
			item.action()
		end, {
		buffer = buf,
		silent = true,
		noremap = true,
		nowait = true,
	})
	end

  -- Close
  vim.keymap.set("n", "q", function()
    vim.cmd("close")
  end, { buffer = buf, silent = true })
end

return M
