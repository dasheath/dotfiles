{ pkgs, ... }:

{
  home.packages = with pkgs; [
    xclip
    stow
    curl
    gnumake
    direnv
    tmux
    uv # python tooling
    clang # required for rust cargo
    
    # Devenv is a neat option for dev shells & project deps
    # See devenv.sh/getting-started/
    devenv

    # Yeah
    neovim
    
    # Font
    nerd-fonts.jetbrains-mono

    # Modern system packages
    # https://github.com/ibraheemdev/modern-unix
    ripgrep 
    fd     # like find
    eza    # like ls
    dust   # like du
    duf    # like df
    choose # like cut
    procs  # like ps
    ttop

    # TUIs for stuff
    lazygit     # git ui
    lazydocker  # docker ui

    # API Caller like Postman
    bruno
  ];
}

