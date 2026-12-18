# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

# Prefer ~/.local/bin shims over /usr/bin binaries (e.g. the virt-manager
# wrapper that pins the system python; mise's python lacks PyGObject).
export PATH="$HOME/.local/bin:$PATH"

export PATH=$PATH:/home/trujillo/.spicetify

# Atuin: historial con búsqueda difusa y Ctrl+R mejorado
eval "$(atuin init bash)"

# atuin-predict: Ctrl+T completa el comando que más probablemente querés
# (frecuencia + bonus por directorio actual, sobre la DB de atuin)
atuin-predict-widget() {
  local sug
  sug="$(atuin-predict "$PWD")"
  if [[ -n $sug ]]; then
    READLINE_LINE=$sug
    READLINE_POINT=${#sug}
  fi
}
bind -x '"\C-t": atuin-predict-widget'
