---@class GhPr
---@field init_dir string
---@field pr_data table<string, string>
local GhPr = {}

GhPr.setup = function ()
  require('gh-pr.command').setup()
  GhPr.init_dir = vim.fn.getcwd()
end

GhPr.__debug_reload = function ()
  require("plenary.reload").reload_module("gh-pr")
  vim.print("reloaded")
end

return GhPr
