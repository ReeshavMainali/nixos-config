{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should manage
  home.username = "reeves";
  home.homeDirectory = "/home/reeves";

  # Packages to install for your user
  home.packages = with pkgs; [
    
    # Development tools
    python310
    mongodb-tools
    pyenv 
    mongodb-compass
    code-nautilus
    
    # Code editors
    vscode 
    
    # Terminal tools
    ripgrep
    fd
    eza
    bat
    fzf
    
    # Git tools
    gh
    lazygit
    
    # Gaming
    mangohud
    vesktop
    lutris
    protonup-qt
    wineWowPackages.full
    prismlauncher
    heroic
    adwsteamgtk
    
    # Web browsers
    vivaldi
    vivaldi-ffmpeg-codecs
    
    # Misc
    fastfetch
    resources
    gapless
    showtime
    ani-cli
    dconf-editor
    neo
    
    # Gnome
    gnome-tweaks
    gnome-extension-manager
    
    # Power Management
    auto-cpufreq
    
    # QT Themeing
    libsForQt5.qt5ct
    kdePackages.qt6ct
    kdePackages.qtstyleplugin-kvantum
    libsForQt5.qtstyleplugin-kvantum
    
    # Icon Pack
    papirus-icon-theme

    # GTK3 Theme  
    adw-gtk3

    # Graphics Apps
    kdePackages.kdenlive
    gimp3-with-plugins

    # Fonts
    nerd-fonts.comic-shanns-mono
    nerd-fonts.jetbrains-mono
    font-awesome

    # Shell Plugins
    zsh-syntax-highlighting
    zsh-autocomplete

    # Audio
    easyeffects

    # Gnome Extensions
    gnomeExtensions.just-perfection
    gnomeExtensions.search-light
    gnomeExtensions.fuzzy-app-search
    gnomeExtensions.appindicator
    gnomeExtensions.clipboard-indicator
  ];

  # Git configuration
  programs.git = {
    enable = true;
    userName = "Reeshav Mainali";
    userEmail = "reeshavmainali12@gmail.com";
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };

  # Bash configuration (or use programs.zsh if you prefer)
  programs.zsh = {
    enable = true;
    syntaxHighlighting.enable = true;
    enableCompletion = true;
    shellAliases = {
      ll = "eza -la";
      ls = "eza --grid --icons --hyperlink";
      cat = "bat";
      gs = "git status";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#zenbook";
      bootclean = "sudo nix-collect-garbage -d";
      update = "sudo nixos-rebuild switch --recreate-lock-file --flake ~/nixos-config#zenbook";
      av = "source .venv/bin/activate";
      run = "python app.py";
    };
  };


  # VS Code settings
  programs.vscode = {
    enable = true;
    package = pkgs.vscode; 
    profiles.default.extensions = with pkgs.vscode-extensions;
    [
      # Python & data science
      ms-python.python
      ms-python.vscode-pylance
      ms-python.debugpy
      ms-toolsai.jupyter
      ms-toolsai.jupyter-keymap
      ms-toolsai.jupyter-renderers
      ms-toolsai.vscode-jupyter-cell-tags
      ms-toolsai.vscode-jupyter-slideshow

      # Django
      batisteo.vscode-django

      # Nix
      bbenoist.nix

      # Web / frontend
      bradlc.vscode-tailwindcss
      christian-kohler.path-intellisense
      ecmel.vscode-html-css
      esbenp.prettier-vscode
      formulahendry.auto-close-tag
      formulahendry.auto-rename-tag
      formulahendry.code-runner
      ritwickdey.liveserver

      # Git / GitHub
      eamodio.gitlens
      ms-vsliveshare.vsliveshare

      # Utilities
      christian-kohler.path-intellisense
      mechatroner.rainbow-csv
      tomoki1207.pdf
      njpwerner.autodocstring

      # Java / Maven / Gradle
      redhat.java
      vscjava.vscode-gradle
      vscjava.vscode-java-debug
      vscjava.vscode-java-dependency
      vscjava.vscode-java-pack
      vscjava.vscode-java-test
      vscjava.vscode-maven

      # Themes & icons
      pkief.material-icon-theme
      zhuangtongfa.material-theme
      mskelton.one-dark-theme

      # Markdown & preview
      shd101wyy.markdown-preview-enhanced
      yzhang.markdown-all-in-one

      # VS Code experiments / intellicode
      visualstudioexptteam.vscodeintellicode
      visualstudioexptteam.intellicode-api-usage-examples
    ];
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    plugins = with pkgs.vimPlugins; [
      nvim-tree-lua
      nvim-treesitter
      elixir-tools-nvim
      nvchad-ui
      catppuccin-nvim
    ];
  };

  # Gnome Extensions settings
  dconf.enable = true;
  dconf.settings = {
    "org/gnome/shell" = {
      # This is crucial: set to false to allow user extensions (which home-manager manages)
      disable-user-extensions = false;

      # List of UUIDs for all extensions you want to be enabled
      enabled-extensions = with pkgs.gnomeExtensions; [
        just-perfection.extensionUuid
        search-light.extensionUuid
        fuzzy-app-search.extensionUuid
        appindicator.extensionUuid
        clipboard-indicator.extensionUuid
      ];
    };
  };
  

  # Theming
  # Enable GTK theming configuration
  gtk.enable = true;

  # Set the GTK 3/4 theme. 
  gtk.theme = {
    name = "Adw-gtk3";
    package = pkgs.adw-gtk3;
  };

  # Set the Icon Theme
  gtk.iconTheme = {
    name = "Papirus";
    package = pkgs.papirus-icon-theme;
  };

  # Set the Cursor Theme
  home.pointerCursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24; # or 32, 48, etc.
    gtk.enable = true;
    x11.enable = true;
  };
  
  # Optional: Ensure the GTK cursor theme is also set (for compatibility)
  gtk.cursorTheme = {
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
  };


  programs.starship.enable = true;

  # Hint electron app to use wayland
  home.sessionVariables.NIXOS_OZONE_WL = "1";

  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;

  # This value determines the Home Manager release compatibility
  home.stateVersion = "25.05";
}