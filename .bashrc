#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return


alias ls='ls --color=auto'
alias grep='grep --color=auto'

# ── Migrated from NixOS config ───────────────────────────────────────────────

HISTCONTROL=ignoredups:ignorespace

# Aliases
alias ".."="cd .."
alias py="python3"
alias sourcepy="source .venv/bin/activate"
alias ccat="pygmentize -g -O linenos=1"
alias opensicp="okular ~/projects/learning/lisp/files/sicp.pdf &"

# SSH
alias connlinode="ssh root@172.233.152.243"
alias connmultifamlink="ssh root@172.233.130.56"

# Docker
alias compose="docker-compose"

# Git
alias pull="git remote update --prune && git pull --ff-only"
alias refresh="git fetch origin main:main && git rebase main"

# System backup
alias fullsysbk="sudo rsync -aAXHv --exclude='/dev/*' --exclude='/proc/*' --exclude='/sys/*' --exclude='/tmp/*' --exclude='/run/*' --exclude='/mnt/*' --exclude='/media/*' --exclude='/lost+found/' / /mnt/external/archbackup/"

# DaVinci Resolve
alias godvlog="cd ~/.local/share/DaVinciResolve/logs"
alias resolve="sudo /opt/resolve/bin/resolve"

# Blackmagic
alias mountblackmagic='ifuse --documents "com.blackmagic-design.DaVinciCamera" ~/blackmagicvids/'

# Deploy
alias deployLadderTrack='npm run build && scp -r build/ package.json package-lock.json root@willontech.com:/var/www/laddertrack && scp scripts/fetchAttendance/fetchAttendance.js root@willontech.com:/var/www/laddertrack/scripts/fetchAttendance && ssh root@willontech.com "/var/www/laddertrack/deploy.sh"'
alias deployGoalznet='npm run build && scp -r build/ package.json package-lock.json root@willontech.com:/var/www/goalznet && ssh root@willontech.com "sudo systemctl restart goalznet"'
alias deployMultiFamlinkStaging='npm run build && scp -r build/ svelte.config.js package.json package-lock.json root@172.233.130.56:/var/www/multifamlinkstaging && ssh root@172.233.130.56 "/var/www/multifamlinkstaging/deploy.sh"'

# Pomodoro (requires kde-ocean-sound-theme: sudo pacman -S ocean-sound-theme)
alias pomowork="sleep 25m && pw-play /usr/share/sounds/ocean/stereo/alarm-clock-elapsed.oga"
alias pomoshortbreak="sleep 5m && pw-play /usr/share/sounds/ocean/stereo/alarm-clock-elapsed.oga"
alias pomolongbreak="sleep 15m && pw-play /usr/share/sounds/ocean/stereo/alarm-clock-elapsed.oga"

# ── Environment variables ─────────────────────────────────────────────────────
export VISUAL=nvim
export EDITOR=nvim
export BROWSER=brave
export MANPAGER="nvim +Man!"
export GOPATH="$HOME/.go"
export NPM_CONFIG_PREFIX="$HOME/.npm-global"
export PATH="$HOME/.npm-global/bin:$HOME/.local/bin:$PATH"
export SOUND_THEME="/usr/share/sounds/ocean/stereo"
export LEDGER_FILE="$HOME/projects/finance/files/2026.journal"
# in ~/.bashrc
if [ -f ~/.secrets ]; then
    source ~/.secrets
fi

# ── Prompt ────────────────────────────────────────────────────────────────────
PURPLE="\[$(tput setaf 5)\]"
BLUE="\[$(tput setaf 4)\]"
GREEN="\[$(tput setaf 2)\]"
RESET="\[$(tput sgr0)\]"
PS1="[${BLUE}\u@${PURPLE}\h ${GREEN}\w${RESET}]\$ "

# ── Shell options ─────────────────────────────────────────────────────────────
set -o vi
bind -s 'set completion-ignore-case on'


# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
test -r '/home/will/.opam/opam-init/init.sh' && . '/home/will/.opam/opam-init/init.sh' > /dev/null 2> /dev/null || true
# END opam configuration

# OpenClaw Completion
[ -f '/home/will/.openclaw/completions/openclaw.bash' ] && source '/home/will/.openclaw/completions/openclaw.bash'
