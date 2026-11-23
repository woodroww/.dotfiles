-- https://github.com/mhinz/vim-startify
-- https://www.coolgenerator.com/ascii-text-generator

-- let g:startify_custom_header = ['    Neovim']

vim.cmd [[
let g:startify_custom_header = [
\ '      ::::    ::: :::::::::: ::::::::  :::     ::: :::::::::::   :::   ::: ',
\ '     :+:+:   :+: :+:       :+:    :+: :+:     :+:     :+:      :+:+: :+:+: ',
\ '    :+:+:+  +:+ +:+       +:+    +:+ +:+     +:+     +:+     +:+ +:+:+ +:+ ',
\ '   +#+ +:+ +#+ +#++:++#  +#+    +:+ +#+     +:+     +#+     +#+  +:+  +#+  ',
\ '  +#+  +#+#+# +#+       +#+    +#+  +#+   +#+      +#+     +#+       +#+   ',
\ ' #+#   #+#+# #+#       #+#    #+#   #+#+#+#       #+#     #+#       #+#    ',
\ '###    #### ########## ########      ###     ########### ###       ###     ',
\ ]

let g:startify_custom_header = [
\ '███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗',
\ '████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║',
\ '██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║',
\ '██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║',
\ '██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║',
\ '╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝',
\ ]

let g:startify_custom_header = [
\ '   ███▄    █ ▓█████  ▒█████   ██▒   █▓ ██▓ ███▄ ▄███▓',
\ '   ██ ▀█   █ ▓█   ▀ ▒██▒  ██▒▓██░   █▒▓██▒▓██▒▀█▀ ██▒',
\ '   ██  ▀█ ██▒▒███   ▒██░  ██▒ ▓██  █▒░▒██▒▓██    ▓██░',
\ '   ██▒  ▐▌██▒▒▓█  ▄ ▒██   ██░  ▒██ █░░░██░▒██    ▒██ ',
\ '   ██░   ▓██░░▒████▒░ ████▓▒░   ▒▀█░  ░██░▒██▒   ░██▒',
\ '    ▒░   ▒ ▒ ░░ ▒░ ░░ ▒░▒░▒░    ░ ▐░  ░▓  ░ ▒░   ░  ░',
\ '    ░░   ░ ▒░ ░ ░  ░  ░ ▒ ▒░    ░ ░░   ▒ ░░  ░      ░',
\ '     ░   ░ ░    ░   ░ ░ ░ ▒       ░░   ▒ ░░      ░   ',
\ '           ░    ░  ░    ░ ░        ░   ░         ░   ',
\ '                                  ░                  ',
\ ]


let g:startify_bookmarks = [
  \ '~/obsidian/hackthebox/offensive/outline.md'
	\ ]

let g:startify_commands = [
  \ {'t': ['Terminal', ':terminal']},
\]

let g:startify_lists = [
  \ { 'type': 'bookmarks', 'header': ['   Bookmarks']      },
	\ { 'type': 'files',     'header': ['   Recent:']            },
  \ { 'type': 'commands',  'header': ['   Commands:']       },
	\ ]

]]


-- ayu-dark '#0f1419'
-- vim.api.nvim_set_hl(0, 'StartifyHeader', { bg = '#0f1419', fg = '#fe8019' })
-- vim.api.nvim_set_hl(0, 'StartifySection', { bg = '#0f1419', fg = '#d5c4a1' })
-- tokyo-dark '#1d1f21'
-- vim.api.nvim_set_hl(0, 'StartifyHeader', { bg = '#1d1f21', fg = '#fe8019' })
-- vim.api.nvim_set_hl(0, 'StartifySection', { bg = '#1d1f21', fg = '#d5c4a1' })
