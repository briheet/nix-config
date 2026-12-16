-- Completion menu: LSP, paths, snippets, buffer words.
-- Keys (super-tab preset): <Tab> accept (or jump snippet / insert tab), <S-Tab> snippet back,
-- <C-n>/<C-p> or <Up>/<Down> move, <C-space> open, <C-e> close.
return {
  "saghen/blink.cmp",
  version = "1.*", -- v1 stable; uses a prebuilt fuzzy matcher for the release tag
  event = "InsertEnter",
  opts = {
    keymap = { preset = "super-tab" },
    completion = { documentation = { auto_show = true } },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
    -- Pure-Lua fuzzy matcher: skips downloading/verifying the prebuilt Rust
    -- binary, whose checksum check is buggy (fails on a byte-identical hash with
    -- a trailing newline). Slightly slower on huge lists; unnoticeable in use.
    fuzzy = { implementation = "lua" },
  },
}
