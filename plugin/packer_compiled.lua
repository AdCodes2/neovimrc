-- Automatically generated packer.nvim plugin loader code

if vim.api.nvim_call_function('has', {'nvim-0.5'}) ~= 1 then
  vim.api.nvim_command('echohl WarningMsg | echom "Invalid Neovim version for packer.nvim! | echohl None"')
  return
end

vim.api.nvim_command('packadd packer.nvim')

local no_errors, error_msg = pcall(function()

_G._packer = _G._packer or {}
_G._packer.inside_compile = true

local time
local profile_info
local should_profile = false
if should_profile then
  local hrtime = vim.loop.hrtime
  profile_info = {}
  time = function(chunk, start)
    if start then
      profile_info[chunk] = hrtime()
    else
      profile_info[chunk] = (hrtime() - profile_info[chunk]) / 1e6
    end
  end
else
  time = function(chunk, start) end
end

local function save_profiles(threshold)
  local sorted_times = {}
  for chunk_name, time_taken in pairs(profile_info) do
    sorted_times[#sorted_times + 1] = {chunk_name, time_taken}
  end
  table.sort(sorted_times, function(a, b) return a[2] > b[2] end)
  local results = {}
  for i, elem in ipairs(sorted_times) do
    if not threshold or threshold and elem[2] > threshold then
      results[i] = elem[1] .. ' took ' .. elem[2] .. 'ms'
    end
  end
  if threshold then
    table.insert(results, '(Only showing plugins that took longer than ' .. threshold .. ' ms ' .. 'to load)')
  end

  _G._packer.profile_output = results
end

time([[Luarocks path setup]], true)
local package_path_str = "/Users/adrien/.cache/nvim/packer_hererocks/2.1.1774638290/share/lua/5.1/?.lua;/Users/adrien/.cache/nvim/packer_hererocks/2.1.1774638290/share/lua/5.1/?/init.lua;/Users/adrien/.cache/nvim/packer_hererocks/2.1.1774638290/lib/luarocks/rocks-5.1/?.lua;/Users/adrien/.cache/nvim/packer_hererocks/2.1.1774638290/lib/luarocks/rocks-5.1/?/init.lua"
local install_cpath_pattern = "/Users/adrien/.cache/nvim/packer_hererocks/2.1.1774638290/lib/lua/5.1/?.so"
if not string.find(package.path, package_path_str, 1, true) then
  package.path = package.path .. ';' .. package_path_str
end

if not string.find(package.cpath, install_cpath_pattern, 1, true) then
  package.cpath = package.cpath .. ';' .. install_cpath_pattern
end

time([[Luarocks path setup]], false)
time([[try_loadstring definition]], true)
local function try_loadstring(s, component, name)
  local success, result = pcall(loadstring(s), name, _G.packer_plugins[name])
  if not success then
    vim.schedule(function()
      vim.api.nvim_notify('packer.nvim: Error running ' .. component .. ' for ' .. name .. ': ' .. result, vim.log.levels.ERROR, {})
    end)
  end
  return result
end

time([[try_loadstring definition]], false)
time([[Defining packer_plugins]], true)
_G.packer_plugins = {
  LuaSnip = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/LuaSnip",
    url = "https://github.com/L3MON4D3/LuaSnip"
  },
  ["cmp-buffer"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/cmp-buffer",
    url = "https://github.com/hrsh7th/cmp-buffer"
  },
  ["cmp-nvim-lsp"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/cmp-nvim-lsp",
    url = "https://github.com/hrsh7th/cmp-nvim-lsp"
  },
  ["cmp-path"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/cmp-path",
    url = "https://github.com/hrsh7th/cmp-path"
  },
  cmp_luasnip = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/cmp_luasnip",
    url = "https://github.com/saadparwaiz1/cmp_luasnip"
  },
  ["fluxme.nvim"] = {
    config = { "\27LJ\2\n{\0\0\3\0\4\0\a6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\3\0B\0\2\1K\0\1\0\1\0\5\ftimeout\3¸\23\nwidth\3(\fmessage\17Flux me now!\vheight\3\6\vborder\frounded\nsetup\vfluxme\frequire\0" },
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/fluxme.nvim",
    url = "https://github.com/AdCodes2/fluxme.nvim"
  },
  harpoon = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/harpoon",
    url = "https://github.com/theprimeagen/harpoon"
  },
  ["mason-lspconfig.nvim"] = {
    config = { "\27LJ\2\n@\0\0\3\0\5\0\a6\0\0\0009\0\1\0009\0\2\0009\0\3\0005\2\4\0B\0\2\1K\0\1\0\1\0\1\nasync\2\vformat\bbuf\blsp\bvimŠ\a\1\1\b\0&\0—\0015\1\1\0009\2\0\0=\2\2\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\a\0006\6\3\0009\6\b\0069\6\0\0069\6\t\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\n\0006\6\3\0009\6\b\0069\6\0\0069\6\v\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\f\0006\6\3\0009\6\b\0069\6\0\0069\6\r\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\14\0006\6\3\0009\6\b\0069\6\0\0069\6\15\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\16\0006\6\3\0009\6\b\0069\6\0\0069\6\17\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\18\0006\6\3\0009\6\b\0069\6\0\0069\6\19\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\20\0'\5\21\0006\6\3\0009\6\b\0069\6\0\0069\6\22\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\23\0006\6\3\0009\6\b\0069\6\0\0069\6\24\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\25\0006\6\3\0009\6\b\0069\6\0\0069\6\26\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\27\0003\6\28\0\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\29\0006\6\3\0009\6\30\0069\6\31\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5 \0006\6\3\0009\6\30\0069\6!\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\"\0006\6\3\0009\6\30\0069\6#\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5$\0006\6\3\0009\6\30\0069\6%\6\18\a\1\0B\2\5\1K\0\1\0\15setloclist\14<leader>q\15open_float\14<leader>e\14goto_next\a]d\14goto_prev\15diagnostic\a[d\0\15<leader>cf\vrename\15<leader>rn\16code_action\15<leader>ca\19signature_help\n<C-k>\6i\nhover\6K\20type_definition\agt\15references\agr\19implementation\agi\16declaration\agD\15definition\blsp\agd\6n\bset\vkeymap\bvim\vbuffer\1\0\2\vsilent\2\vbuffer\0\bbuf-\0\1\4\1\2\0\5-\1\0\0009\1\0\0019\3\1\0B\1\2\1K\0\1\0\2À\tbody\15lsp_expandš\1\0\1\3\2\4\0\21-\1\0\0009\1\0\1B\1\1\2\15\0\1\0X\2\4€-\1\0\0009\1\1\1B\1\1\1X\1\v€-\1\1\0009\1\2\1B\1\1\2\15\0\1\0X\2\4€-\1\1\0009\1\3\1B\1\1\1X\1\2€\18\1\0\0B\1\1\1K\0\1\0\1À\2À\19expand_or_jump\23expand_or_jumpable\21select_next_item\fvisibleŽ\1\0\1\4\2\4\0\23-\1\0\0009\1\0\1B\1\1\2\15\0\1\0X\2\4€-\1\0\0009\1\1\1B\1\1\1X\1\r€-\1\1\0009\1\2\1)\3ÿÿB\1\2\2\15\0\1\0X\2\5€-\1\1\0009\1\3\1)\3ÿÿB\1\2\1X\1\2€\18\1\0\0B\1\1\1K\0\1\0\1À\2À\tjump\rjumpable\21select_prev_item\fvisibleÄ\16\1\0\r\0c\0¨\0016\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\0016\0\0\0'\2\3\0B\0\2\0029\0\2\0005\2\5\0005\3\4\0=\3\6\2B\0\2\0016\0\a\0009\0\b\0009\0\t\0005\2\n\0005\3\v\0=\3\f\2B\0\2\0016\0\0\0'\2\r\0B\0\2\0029\0\14\0B\0\1\0026\1\a\0009\1\15\0019\1\t\1'\3\16\0005\4\17\0=\0\18\4B\1\3\0016\1\a\0009\1\15\0019\1\t\1'\3\19\0005\4\20\0=\0\18\0045\5\"\0005\6\22\0005\a\21\0=\a\23\0065\a\24\0=\a\25\0065\a\26\0=\a\27\0065\a\28\0=\a\29\0065\a\31\0005\b\30\0=\b \a=\a!\6=\6#\5=\5$\4B\1\3\0016\1\a\0009\1\15\0019\1\t\1'\3%\0005\4&\0=\0\18\0045\0055\0005\6'\0005\a(\0=\a)\0065\a*\0=\a+\0065\a-\0005\b,\0=\b.\a=\a/\0065\a1\0005\b0\0=\b2\a5\b3\0=\b4\a=\a\25\6=\0066\5=\5$\4B\1\3\0016\1\a\0009\1\15\0019\0017\0015\0038\0B\1\2\0016\1\a\0009\0019\0019\1:\1'\3;\0005\4?\0006\5\a\0009\0059\0059\5<\5'\a=\0005\b>\0B\5\3\2=\5@\0043\5A\0=\5B\4B\1\3\0016\1\0\0'\3C\0B\1\2\0026\2\0\0'\4D\0B\2\2\0029\3\2\0015\5H\0005\6F\0003\aE\0=\aG\6=\6I\0059\6J\0019\6K\0069\6L\0065\bN\0009\tJ\0019\tM\t)\vüÿB\t\2\2=\tO\b9\tJ\0019\tM\t)\v\4\0B\t\2\2=\tP\b9\tJ\0019\tQ\tB\t\1\2=\tR\b9\tJ\0019\tS\tB\t\1\2=\tT\b9\tJ\0019\tU\t5\vV\0B\t\2\2=\tW\b9\tJ\0013\vX\0005\fY\0B\t\3\2=\tZ\b9\tJ\0013\v[\0005\f\\\0B\t\3\2=\t]\bB\6\2\2=\6J\0059\6\t\0019\6^\0064\b\3\0005\t_\0>\t\1\b5\t`\0>\t\2\b4\t\3\0005\na\0>\n\1\t5\nb\0>\n\2\tB\6\3\2=\6^\5B\3\2\0012\0\0€K\0\1\0\1\0\1\tname\tpath\1\0\1\tname\vbuffer\1\0\1\tname\fluasnip\1\0\1\tname\rnvim_lsp\fsources\f<S-Tab>\1\3\0\0\6i\6s\0\n<Tab>\1\3\0\0\6i\6s\0\t<CR>\1\0\1\vselect\2\fconfirm\n<C-e>\nabort\14<C-Space>\rcomplete\n<C-f>\n<C-b>\1\0\a\t<CR>\0\n<C-b>\0\n<C-f>\0\f<S-Tab>\0\n<C-e>\0\14<C-Space>\0\n<Tab>\0\16scroll_docs\vinsert\vpreset\fmapping\fsnippet\1\0\3\fsources\0\fmapping\0\fsnippet\0\vexpand\1\0\1\vexpand\0\0\fluasnip\bcmp\rcallback\0\ngroup\1\0\2\rcallback\0\ngroup\0\1\0\1\nclear\2\18UserLspConfig\24nvim_create_augroup\14LspAttach\24nvim_create_autocmd\bapi\1\b\0\0\thtml\ncssls\nts_ls\vlua_ls\fpyright\ngopls\18rust_analyzer\venable\18rust-analyzer\1\0\1\18rust-analyzer\0\rautoself\1\0\1\venable\2\15autoimport\1\0\2\rautoself\0\15autoimport\0\1\0\1\venable\2\ncargo\17buildScripts\1\0\1\17buildScripts\0\1\0\1\venable\2\14procMacro\1\0\1\venable\2\ncheck\1\0\1\fcommand\vclippy\1\0\5\14procMacro\0\15completion\0\ncargo\0\16checkOnSave\2\ncheck\0\1\0\2\17capabilities\0\rsettings\0\18rust_analyzer\rsettings\bLua\1\0\1\bLua\0\16diagnostics\fglobals\1\0\1\fglobals\0\1\2\0\0\bvim\thint\1\0\6\15arrayIndex\fDisable\14semicolon\fDisable\fsetType\1\14paramType\2\14paramName\fDisable\venable\2\rcodeLens\1\0\1\venable\2\15completion\1\0\1\16callSnippet\fReplace\14workspace\1\0\5\15completion\0\thint\0\14workspace\0\rcodeLens\0\16diagnostics\0\1\0\1\20checkThirdParty\1\1\0\2\17capabilities\0\rsettings\0\vlua_ls\17capabilities\1\0\1\17capabilities\0\6*\blsp\25default_capabilities\17cmp_nvim_lsp\17virtual_text\1\0\3\vsource\fif_many\vprefix\bâ—\fspacing\3\4\1\0\4\18severity_sort\2\14underline\2\17virtual_text\0\21update_in_insert\1\vconfig\15diagnostic\bvim\21ensure_installed\1\0\1\21ensure_installed\0\1\a\0\0\thtml\ncssls\nts_ls\vlua_ls\fpyright\ngopls\20mason-lspconfig\nsetup\nmason\frequire\0" },
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/mason-lspconfig.nvim",
    url = "https://github.com/mason-org/mason-lspconfig.nvim"
  },
  ["mason.nvim"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/mason.nvim",
    url = "https://github.com/mason-org/mason.nvim"
  },
  ["nvim-cmp"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/nvim-cmp",
    url = "https://github.com/hrsh7th/nvim-cmp"
  },
  ["nvim-lspconfig"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/nvim-lspconfig",
    url = "https://github.com/neovim/nvim-lspconfig"
  },
  ["nvim-treesitter"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/nvim-treesitter",
    url = "https://github.com/nvim-treesitter/nvim-treesitter"
  },
  ["packer.nvim"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/packer.nvim",
    url = "https://github.com/wbthomason/packer.nvim"
  },
  playground = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/playground",
    url = "https://github.com/nvim-treesitter/playground"
  },
  ["plenary.nvim"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/plenary.nvim",
    url = "https://github.com/nvim-lua/plenary.nvim"
  },
  ["rose-pine"] = {
    config = { "\27LJ\2\n>\0\0\3\0\3\0\0056\0\0\0009\0\1\0'\2\2\0B\0\2\1K\0\1\0\31colorscheme rose-pine-moon\bcmd\bvim\0" },
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/rose-pine",
    url = "https://github.com/rose-pine/neovim"
  },
  ["solarized-osaka.nvim"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/solarized-osaka.nvim",
    url = "https://github.com/craftzdog/solarized-osaka.nvim"
  },
  ["telescope.nvim"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/telescope.nvim",
    url = "https://github.com/nvim-telescope/telescope.nvim"
  },
  undotree = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/undotree",
    url = "https://github.com/mbbill/undotree"
  },
  ["vim-airline"] = {
    loaded = false,
    needs_bufread = false,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/opt/vim-airline",
    url = "https://github.com/vim-airline/vim-airline"
  },
  ["vim-be-good"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/vim-be-good",
    url = "https://github.com/ThePrimeagen/vim-be-good"
  },
  ["vim-fugitive"] = {
    loaded = true,
    path = "/Users/adrien/.local/share/nvim/site/pack/packer/start/vim-fugitive",
    url = "https://github.com/tpope/vim-fugitive"
  }
}

