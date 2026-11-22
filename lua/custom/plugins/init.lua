-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

-- Must be set before barbar loads so we control setup() ourselves.
vim.g.barbar_auto_setup = false

vim.pack.add {
  'https://github.com/nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
  'https://github.com/lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
  { src = 'https://github.com/romgrk/barbar.nvim', version = vim.version.range '^1.0.0' },
}

require('barbar').setup {
  -- anything missing will use the default:
  -- animation = true,
  -- insert_at_start = true,
  -- …etc.
}

-- Iterate over all Lua files in the plugins directory and load them.
-- `vim.fs.dir()` iteration order is unspecified and must not be relied upon.
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath 'config', 'lua', 'custom', 'plugins')
for file_name, type in vim.fs.dir(plugins_dir, { follow = true }) do
  if (type == 'file' or type == 'link') and file_name:match '%.lua$' and file_name ~= 'init.lua' then
    local module = file_name:gsub('%.lua$', '')
    require('custom.plugins.' .. module)
  end
end
