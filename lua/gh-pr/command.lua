local M = {}

local function handle_comments_command(a)
  local action = a.fargs[1] or 'toggle'

  local utils = require('gh-pr.utils')

  if action == 'open' then
    return utils.get_pr_comments()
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
