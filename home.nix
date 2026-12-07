# ~/.config/home-manager/home.nix
# User-level config mirroring your Arch dotfiles (~/Git/dots).
#
# Apply: home-manager switch

{ pkgs, config, ... }:

{
  home.username = "jane";
  home.homeDirectory = "/home/jane";
  home.stateVersion = "26.11";

  # ============================================================
  # Home packages (user profile)
  # ============================================================
  home.packages = with pkgs; [
    zsh starship zoxide fzf eza fastfetch
    tmux git kitty yazi fcitx5 bun
  ];

  # ============================================================
  # Zsh + Oh My Zsh
  # Sources ~/.config/zsh/{env,init,aliases,functions,...}
  # linked from your dots repo via ./link.zsh
  # ============================================================
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      path = "${config.home.homeDirectory}/.config/zsh/history";
      size = 10000;
      save = 10000;
    };
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git" "sudo" "colored-man-pages" "history-substring-search"
        "command-not-found" "zsh-autosuggestions" "fast-syntax-highlighting"
      ];
      theme = "";
    };
    sessionVariables = {
      EDITOR = "nvim";
      PATH = "${config.home.homeDirectory}/.local/bin:${builtins.getEnv "PATH"}";
    };
  };

  # ============================================================
  # Starship prompt (noctalia palette)
  # ============================================================
  programs.starship.enable = true;

  # ============================================================
  # Kitty terminal (noctalia theme)
  # ============================================================
  programs.kitty.enable = true;

  # ============================================================
  # Neovim
  # ============================================================
  programs.neovim = { enable = true; defaultEditor = true; };

  # ============================================================
  # Tmux
  # ============================================================
  programs.tmux.enable = true;

  # ============================================================
  # Git
  # ============================================================
  programs.git = {
    enable = true;
    settings.user.name = "jane";
    settings.user.email = "jane@localhost";
  };

  # ============================================================
  # fcitx5 input method (your Arch environment.d/fcitx.conf)
  # ============================================================
  home.sessionVariables = {
    INPUT_METHOD = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
    SDL_IM_MODULE = "fcitx";
    GDK_BACKEND = "wayland,x11";
    QT_QPA_PLATFORMTHEME = "qt6ct";
    QT_QPA_PLATFORM = "wayland";
    QT_STYLE_OVERRIDE = "kvantum";
    SDL_VIDEODRIVER = "wayland";
    MOZ_ENABLE_WAYLAND = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    OZONE_PLATFORM = "wayland";
    XDG_SESSION_TYPE = "wayland";
    GSK_RENDERER = "gl";
    GDK_WAYLAND_DISABLE = "ext_background_effect_manager_v1";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_DESKTOP = "Hyprland";
    TERMINAL = "kitty";
    XCOMPOSEFILE = "~/.XCompose";
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "22";
  };
}