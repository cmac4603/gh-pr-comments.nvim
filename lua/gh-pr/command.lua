local M = {}

local function handle_comments_command()
  local gh = require('gh-pr.github')
  local ui = require('gh-pr.ui')

  local pr_comments = gh.get_pr_comments()
  local files = {}
  local count = 0
  for fp, comments in pairs(pr_comments) do
    local fp_ui = fp .. " - " .. #comments .. " comment(s)"
    table.insert(files, fp_ui)
    count = count + 1
  end
  if count == 0 then
    vim.print("No comments on Github PR.")
    return
  end
  local window = ui.create_floating_window(gh.pr_data)
  vim.api.nvim_buf_set_lines(window.buf, 0, -1, false, files)
end

function M.setup()
  vim.api.nvim_create_user_command('GhPrComments', handle_comments_command,
    { force = true })
end

return M
