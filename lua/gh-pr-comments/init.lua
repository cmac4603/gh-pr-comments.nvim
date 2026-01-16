---@class GhPr
local GhPr = {}

GhPr.setup = function ()
  require('gh-pr-comments.command').setup()
end

return GhPr
