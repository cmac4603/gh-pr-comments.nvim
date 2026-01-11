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

  local buf = vim.api.nvim_create_buf(false, true) -- no file, scratch buffer
  local win = vim.api.nvim_open_win(buf, true, config)

  -- add keymap for selecting file from list
  vim.keymap.set("n", "<CR>", function()
    GhPrUi.run_select_command()
  end, { buffer = buf, silent = true })

  -- add keymap for closing scratch buffer
  vim.keymap.set("n", "q", function()
    vim.api.nvim_win_close(win, true)
  end, {
    buffer = buf,
  })

  return { buf = buf, win = win }
end

GhPrUi.create_ui_list = function()
  local files = {}
  local count = 0
  for fp, comments in pairs(GhPrUi.pr_comments) do
    local fp_ui = fp .. " - " .. #comments .. " comment(s)"
    table.insert(files, fp_ui)
    count = count + 1
  end
  return files, count
end


GhPrUi.get_n_key = function (n)
  local i = 0
  for fp, _ in pairs(GhPrUi.pr_comments) do
    i = i + 1
    if i == n then
      return fp
    end
  end
end


GhPrUi.run_select_command = function()
  local idx = vim.fn.line(".")
  vim.print("id selected " .. idx)
  vim.print("file: " .. GhPrUi.get_n_key(idx))
end

return GhPrUi
