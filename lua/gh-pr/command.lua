local GhPrCommand = {}

local function handle_comments_command()
  local gh = require('gh-pr.github')
  local ui = require('gh-pr.ui')

  ui.pr_comments = gh.get_pr_comments()

  local files, count = ui.create_ui_list()

  if count == 0 then
    vim.print("No comments on Github PR.")
    return
  end
  local window = ui.create_floating_window(gh.pr_data)
  vim.api.nvim_buf_set_lines(window.buf, 0, -1, false, files)
end

function GhPrCommand.setup()
  vim.api.nvim_create_user_command('GhPrComments', handle_comments_command,
    { force = true })
end

return GhPrCommand
