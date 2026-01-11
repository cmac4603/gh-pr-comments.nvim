local M = {}

local function handle_comments_command(a)
  local gh = require('gh-pr.github')
  local ui = require('gh-pr.ui')

  local action = a.fargs[1] or 'toggle'

  if action == 'open' then
    local pr_comments = gh.get_pr_comments()
    local files = {}
    local window = ui.create_floating_window(gh.pr_data)
    for fp, comments in pairs(pr_comments) do
      table.insert(files, fp)
    end
    vim.api.nvim_buf_set_lines(window.buf, 0, -1, false, files)
  elseif action == 'close' then
    return print('close')
  elseif action == 'toggle' then
    return print('toggle')
  end
end

local function completion_customlist()
  return {
    'open',
    'close',
    'toggle'
  }
end

function M.setup()
  vim.api.nvim_create_user_command('GhPrComments', handle_comments_command,
    { complete = completion_customlist, nargs = '?' })
end

return M
