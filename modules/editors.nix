{ pkgs, ... }: {
  programs.vim = {
    enable = true;
    plugins = with pkgs.vimPlugins; [ vim-nix nord-vim vim-airline nerdtree ];
    settings = { number = true; relativenumber = true; };
    extraConfig = ''
      set mouse=a
      set clipboard=unnamedplus " Системный буфер обмена
      colorscheme nord
      set background=dark
      set termguicolors
      map <C-n> :NERDTreeToggle<CR>
      autocmd StdinReadPre * let s:std_in=1
      autocmd VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif
    '';
  };
}
