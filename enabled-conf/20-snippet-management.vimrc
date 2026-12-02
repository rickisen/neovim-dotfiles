" lsp callable snippets --------------------------------------
lua << EOF

vim.keymap.set({ "i", "s" }, "<C-e>", function()
  if vim.snippet.active({ direction = 1 }) then
    vim.snippet.jump(1)
  end
end, { desc = "Next snippet placeholder" })

EOF

" ultisnips --------------------------------------------------
let g:UltiSnipsJumpForwardTrigger="<c-b>"
let g:UltiSnipsJumpBackwardTrigger="<c-p>"


" Aperently keyboards differ on osx and linux
if system('uname -s') == "Darwin\n"
  let g:UltiSnipsExpandTrigger="<c-@>"
else
  let g:UltiSnipsExpandTrigger="<c-space>"
endif
" let g:UltiSnipsSnippetDirectories = ['~/.config/nvim/UltiSnips', '~/.config/nvim/plugged/vim-snippets/UltiSnips']
let g:UltiSnipsSnippetDirectories = ["UltiSnips"]
