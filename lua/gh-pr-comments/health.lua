local M = {}

function M.check()
  local health = vim.health

  health.start('Checking gh-pr-comments requirements')

  if vim.fn.executable('gh') then
    health.ok('Found gh executable')
  else
    health.warn('No gh executable found')
  end

  if vim.env.GITHUB_TOKEN ~= nil then
    health.ok('Found GITHUB_TOKEN environment variable')
  else
    health.warn('No GITHUB_TOKEN environment variable found')
  end

end

return M
