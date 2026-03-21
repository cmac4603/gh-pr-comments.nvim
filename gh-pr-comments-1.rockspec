rockspec_format = '3.0'
package = 'gh-pr-comments'
version = '0.0.2'
source = {
  url = 'git+https://github.com/cmac4603/gh-pr-comments.nvim.git',
}
test_dependencies = {
  'nlua',
}
build = {
  type = 'builtin',
  copy_directories = {},
}
dependencies = {
  'MunifTanjim/nui.nvim',
}
