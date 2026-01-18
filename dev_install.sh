#!/bin/bash

rm ~/.zshrc
ln -s ~/projects/dotfiles/.zshrc ~/.zshrc


rm ~/.zprofile
ln -s ~/projects/dotfiles/.zprofile ~/.zprofile

# install brew
if ! hash brew
then
  /usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
  brew update
else
  printf "\e[93m%s\e[m\n" "You already have brew installed."
fi


printf "\e[93m%s\e[m\n" "Starting Brew Bundle Install"
brew bundle --file ./Brewfile
printf "\e[93m%s\e[m\n" "Brew Bundle Complete"



# Oh-my-zsh
printf "\e[93m%s\e[m\n" "Starting Oh-my-zsh"

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

printf "\e[93m%s\e[m\n" "Finished Oh-my-zsh"


printf "\e[93m%s\e[m\n" "Script Complete"