-- Leader key to <space>
vim.g.mapleader = " "

vim.keymap.set("n", "<leader>vv", ":Sex!<CR>") -- after choosing second file, press C-w + o to make it full screen
vim.keymap.set('n', '<leader>pv', ':Ex<CR><C-w>o', { silent = true })

-- remap :W to :w so that yk
vim.keymap.set("ca", "W", function()
  return vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "W" and "w" or "W"
end, { expr = true })

-- Keep page centered while scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")

-- I got the habit okay!!!
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<C-c>", "<Esc>")

-- Move selected lines up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Modify every instance of the word that im currently on
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Bracket pairs ()[]{} Quote pairs "" ''
-- vim.keymap.set("i", "(", "()<left>")
-- vim.keymap.set("i", "{", "{}<left>")
-- vim.keymap.set("i", "[", "[]<left>")

-- vim.keymap.set('i', '"', '""<Left>')
-- vim.keymap.set('i', "'", "''<Left>")

-- Disable arrow keys ONLY in normal mode ( This will really make you drip in coconut oil I swear )
vim.keymap.set('n', '<Up>', '<Nop>', { noremap = true })
vim.keymap.set('n', '<Down>', '<Nop>', { noremap = true })
vim.keymap.set('n', '<Left>', '<Nop>', { noremap = true })
vim.keymap.set('n', '<Right>', '<Nop>', { noremap = true })

vim.keymap.set("n", ";", ":")
