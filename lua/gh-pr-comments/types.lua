---@meta GhPrComments

---@class Comment Data of a single Github pull request comment
---@field body string
---@field line integer
---@field original_line integer
---@field created_at string
---@field updated_at string
---@field user_login string
---@field diff_hunk string

---@class PrData Table with GitHub pull request data
---@field number integer
---@field repo_name string
---@field repo_owner string
---@field state string
---@field url string
---@field comments_url string

---@class FloatingWindow
---@field buf integer -- Buffer number
---@field win integer -- Window number

---@class FpComments Data summary about comments for the current file
---@field len integer[]

return {}
