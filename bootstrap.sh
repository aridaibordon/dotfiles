SHELL_CMD=$(ps -p $$ -o comm= | tr -d '[:space:]')

function load_dotfiles() {
  if [ -d "$SHELL_CMD" ]; then
    stow --no-folding --override -n -t ~/ "$SHELL_CMD"
  else
    echo "Configurations files for $SHELL_CMD not provided."
  fi

  cd config
  for dir in */; do
    rm -r ~/.config/$dir
    mkdir -p ~/.config/$dir
    stow --no-folding --override -n -t ~/.config/$dir ${dir//\//}
  done

  cd ..
}

function configure_home() {
  mkdir -p ~/Data
  mkdir -p ~/Projects
}

if [[ "$1" != "--force" && "$1" != "-f" ]]; then
  read -p "This may overwrite existing files in your home directory. Are you sure? (y/n) " -n 1
  echo ""
  if ! [[ $REPLY =~ ^[Yy]$ ]]; then
    return
  fi
fi

load_dotfiles
configure_home

if [[ $(uname) == "Darwin" ]]; then
  cd .macos
  for dir in */; do
    mkdir -p ~/.config/$dir
    stow --no-folding --override -n -t ~/.config/$dir ${dir//\//}
  done
fi 

unset load_dotfiles
unset configure_home
