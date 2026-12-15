# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-syntax-highlighting zsh-autosuggestions gh nvm npm pip bun brew aliases command-not-found)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias update="sudo pacman -Syu"
alias yupdate="yay -Syu"
alias c="clear"
alias cd="z"
alias cdc="z && clear"
alias wget="wget2 -c"
alias lsh="colorls -A -x"
alias ls="colorls -x"
alias cat="bat --color=always"
alias fsearch="fzf -m --preview='bat --color=always {}' | xargs -r nvim"
alias search="fzf -m --preview='bat --color=always {}'"
alias Desktop="cd ~/Desktop"
alias Downloads="cd ~/Downloads"
pc() {
	if [ $# -eq 0 ]; then
		echo "Usage: pc <package1> <package2> ..."
		return 1
	fi
	sudo pacman -S "$@"
}
pcr() {
	if [ $# -eq 0 ]; then
		echo "Usage: pcr <package1> <package2> ..."
		return 1
	fi
	sudo pacman -Rns "$@"
}
yy() {
	if [ $# -eq 0 ]; then
		echo "Usage: yy <package1> <package2> ..."
		return 1
	fi
	yay -S "$@"
}
yyr() {
	if [ $# -eq 0 ]; then
		echo "Usage: yyr <package1> <package2> ..."
		return 1
	fi
	yay -Rns "$@"
}

# Arch Linux required packages for this config:
# pacman: zsh colorls bat fzf zoxide atuin go tmuxifier bun nvm brew neovim
# AUR: colorls tmuxifier linuxbrew (if not installed by other means)
if [ -d "/home/linuxbrew/.linuxbrew" ]; then
	eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi
if [ -f ~/.dir_colors/dircolors ]; then
	eval "$(dircolors ~/.dir_colors/dircolors)"
fi

if command -v tmux &>/dev/null && [ -z "$TMUX" ]; then
	tmux attach-session -t default || tmux new-session -s default
fi

# bun completions
if [ -s "$HOME/.bun/_bun" ]; then
	source "$HOME/.bun/_bun"
fi

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export PATH="$HOME/.tmuxifier/bin:$PATH"
if command -v tmuxifier &>/dev/null; then
	eval "$(tmuxifier init -)"
fi
export PATH="$HOME/.local/bin:$PATH"
if [ -f "$HOME/.fzf.zsh" ]; then
	source "$HOME/.fzf.zsh"
fi

# Prefer singular secrets filename used by some setups, fall back to
# the stow-managed `~/.zsh_secrets` if present.
if [ -f "${HOME}/.zsh_secret" ]; then
	source "${HOME}/.zsh_secret"
elif [ -f "${HOME}/.zsh_secrets" ]; then
	source "${HOME}/.zsh_secrets"
fi
# If a GEMINI_API_KEY was set in the secrets file, export it so child
# processes (terminal, nvim, etc.) inherit it.
if [[ -n "${GEMINI_API_KEY-}" ]]; then
	export GEMINI_API_KEY
fi
eval "$(zoxide init zsh)"

if [ -f "$HOME/.atuin/bin/env" ]; then
	. "$HOME/.atuin/bin/env"
fi

if command -v atuin &>/dev/null; then
	eval "$(atuin init zsh)"
fi
if command -v cpg &>/dev/null; then
	alias cp='/usr/local/bin/cpg -g'
fi
if command -v mvg &>/dev/null; then
	alias mv='/usr/local/bin/mvg -g'
fi

export PATH="$HOME/.local/share/gem/ruby/3.4.0/bin:$PATH"
export PATH=$PATH:/usr/bin
export PATH="$HOME/.cargo/bin:$PATH"
export ELECTRON_ENABLE_WAYLAND=1

export JAVA_HOME=/usr/lib/jvm/default
export PATH=$JAVA_HOME/bin:$PATH
export PATH="$HOME/.config/composer/vendor/bin:$PATH"

export HOMEBREW_NO_ENV_HINTS=1
export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim
export XAUTHORITY="$HOME/.Xauthority"
# sudo nvim now shares your config via /root/.config/nvim symlink + Wayland/X11
# clipboard passthrough via /etc/sudoers.d/99-nvim-wayland-clipboard.
# Preferred way to edit root files (runs nvim as YOU = 100% config + clipboard):
#   sudoedit /etc/hosts  (or: sudo -e /etc/hosts)
alias se='sudoedit'
alias svim='sudoedit'
# Fallback for when you really need root nvim (e.g. browsing dirs as root):
snvim() { sudo nvim "$@"; }
export CHROME_EXECUTABLE="/usr/bin/google-chrome-stable"

# End of LM Studio CLI section
export GHIDRA_INSTALL_DIR=/opt/ghidra
export ANDROID_HOME=/home/amine/Android/Sdk
export PATH=$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH
