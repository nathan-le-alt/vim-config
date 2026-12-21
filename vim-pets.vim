" Default animal when running :Pets with no arguments (default: 'dog')
let g:pets_default_pet = 'cat'

" Prevent pets from leaving after ~10 minutes (1 = enabled, 0 = stay forever)
let g:pets_lifetime_enable = 1

" Toggle whether new pets are automatically born in the garden (1 = enabled, 0 = disabled)
let g:pets_birth_enable = 1

" Resize the garden window (defaults: &columns/2 and &lines/3)
let g:pets_garden_width = 20
let g:pets_garden_height = 5

" Anchor position: 'topleft', 'topright', 'botleft', or 'botright'
let g:pets_garden_pos = [&lines - &cmdheight - 1, &columns - 1, 'botright']


augroup AutoStartPets
  autocmd!
  autocmd VimEnter * if exists(':Pets') | silent! Pets dog | endif
augroup END
