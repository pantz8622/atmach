function _STAT() {
  local STATUS=$?
  [[ $STATUS -eq 0 ]] && paint -c green || paint -c red
  return $STATUS
}

function _CLEAN(){
  local STATUS=$?
  local CLEAN=$(git diff --quiet --exit-code 2> /dev/null && echo 0 || echo 1)
  [[ $CLEAN -eq 0 ]] && paint -c green || paint -c red
  return $STATUS
}

function _REPO(){
  local STATUS=$?
  __git_ps1 " (%s)"
  return $STATUS
}

function _CYAN(){
  local STATUS=$?
  paint -c cyan
  return $STATUS
}

# git based prompt
SEARCH_LIST=(
  "/Library/Developer/CommandLineTools/usr/share/git-core"
)
for GITROOT in $SEARCH_LIST; do
  if [[ -d $GITROOT ]]; then
    source $GITROOT/git-prompt.sh
    break
  fi
done
PS1='[\[\e$(_CYAN)\]\u\[\e[0m\]@\[\e$(_CYAN)\]\h\[\e[0m\]] \[\e$(_STAT)\]→\[\e$(_CYAN)\] \W\[\e$(_CLEAN)\]$(_REPO)\[\e[0m\] '

# util functions
PLUGDIR=`dirname ${BASH_SOURCE[0]}`
stow --no-folding -d $PLUGDIR -t $HOME/.local/bin utils

# environment variables
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export PATH=$HOME/.local/bin:$PATH

# user-defined configs
if [[ -d ${XDG_CONFIG_HOME}/bash/bashrc.d ]]; then
    for file in ${XDG_CONFIG_HOME}/bash/bashrc.d/*; do
        [ -f "$file" ] && source "$file"
    done
fi

