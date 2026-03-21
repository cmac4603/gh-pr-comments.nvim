---@class PrUi
---@field buf integer? -- buf of the ui menu at startup
---@field win integer? -- win of the ui menu at startup
---@field pr_data PrData?
---@field fp_comments table<string, FpComments>? -- Map of filepath to array of comments summary
---@field pr_comments table<string, Comment[]>? -- Map of filepath to array of comments
---@field curr_rel_fp string?
---@field curr_line integer?
---@field first_line integer?
local PrUi = {}

vim.api.nvim_set_hl(0, 'GhPrCommentBg', { bg = '#144212', fg = '#ffffff' }) -- dark green bg, white text

PrUi.create_split = function()
  local Split = require('nui.split')
  local event = require('nui.utils.autocmd').event

  local split = Split {
    relative = 'editor',
    position = 'right',
    size = '35%',
    enter = false,
  }

  -- mount/open the component
  split:mount()

  -- unmount component when cursor leaves buffer
  split:on(event.BufLeave, function()
    split:unmount()
  end)
end
