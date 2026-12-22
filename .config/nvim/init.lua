local profile = vim.env.DOTFILES_PROFILE
local file = vim.fn.expand("~/.config/dotfiles/profile")
if not profile and vim.fn.filereadable(file) == 1 then
  profile = vim.fn.readfile(file)[1]
end

require("ruby.core")
if profile ~= "minimal" then
  require("ruby.lazy")
end
