-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', 'https://github.com/folke/lazy.nvim.git', lazypath }
  if vim.v.shell_error ~= 0 then error('Error cloning lazy.nvim:\n' .. out) end
end
vim.opt.rtp:prepend(lazypath)

-- Every file in lua/plugins/ returns one or more plugin specs
require('lazy').setup('plugins', {
  rocks = { enabled = false }, -- nessun plugin usa luarocks
  install = { colorscheme = { 'github_dark_dimmed' } },
  change_detection = { notify = false },
})
