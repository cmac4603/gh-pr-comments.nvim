---@class PrComments
local PrComments = {}

PrComments.setup = function ()
  require('gh-pr-comments.command').setup()
end

return PrComments
