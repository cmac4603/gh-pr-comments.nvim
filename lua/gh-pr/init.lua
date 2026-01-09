local utils = require('gh-pr.utils')

---@class GhPr
---@field pr_data table<string, string>
local GhPr = {}

---@return GhPr
function GhPr:new()
  local pr_data = utils.get_pr_data()

  local ghpr = setmetatable({
    pr_data = pr_data,
  }, self)

  return ghpr
end

local ghpr = GhPr:new()

return ghpr