time([[Defining packer_plugins]], false)
-- Config for: mason-lspconfig.nvim
time([[Config for mason-lspconfig.nvim]], true)
try_loadstring("\27LJ\2\n@\0\0\3\0\5\0\a6\0\0\0009\0\1\0009\0\2\0009\0\3\0005\2\4\0B\0\2\1K\0\1\0\1\0\1\nasync\2\vformat\bbuf\blsp\bvimŠ\a\1\1\b\0&\0—\0015\1\1\0009\2\0\0=\2\2\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\a\0006\6\3\0009\6\b\0069\6\0\0069\6\t\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\n\0006\6\3\0009\6\b\0069\6\0\0069\6\v\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\f\0006\6\3\0009\6\b\0069\6\0\0069\6\r\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\14\0006\6\3\0009\6\b\0069\6\0\0069\6\15\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\16\0006\6\3\0009\6\b\0069\6\0\0069\6\17\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\18\0006\6\3\0009\6\b\0069\6\0\0069\6\19\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\20\0'\5\21\0006\6\3\0009\6\b\0069\6\0\0069\6\22\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\23\0006\6\3\0009\6\b\0069\6\0\0069\6\24\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\25\0006\6\3\0009\6\b\0069\6\0\0069\6\26\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\27\0003\6\28\0\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\29\0006\6\3\0009\6\30\0069\6\31\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5 \0006\6\3\0009\6\30\0069\6!\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5\"\0006\6\3\0009\6\30\0069\6#\6\18\a\1\0B\2\5\0016\2\3\0009\2\4\0029\2\5\2'\4\6\0'\5$\0006\6\3\0009\6\30\0069\6%\6\18\a\1\0B\2\5\1K\0\1\0\15setloclist\14<leader>q\15open_float\14<leader>e\14goto_next\a]d\14goto_prev\15diagnostic\a[d\0\15<leader>cf\vrename\15<leader>rn\16code_action\15<leader>ca\19signature_help\n<C-k>\6i\nhover\6K\20type_definition\agt\15references\agr\19implementation\agi\16declaration\agD\15definition\blsp\agd\6n\bset\vkeymap\bvim\vbuffer\1\0\2\vsilent\2\vbuffer\0\bbuf-\0\1\4\1\2\0\5-\1\0\0009\1\0\0019\3\1\0B\1\2\1K\0\1\0\2À\tbody\15lsp_expandš\1\0\1\3\2\4\0\21-\1\0\0009\1\0\1B\1\1\2\15\0\1\0X\2\4€-\1\0\0009\1\1\1B\1\1\1X\1\v€-\1\1\0009\1\2\1B\1\1\2\15\0\1\0X\2\4€-\1\1\0009\1\3\1B\1\1\1X\1\2€\18\1\0\0B\1\1\1K\0\1\0\1À\2À\19expand_or_jump\23expand_or_jumpable\21select_next_item\fvisibleŽ\1\0\1\4\2\4\0\23-\1\0\0009\1\0\1B\1\1\2\15\0\1\0X\2\4€-\1\0\0009\1\1\1B\1\1\1X\1\r€-\1\1\0009\1\2\1)\3ÿÿB\1\2\2\15\0\1\0X\2\5€-\1\1\0009\1\3\1)\3ÿÿB\1\2\1X\1\2€\18\1\0\0B\1\1\1K\0\1\0\1À\2À\tjump\rjumpable\21select_prev_item\fvisibleÄ\16\1\0\r\0c\0¨\0016\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\0016\0\0\0'\2\3\0B\0\2\0029\0\2\0005\2\5\0005\3\4\0=\3\6\2B\0\2\0016\0\a\0009\0\b\0009\0\t\0005\2\n\0005\3\v\0=\3\f\2B\0\2\0016\0\0\0'\2\r\0B\0\2\0029\0\14\0B\0\1\0026\1\a\0009\1\15\0019\1\t\1'\3\16\0005\4\17\0=\0\18\4B\1\3\0016\1\a\0009\1\15\0019\1\t\1'\3\19\0005\4\20\0=\0\18\0045\5\"\0005\6\22\0005\a\21\0=\a\23\0065\a\24\0=\a\25\0065\a\26\0=\a\27\0065\a\28\0=\a\29\0065\a\31\0005\b\30\0=\b \a=\a!\6=\6#\5=\5$\4B\1\3\0016\1\a\0009\1\15\0019\1\t\1'\3%\0005\4&\0=\0\18\0045\0055\0005\6'\0005\a(\0=\a)\0065\a*\0=\a+\0065\a-\0005\b,\0=\b.\a=\a/\0065\a1\0005\b0\0=\b2\a5\b3\0=\b4\a=\a\25\6=\0066\5=\5$\4B\1\3\0016\1\a\0009\1\15\0019\0017\0015\0038\0B\1\2\0016\1\a\0009\0019\0019\1:\1'\3;\0005\4?\0006\5\a\0009\0059\0059\5<\5'\a=\0005\b>\0B\5\3\2=\5@\0043\5A\0=\5B\4B\1\3\0016\1\0\0'\3C\0B\1\2\0026\2\0\0'\4D\0B\2\2\0029\3\2\0015\5H\0005\6F\0003\aE\0=\aG\6=\6I\0059\6J\0019\6K\0069\6L\0065\bN\0009\tJ\0019\tM\t)\vüÿB\t\2\2=\tO\b9\tJ\0019\tM\t)\v\4\0B\t\2\2=\tP\b9\tJ\0019\tQ\tB\t\1\2=\tR\b9\tJ\0019\tS\tB\t\1\2=\tT\b9\tJ\0019\tU\t5\vV\0B\t\2\2=\tW\b9\tJ\0013\vX\0005\fY\0B\t\3\2=\tZ\b9\tJ\0013\v[\0005\f\\\0B\t\3\2=\t]\bB\6\2\2=\6J\0059\6\t\0019\6^\0064\b\3\0005\t_\0>\t\1\b5\t`\0>\t\2\b4\t\3\0005\na\0>\n\1\t5\nb\0>\n\2\tB\6\3\2=\6^\5B\3\2\0012\0\0€K\0\1\0\1\0\1\tname\tpath\1\0\1\tname\vbuffer\1\0\1\tname\fluasnip\1\0\1\tname\rnvim_lsp\fsources\f<S-Tab>\1\3\0\0\6i\6s\0\n<Tab>\1\3\0\0\6i\6s\0\t<CR>\1\0\1\vselect\2\fconfirm\n<C-e>\nabort\14<C-Space>\rcomplete\n<C-f>\n<C-b>\1\0\a\t<CR>\0\n<C-b>\0\n<C-f>\0\f<S-Tab>\0\n<C-e>\0\14<C-Space>\0\n<Tab>\0\16scroll_docs\vinsert\vpreset\fmapping\fsnippet\1\0\3\fsources\0\fmapping\0\fsnippet\0\vexpand\1\0\1\vexpand\0\0\fluasnip\bcmp\rcallback\0\ngroup\1\0\2\rcallback\0\ngroup\0\1\0\1\nclear\2\18UserLspConfig\24nvim_create_augroup\14LspAttach\24nvim_create_autocmd\bapi\1\b\0\0\thtml\ncssls\nts_ls\vlua_ls\fpyright\ngopls\18rust_analyzer\venable\18rust-analyzer\1\0\1\18rust-analyzer\0\rautoself\1\0\1\venable\2\15autoimport\1\0\2\rautoself\0\15autoimport\0\1\0\1\venable\2\ncargo\17buildScripts\1\0\1\17buildScripts\0\1\0\1\venable\2\14procMacro\1\0\1\venable\2\ncheck\1\0\1\fcommand\vclippy\1\0\5\14procMacro\0\15completion\0\ncargo\0\16checkOnSave\2\ncheck\0\1\0\2\17capabilities\0\rsettings\0\18rust_analyzer\rsettings\bLua\1\0\1\bLua\0\16diagnostics\fglobals\1\0\1\fglobals\0\1\2\0\0\bvim\thint\1\0\6\15arrayIndex\fDisable\14semicolon\fDisable\fsetType\1\14paramType\2\14paramName\fDisable\venable\2\rcodeLens\1\0\1\venable\2\15completion\1\0\1\16callSnippet\fReplace\14workspace\1\0\5\15completion\0\thint\0\14workspace\0\rcodeLens\0\16diagnostics\0\1\0\1\20checkThirdParty\1\1\0\2\17capabilities\0\rsettings\0\vlua_ls\17capabilities\1\0\1\17capabilities\0\6*\blsp\25default_capabilities\17cmp_nvim_lsp\17virtual_text\1\0\3\vsource\fif_many\vprefix\bâ—\fspacing\3\4\1\0\4\18severity_sort\2\14underline\2\17virtual_text\0\21update_in_insert\1\vconfig\15diagnostic\bvim\21ensure_installed\1\0\1\21ensure_installed\0\1\a\0\0\thtml\ncssls\nts_ls\vlua_ls\fpyright\ngopls\20mason-lspconfig\nsetup\nmason\frequire\0", "config", "mason-lspconfig.nvim")
time([[Config for mason-lspconfig.nvim]], false)
-- Config for: fluxme.nvim
time([[Config for fluxme.nvim]], true)
try_loadstring("\27LJ\2\n{\0\0\3\0\4\0\a6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\3\0B\0\2\1K\0\1\0\1\0\5\ftimeout\3¸\23\nwidth\3(\fmessage\17Flux me now!\vheight\3\6\vborder\frounded\nsetup\vfluxme\frequire\0", "config", "fluxme.nvim")
time([[Config for fluxme.nvim]], false)
-- Config for: rose-pine
time([[Config for rose-pine]], true)
try_loadstring("\27LJ\2\n>\0\0\3\0\3\0\0056\0\0\0009\0\1\0'\2\2\0B\0\2\1K\0\1\0\31colorscheme rose-pine-moon\bcmd\bvim\0", "config", "rose-pine")
time([[Config for rose-pine]], false)

_G._packer.inside_compile = false
if _G._packer.needs_bufread == true then
  vim.cmd("doautocmd BufRead")
end
_G._packer.needs_bufread = false

if should_profile then save_profiles() end

end)

if not no_errors then
  error_msg = error_msg:gsub('"', '\\"')
  vim.api.nvim_command('echohl ErrorMsg | echom "Error in packer_compiled: '..error_msg..'" | echom "Please check your config for correctness" | echohl None')
end
