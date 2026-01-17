---@class GhPrGithub
---@field pr_data PrData|nil
local GhPrGithub = {}

---@param repo_owner string
---@param repo_name string
---@param pr_number integer
---@return string
local function construct_gh_comments_url(repo_owner, repo_name, pr_number)
  local comment_url = {
    "https://api.github.com/repos/",
    repo_owner,
    "/",
    repo_name,
    "/pulls/",
    pr_number,
    "/comments",
  }
  return table.concat(comment_url, "")
end

---@return string
local function construct_headers()
  local headers = {
    '-H "Accept: application/vnd.github+json" ',
    '-H "X-GitHub-Api-Version: 2022-11-28" ',
    '-H "Authorization: Bearer ',
    vim.env["GITHUB_TOKEN"],
    '" '
  }
  return table.concat(headers, "")
end

---Fetches PR data from GitHub using gh CLI
---Populates M.pr_data with PR information
GhPrGithub.get_pr_data = function()
  local cmd = "gh pr view --json number,url,headRepositoryOwner,headRepository,state"
  local res = vim.fn.system(cmd)
  local pr_result = vim.json.decode(res)
  local pr_number = pr_result['number']
  local repo_name = pr_result['headRepository']['name']
  local repo_owner = pr_result['headRepositoryOwner']['login']
  GhPrGithub.pr_data = {
    number = pr_number,
    repo_name = repo_name,
    repo_owner = repo_owner,
    state = pr_result['state'],
    url = pr_result['url'],
    comments_url = construct_gh_comments_url(repo_owner, repo_name, pr_number)
  }
end

---Fetches PR comments from GitHub API
---@return table<string, Comment[]> comments_data Map of filepath to array of comments
GhPrGithub.get_pr_comments = function()
  if GhPrGithub.pr_data == nil then
    GhPrGithub.get_pr_data()
  end

  local cmd = "curl -sL " .. construct_headers() .. GhPrGithub.pr_data.comments_url
  local res = vim.fn.system(cmd)
  -- TODO: handle errors here...pcall
  local res_json = vim.json.decode(res)
  local comments_data = {}
  for _, comment in pairs(res_json) do
    local fp = comment['path']
    local c_data = {}
    c_data.body = comment['body']
    c_data.line = comment['line']
    c_data.original_line = comment['original_line']
    if comments_data[fp] ~= nil then
      comments_data[fp][#comments_data[fp] + 1] = c_data
    else
      comments_data[fp] = { c_data }
    end
  end

  return comments_data
end

return GhPrGithub
