-- Picks a random colorscheme on every startup.
local M = {}

-- { colorscheme name, background }
M.schemes = {
  { "catppuccin-mocha", "dark" },
  { "catppuccin-latte", "light" },
  { "kanagawa-wave", "dark" },
  { "tokyonight-night", "dark" },
  { "tokyonight-storm", "dark" },
  { "rose-pine-main", "dark" },
  { "rose-pine-dawn", "light" },
  { "gruvbox-material", "dark" },
  { "everforest", "dark" },
  { "nightfox", "dark" },
  { "onedark", "dark" },
}

function M.random()
  math.randomseed(os.time() + vim.uv.hrtime() % 1000)
  local pick = M.schemes[math.random(#M.schemes)]
  vim.o.background = pick[2]
  if not pcall(vim.cmd.colorscheme, pick[1]) then
    vim.cmd.colorscheme("habamax")
  end
  vim.g.current_colorscheme = pick[1]
end

vim.api.nvim_create_user_command("Colors", function() M.random() end, {
  desc = "Pick another random colorscheme",
})

return M
