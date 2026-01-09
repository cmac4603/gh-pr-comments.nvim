rockspec_format = '3.0'
package = "gh-pr.nvim"
version = "0.0.1"
source = {
    url = "git+https://github.com/cmac4603/gh-pr.nvim.git"
}
dependencies = {
    "plenary.nvim",
}
test_dependencies = {
    "nlua"
}
build = {
    type = "builtin",
    copy_directories = {},
}
