if [ -z "$TMUX" ]; then
    # Attach to existing session if exists, else create new
    tmux attach-session -t default &>/dev/null || tmux new-session -s default 
    # Exit the shell after tmux exits, so the terminal closes if tmux ends
    exit
fi

update_tmux_pwd() {
  if [ -n "$TMUX" ]; then
    tmux setenv -g TMUX_PWD "$PWD"
  fi
}
PROMPT_COMMAND="update_tmux_pwd; $PROMPT_COMMAND"

source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
#ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#363c75,italic'

# -----------------------------------------------------
# ALIASES
# -----------------------------------------------------

# -----------------------------------------------------
# General
# -----------------------------------------------------

export PATH="$HOME/.local/bin:/opt/gradle/gradle-9.0.0/bin:$HOME/ctf/TOOLS:$HOME/ctf/TOOLS/john/run:/opt/metasploit-framework/bin:/opt/arm/arm-gnu-toolchain-14.3.rel1-x86_64-aarch64-none-linux-gnu/bin:$PATH"
export PYTHONPATH="$PYTHONPATH:$HOME/ctf/TOOLS/"
export EDITOR=nvim
export CHROME_PASSWORD_STORE=basic

alias {v,nv}='nvim'
alias {x,q}='exit'
alias {n,p,f}f='fastfetch --logo ~/.cache/pokemon.txt'
# alias pokecache='pokemon-colorscripts --no-title -r 1-3 > ~/.cache/pokemon.txt && ~/scripts/pokefetch.py'
alias pokecache='pokemon-colorscripts --no-title -rn ditto,shroomish,caterpie,bellsprout,magnemite,omanyte,shuckle,mudkip,lotad,surskit,aron,trapinch,barboach,duskull,regirock,drifloon,litwick,fletchling,mimikyu,sandygast > ~/.cache/pokemon.txt && ~/scripts/pokefetch.py'
alias clear='clear && pokecache && ff'
alias cls='clear'
alias ls='eza --icons=always'
alias ll='eza -lah --icons=always'
alias lt='eza -a --tree --level=1 --icons=always'
alias {c,o,og,org}cat='/bin/cat'
alias shutdown='systemctl poweroff'
alias netrst='sudo systemctl restart NetworkManager'
alias dnsclear='sudo resolvectl flush-caches'
alias hservroute='sudo ip route add 192.168.1.201 dev homeserver && sudo ip route add 192.168.1.156 dev homeserver && sudo ip route add 192.168.1.160 dev homeserver && sudo ip route add 192.168.1.200 dev homeserver && sudo ip route add 192.168.1.1 dev homeserver && sudo ip route add 192.168.1.164 dev homeserver && sudo ip route add 192.168.1.154 dev homeserver'
alias {hserv,homeserver}='nmcli connection show --active | grep -q "homeserver" && nmcli connection down homeserver || nmcli connection up homeserver'
alias zshrc="nvim $HOME/.zshrc"
alias copy="xclip -selection clipboard"
alias open="xdg-open &>/dev/null"
alias bt='btop'
alias zen-browser='flatpak run app.zen_browser.zen'
alias {fluffy}chat='nohup flatpak run im.fluffychat.Fluffychat &>/dev/null & disown'
alias {bryt,bryte}="brightnessctl set"
alias cpufreq='auto-cpufreq'
alias cat='bat'
alias {m,o,og,org}man='man'
alias man='batman'
#alias {rg,ripgrep}='batgrep'
alias {d,o,og,org}diff='diff'
alias diff='batdiff'
alias code='code --password-store=basic'
alias vencord='sh -c "$(curl -sS https://raw.githubusercontent.com/Vendicated/VencordInstaller/main/install.sh)"'
alias treasury="$HOME/scripts/treasuries.py"

alias proxcraft='ssh dan@prox-craft'
alias proxapps='ssh dan@prox-apps'
alias kraken='ssh dan@kraken'

alias aider='OLLAMA_API_BASE=http://192.168.1.154:11434 aider --model ollama/phi3:mini'

alias yt-dlpx='yt-dlp -x -f bestaudio'
to-opus() {
  input_file="$1"
  if [[ ! -f "$input_file" ]]; then
    echo "Error: '$input_file' not found"
    return 1
  fi

  basename="${input_file%.*}"
  ffmpeg -i "$input_file" -c:a libopus -b:a 128k -vbr on "${basename}.opus"
}

zathura() {
    nohup zathura "$1" &>/dev/null &
}

# -----------------------------------------------------
# Legacy
# -----------------------------------------------------
alias dice="python3 $HOME/scripts/dice_rollerV3.py"
alias minecraft="flatpak run org.prismlauncher.PrismLauncher &>/dev/null & disown"
alias parsec='flatpak run com.parsecgaming.parsec &>/dev/null & disown'

