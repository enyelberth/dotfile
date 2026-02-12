echo '
$$$$$$$$\ $$\   $$\ $$$$$$$$\  $$$$$$\  $$\   $$\ $$$$$$$$\ $$$$$$$$\  $$$$$$\  $$\   $$\ $$\       $$$$$$$$\ 
\__$$  __|$$ |  $$ |$$  _____|$$  __$$\ $$$\  $$ |$$  _____|$$  _____|$$  __$$\ $$ |  $$ |$$ |      \__$$  __|
   $$ |   $$ |  $$ |$$ |      $$ /  $$ |$$$$\ $$ |$$ |      $$ |      $$ /  $$ |$$ |  $$ |$$ |         $$ |   
   $$ |   $$$$$$$$ |$$$$$\    $$ |  $$ |$$ $$\$$ |$$$$$\    $$$$$\    $$$$$$$$ |$$ |  $$ |$$ |         $$ |   
   $$ |   $$  __$$ |$$  __|   $$ |  $$ |$$ \$$$$ |$$  __|   $$  __|   $$  __$$ |$$ |  $$ |$$ |         $$ |   
   $$ |   $$ |  $$ |$$ |      $$ |  $$ |$$ |\$$$ |$$ |      $$ |      $$ |  $$ |$$ |  $$ |$$ |         $$ |   
   $$ |   $$ |  $$ |$$$$$$$$\  $$$$$$  |$$ | \$$ |$$$$$$$$\ $$ |      $$ |  $$ |\$$$$$$  |$$$$$$$$\    $$ |   
   \__|   \__|  \__|\________| \______/ \__|  \__|\________|\__|      \__|  \__| \______/ \________|   \__|   '
                                                                                                              
                                                                                                              
echo -e "\nEmpezemos con la instalacion 🔃"
                                                                                                              

install_with_apt() {
  sudo apt install kitty rofi fastfetch unrar-free bat fd-find ranger neovim variety duf fzf lazygit ripgrep zsh picom lsd zsh-syntax-highlighting zsh-autosuggestions cava redshift python3-pip python3-cffi python3-cairocffi python3-xcffib ffmpeg 7zip jq poppler-utils fd-find ripgrep fzf zoxide imagemagick pipx Mpdris2 iwd
  $HOME/.local/bin/uv tool update-shell
  source $HOME/.bashrc
  $HOME/.local/bin/uv tool install qtile
  pipx install qtile
  pipx inject qtile qtile-extras
  curl -LsSf https://astral.sh/uv/install.sh | sh

  local config_dir="/usr/share/xsessions/qtile.desktop"
  local source_dir="./qtile.desktop"
}

backup_and_copy() {
  local config_dir="$2"
  local source_dir="$1"

  if [ -d "$HOME"/"$source_dir" ]; then
    mv "$HOME"/"$source_dir" "$HOME"/"${source_dir}_bak"
  fi

  ln -s "$(pwd)"/"$source_dir" "$config_dir"
}

# Instalación de paquetes
if command -v apt >/dev/null 2>&1; then
  install_with_apt
elif command -v dnf >/dev/null 2>&1; then
  install_with_dnf
else
  echo "❌ no package manager found"
  exit 1
fi

#Cambiar a zsh si está instalado

read -p "¿Desea instalar la configuracion zshrc? [S/N] " resp
if [ "$resp" = "S" ] || [ "$resp" = "s" ]; then
  if command -v zsh >/dev/null 2>&1; then
    backup_and_copy "$HOME/.zshrc" "./.zshrc"
    sudo chsh -s "$(which zsh)" "$USER"
  fi
fi

# Copiar configuraciones
read -p "¿Desea instalar las configuraciones de la instalación? [S/N] " resp
if [ "$resp" = "S" ] || [ "$resp" = "s" ]; then

  backup_and_copy ".config/nvim" "$HOME/.config/"
  backup_and_copy ".config/qtile" "$HOME/.config/"
  backup_and_copy ".config/kitty" "$HOME/.config/"
  backup_and_copy ".config/rofi" "$HOME/.config/"
  backup_and_copy ".config/picom" "$HOME/.config/"
  backup_and_copy ".config/yazi" "$HOME/.config/"
  backup_and_copy ".config/zellij" "$HOME/.config/"
  backup_and_copy ".config/fastfetch" "$HOME/.config/"
  backup_and_copy ".config/clipcat" "$HOME/.config/"
  backup_and_copy "./background" "$(xdg-user-dir PICTURES)/"
  # backup_and_copy "$HOME/.mozilla/firefox/firefox-themes/userChrome.css" "./firefox/chrome/userChrome.css"
  #
fi
echo -e "\nInstalación completa ✅"