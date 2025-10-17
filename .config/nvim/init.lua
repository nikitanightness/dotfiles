-- renzee's Neovim Configuration
-- Минимальный конфиг для Neovim'а, пока-что тут просто настроены отступы и добавлено дохуя всяких прикольных тем.

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Настраиваем lazy.nvim
require("lazy").setup({
  -- Устанавливаем плагины
  spec = {
    {
      "catppuccin/nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "Mofiqul/vscode.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "bluz71/vim-moonfly-colors",
      lazy = false,
      priority = 1000,
    },
    {
      "tiagovla/tokyodark.nvim",
      lazy = false,
      
      -- Настраиваем цветовую схему, чтобы она поддерживала прозрачный фон
      priority = 1000,
      opts = { transparent_background = true, },
      config = function(_, opts)
        require("tokyodark").setup(opts)
      end,
    },
    {
      "rebelot/kanagawa.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "sainnhe/gruvbox-material",
      lazy = false,
      priority = 1000,
    },
    {
      "slugbyte/lackluster.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "olivercederborg/poimandres.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "ribru17/bamboo.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "sainnhe/everforest",
      lazy = false,
      priority = 1000,
    },
    {
      "armannikoyan/rusty",
      lazy = false,
      priority = 1000,
    },
    {
      "b0o/lavi.nvim",
      lazy = false,
      priority = 1000,
      dependencies = { 'rktjmp/lush.nvim' },
    },
    {
      "cpea2506/one_monokai.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "mhartington/oceanic-next",
      lazy = false,
      priority = 1000,
    },
    {
      "dgox16/oldworld.nvim",
      lazy = false,
      priority = 1000,
    },
  },

  -- Включаем проверку обновлений
  checker = { enabled = true },
})

-- Устанавливаем цветовую схему
vim.cmd.colorscheme "tokyodark"

-- Включаем прозрачный фон (для тем, которые не имеют нативной поддержки)
-- vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
-- vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
-- vim.api.nvim_set_hl(0, 'FloatBorder', { bg = 'none' })
-- vim.api.nvim_set_hl(0, 'Pmenu', { bg = 'none' })

-- Остальные настройки (отступы, номера строк и т.д.)
vim.opt.nu = true             -- Включаем абсолютные номера строк
vim.opt.relativenumber = true -- Включаем относительные номера строк (для перемещений по коду)

vim.opt.tabstop = 4           -- Устанавливаем ширину табуляции в пробелах
vim.opt.shiftwidth = 4        -- Устанавливаем количество пробелов для автоматического отступа
vim.opt.expandtab = true      -- Включаем преобразование табов в пробелы

vim.opt.autoindent = true     -- Включаем автоматические отступы для новых строк
vim.opt.smartindent = true    -- Включаем умные отступы

vim.opt.hlsearch = true       -- Включаем хайлайтинг для результатов поиска
vim.opt.incsearch = true      -- Включаем инкрементальный поиск
vim.opt.termguicolors = true  -- Включаем поддержку 24-битных цветов
