vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus" -- y/p use the macOS clipboard (deletes also overwrite it)
vim.opt.number = true         -- current line shows its absolute number
vim.opt.relativenumber = true -- other lines show their distance from it
vim.opt.signcolumn = "yes"    -- always reserve the git/diagnostic column so text never shifts
vim.opt.cursorline = true     -- only for the line number: the line itself is not marked
vim.opt.cursorlineopt = "number"
vim.opt.ignorecase = true     -- /foo matches Foo and FOO ...
vim.opt.smartcase = true      -- ... unless the search has a capital: /Foo matches only Foo
vim.opt.scrolloff = 999 -- keep the cursor centred; j/k scroll the text behind it
vim.opt.splitright = true -- :vsplit opens the new window on the right (and moves there)
vim.opt.splitbelow = true -- :split opens it below
vim.opt.equalalways = false -- a split only divides the current window; others keep their size (Ctrl-w = evens them)
vim.opt.cmdheight = 0 -- no command-line row (removes the gap above tmux); noice.nvim shows ':' as a popup instead
vim.opt.autoread = true -- reload a buffer when its file changed on disk (if it has no unsaved edits)

-- Trigger that reload on focus/buffer switch (autoread alone only acts on certain commands).
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "TermClose", "TermLeave" }, {
  callback = function()
    if vim.fn.mode() ~= "c" then vim.cmd.checktime() end
  end,
})
-- Open .parquet as a read-only text view, one field per line (duckdb comes from tools.nix).
vim.api.nvim_create_autocmd("BufReadCmd", {
  pattern = "*.parquet",
  callback = function(ev)
    local path = vim.fn.fnamemodify(ev.file, ":p"):gsub("'", "''")
    local out = vim.fn.systemlist({ "duckdb", "-line", "-c", "SELECT * FROM '" .. path .. "'" })
    vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, out)
    vim.bo[ev.buf].buftype = "nowrite"
    vim.bo[ev.buf].modifiable = false
  end,
})

vim.keymap.set("n", "<leader>\\", "<cmd>vsplit<cr>", { desc = "Split side by side" })
vim.keymap.set("n", "<leader>-", "<cmd>split<cr>", { desc = "Split below" })
vim.keymap.set("n", "<leader>wh", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<leader>wj", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { desc = "Window right" })

-- lazy.nvim: installs itself on first start, then plugins from lua/plugins/*.lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({ { "Failed to clone lazy.nvim:\n" .. out, "ErrorMsg" } }, true, {})
    return
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = { { import = "plugins" } },
  -- Pinned versions live in the repo; commit this file after :Lazy update.
  lockfile = vim.fn.expand("~/nix-config/modules/common/nvim/lazy-lock.json"),
  rocks = { enabled = false }, -- no plugin needs luarocks
  checker = { enabled = false },
  change_detection = { enabled = false }, -- config is a read-only nix symlink
})
