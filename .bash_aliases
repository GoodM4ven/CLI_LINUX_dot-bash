# system
alias update='sudo apt update && sudo apt upgrade && sudo flatpak update && sudo snap refresh'
alias cleancache='sudo rm -rf /var/lib/snapd/cache/* && flatpak uninstall --unused && sudo rm -rf /tmp/* /var/tmp/* && sudo journalctl --vacuum-time=7d'
alias resnet='sudo systemctl restart NetworkManager && sudo systemctl restart systemd-resolved && sudo resolvectl flush-caches'

# Laravel
alias cda='composer dump-autoload'
alias art='php artisan'
alias mfs='php artisan migrate:fresh --seed'
alias opt='php artisan optimize:clear'
alias dev='npm run dev'
alias que='php artisan queue:work'
alias pest='clear && ./vendor/bin/pest'

# Apache
alias lara='cd /home/goodm4ven/Code/Scripts/CLI_LARAVEL_lara-stacker && ./lara-stacker.sh'

# Git
alias oops='git pull --rebase origin $(git rev-parse --abbrev-ref HEAD)'
alias chest='git stash push -u'
alias grit='git merge -X theirs origin/dev'
alias maiv='git fetch origin && git reset --hard origin/main && git push --force-with-lease'
alias nometa='git config core.fileMode false'

# VSC
alias vsix='npm install && vsce package'

# AI
# alias codex="npx codex"
alias clodex="CLAUDE_CODE_MAX_OUTPUT_TOKENS=1000000 claude"
