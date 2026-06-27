# system
alias logout="gnome-session-quit --logout"
alias reboot='read -p "Are you sure you want to reboot? [y/N]: " confirm && [[ "$confirm" =~ ^[yY]$ ]] && sudo reboot || echo "Cancelled."'

# Laravel
alias cda='composer dump-autoload'
alias art='php artisan'
alias mfs='php artisan migrate:fresh --seed'
alias opt='php artisan optimize:clear'
alias que='php artisan queue:work'
alias pest='clear && ./vendor/bin/pest'
alias green='clear && composer green'

# Apache
alias lara='cd /home/goodm4ven/Code/Scripts/CLI_LARAVEL_lara-stacker && ./lara-stacker.sh'

# Git
alias oops='git pull --rebase origin $(git rev-parse --abbrev-ref HEAD)'
alias chest='git stash push -u'
alias grit='git merge -X theirs origin/dev'
alias maiv='git fetch origin && git reset --hard origin/main && git push --force-with-lease'
alias nometa='git config core.fileMode false'

# VSC
alias vsix='pnpm install && vsce package'

# AI
alias codex="codex --dangerously-bypass-approvals-and-sandbox"
alias clodex="CLAUDE_CODE_MAX_OUTPUT_TOKENS=1000000 claude --permission-mode bypassPermissions"
