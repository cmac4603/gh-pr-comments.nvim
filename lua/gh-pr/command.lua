local M = {}

local function handle_comments_command(a)
  local action = a.fargs[1] or 'toggle'

  local gh = require('gh-pr.github')

  if action == 'open' then
    return gh.get_pr_comments()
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