# -----------------------------------------------------
# CTF
# -----------------------------------------------------
alias objdump='objdump -M intel'
alias ctfscrape="python3 ~/scripts/ctfscrape.py"
alias cyclic="pwn cyclic"
alias hex="pwn hex"
alias unhex="pwn unhex"
alias checksec="pwn checksec"
alias shellcraft="pwn shellcraft"
alias phd="pwn phd"
alias ghidra="python3 ~/ctf/TOOLS/auto_ghidra.py"
alias john="$HOME/ctf/TOOLS/john/run/john"
alias hashcat="$HOME/ctf/TOOLS/hashcat/hashcat"
alias 2d='printf "%d\n"'
alias 2h='printf "%x\n"'
#alias rsactftool='( source ~/ctf/TOOLS/venv/bin/activate; RsaCtfTool )'
alias ida="~/ida-pro-9.0/ida"
alias cewl="~/ctf/TOOLS/CeWL/cewl.rb"
alias ferox='~/ctf/TOOLS/feroxbuster'
alias apktool='~/ctf/TOOLS/Apktool/apktool'
alias jadx='flatpak run com.github.skylot.jadx'
alias {pyinsxtractor,pyxtract}='~/ctf/TOOLS/pyinstxtractor.py'
alias ffuf='~/ctf/TOOLS/ffuf'
alias burp='burpsuite --password-store=basic --disable-features=LinuxKeyring --no-default-browser-check --no-first-run &>/dev/null & disown'
alias pwninit='pwninit --no-template'
alias pwntemplate='cp /home/aldamd/ctf/TOOLS/pwntemplate.py ./solve.py && echo "Copied script to $(pwd)/solve.py"'
alias autopsy='nohup /home/aldamd/autopsy-4.22.1/bin/autopsy >/dev/null 2>&1 &'
urlencode () { python3 -c 'import urllib.parse,sys; print(urllib.parse.quote(sys.stdin.read().strip()))'; }
urldecode () { python3 -c 'import urllib.parse,sys; print(urllib.parse.unquote(sys.stdin.read().strip()))'; }

# docker run --rm -v /PATH/TO/BINARY:/input ghcr.io/fkie-cad/cwe_checker /input

alias flarevm='quickemu --vm ~/vm/flarevm/windows-10.conf'

binja() {
  wine "/home/aldamd/.wine/drive_c/users/aldamd/AppData/Local/Vector35/BinaryNinja/binaryninja.exe" "$1" &>/dev/null & disown
}
dnSpy() {
  wine "/opt/windows/dnSpy/dnSpy.exe" "$1" &>/dev/null & disown
}

rsactf() {
  source "$HOME/ctf/TOOLS/venv/bin/activate"
  RsaCtfTool "$@"
  deactivate
}

alias pwnsh="ssh -i ${HOME}/.ssh/pwncollege hacker@dojo.pwn.college"
pwnscp() {
    if [ "$#" -ne 2 ]; then
      echo "Usage: $0 -i/-o file"
      return
    fi
    
    if [[ $1 == "-i" ]]; then
      scp -i ${HOME}/.ssh/pwncollege -r $2 hacker@dojo.pwn.college:/home/hacker/
    elif [[ $1 == "-o" ]]; then
      scp -i ${HOME}/.ssh/pwncollege -r hacker@dojo.pwn.college:$2 .
    else
      echo "Usage: $0 -i/-o file"
      return
    fi
}
alias pwnxtract="pwnscp -o '/challenge/*'"

# -----------------------------------------------------
# Docker
# -----------------------------------------------------
alias dcbuild="docker compose build"
alias dcup="docker compose up -d"
alias dcdown="docker compose down"
alias dockps="docker ps --format '{{.ID}} {{.Names}}'"
alias dockpsa="dockps --all"
alias dockls="docker image ls"
docksh() {
    docker exec -it "$1" sh -c '[ -x /bin/bash ] && exec /bin/bash || exec /bin/sh'
}

# -----------------------------------------------------
# Git
# -----------------------------------------------------
alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gpl="git pull --rebase"
alias gst="git stash"
alias gsp="git stash; git pull"
alias gfo="git fetch origin"
alias gcheck="git checkout"
alias gcredential="git config credential.helper store"

# -----------------------------------------------------
# System
# -----------------------------------------------------
alias update-grub='sudo grub-mkconfig -o /boot/grub/grub.cfg'

# -----------------------------------------------------
# OSIRIS
# -----------------------------------------------------
alias osiris='nmcli connection show --active | grep -q "osiris" && nmcli connection down osiris || nmcli connection up osiris'
alias modmail='ssh manager@csaw-modmail'
alias chalbroker='ssh manager@offbroker'
alias ctfd='ssh manager@offctfd'


# Keybindings
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey  "^[[H"   beginning-of-line
bindkey  "^[[F"   end-of-line
bindkey "\e[3~" delete-char
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word

# Completion system
autoload -U compinit
compinit

# Enable menu selection with highlighting
zmodload zsh/complist
zstyle ':completion:*' menu select
bindkey -M menuselect '^[[Z' reverse-menu-complete  # Shift-Tab cycles backwards

export ZSH="$HOME/.oh-my-zsh"
plugins=(z colored-man-pages web-search thefuck)

source $ZSH/oh-my-zsh.sh

eval "$(starship init zsh)"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - bash)"

clear

