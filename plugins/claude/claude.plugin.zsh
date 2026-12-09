# File Claude Code sessions for any subdirectory of ~/.local/src/hail under the
# repo root's project store (~/.claude/projects/-home-edmund--local-src-hail),
# so /resume shows all conversations regardless of which subdirectory claude
# was started in. Claude Code keys session storage on the munged cwd (every
# non-alphanumeric character replaced by '-'); this wrapper symlinks the
# subdirectory's store to the repo root's before launching.
claude() {
  local root=$HOME/.local/src/hail
  if [[ $PWD == $root/* ]]; then
    local projects=$HOME/.claude/projects
    local proj=$projects/${PWD//[^A-Za-z0-9]/-}
    local rootproj=$projects/${root//[^A-Za-z0-9]/-}
    if [[ ! -L $proj ]]; then
      if [[ -d $proj ]]; then
        # a real store already exists for this cwd: fold it into the root store
        local -a contents=($proj/*(DN))
        (( ${#contents} )) && mv -n -- $contents $rootproj/
        rmdir -- $proj
      fi
      [[ -e $proj ]] || ln -s -- $rootproj $proj
    fi
  fi
  command claude "$@"
}
