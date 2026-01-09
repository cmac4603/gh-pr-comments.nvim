local M = {}

function M.get_pr_data()
  local Job = require 'plenary.job'

  Job:new({
    command = 'gh',
    args = { 'pr', 'view', '--json', 'number,url,headRepositoryOwner,headRepository,state' },
    cwd = vim.fn.getcwd(),
    env = { ['GITHUB_TOKEN'] = vim.env.GITHUB_TOKEN },
    on_exit = function(j, return_val)
      print(return_val)
      print(j:result())
    end,
  }):sync() -- or start()
end

return M
