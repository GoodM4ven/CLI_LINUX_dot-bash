# system
own() { sudo chown -R "$USER":"$USER" "${1:-.}"; }
shutdown() {
  read -p "Are you sure you want to shutdown? [y/N]: " confirm
  [[ "$confirm" =~ ^[yY]$ ]] && sudo shutdown "$@" || echo "Cancelled."
}

# Laravel
dev() {
  php artisan optimize:clear
  composer dev
}
npb() {
  php artisan optimize:clear
  if [ -f pnpm-lock.yaml ]; then
    pnpm run build
  else
    npm run build
  fi
}
bench() { APP_ENV=local APP_DEBUG=true ./vendor/bin/testbench "$@"; }
pestbug() {
  clear
  local slowmo="${1:-400}"
  shift || true

  HEADLESS=false PWDEBUG=1 PW_SLOW_MO="$slowmo" ./vendor/bin/pest "$@"
}

# Apache
alias permit='f() { sudo /home/goodm4ven/Code/Scripts/CLI_LARAVEL_lara-stacker/scripts/helpers/permit.sh "$1"; }; f'

# Git
alias girm='f() { git rm -r --cached "$1"; }; f'
oopsie() {
  local current_branch target_branch
  current_branch="$(git rev-parse --abbrev-ref HEAD)" || return 1
  target_branch="${1:-$current_branch}"
  git fetch origin || return 1
  git rebase "origin/$current_branch" || return 1
  if [ "$target_branch" != "$current_branch" ]; then
    git rebase "origin/$target_branch" || return 1
  fi
  git push --force-with-lease origin "$current_branch"
}

# VSC
alias code='f() { codium "$1"; }; f'

# Misc.
download() { aria2c -x 16 -s 16 -k 1M "$@"; }
