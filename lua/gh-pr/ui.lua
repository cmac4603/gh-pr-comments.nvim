local GhPrUi = {}

local create_window_configuration = function(pr_data)
  local width = math.floor((vim.o.columns / 3))
  local height = math.floor(vim.o.lines / 2)

  return {
    title = "Github PR Comments: " .. pr_data.repo_owner .. "/" .. pr_data.repo_name .. " PR-" .. pr_data.number,
    relative = "editor",
    width = width,
    height = height,
    style = "minimal",
    border = "rounded",
    row = math.floor(((vim.o.lines - height) / 2) - 1),
    col = math.floor((vim.o.columns - width) / 2),
  }
end

GhPrUi.create_floating_window = function(pr_data)
  local config = create_window_configuration(pr_data)
  local enter = true

  local buf = vim.api.nvim_create_buf(false, true) -- No file, scratch buffer
  local win = vim.api.nvim_open_win(buf, enter, config)

  vim.keymap.set("n", "q", function()
    vim.api.nvim_win_close(win, true)
  end, {
    buffer = buf,
  })

  return { buf = buf, win = win }
end

return GhPrUi
