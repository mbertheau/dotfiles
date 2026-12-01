#!/usr/bin/env bash
set -euo pipefail

echo source ~/.bashrc_work >>~/.bashrc
source ~/.bashrc_work

source ~/.profile_local
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

pyenv virtualenv 3.14 aiven
"$HOME/.pyenv/versions/aiven/bin/pip" install ruff==0.16.10 mypy==2.4.0

# aiven-core worktrees sit next to the checkout and have no
# .python-version of their own. Pyenv walks up from the directory of
# the file being checked, so this selects the aiven env for every
# directory under ~/src/aiven. A nearer .python-version still wins.
mkdir -p "$HOME/src/aiven"
printf '%s\n' aiven >"$HOME/src/aiven/.python-version"

if [[ ! -e ~/src/aiven/aiven-agent ]]; then
    git clone git@github.com:mbertheau/aiven-agent.git ~/src/aiven/aiven-agent
fi
~/src/aiven/aiven-agent/install.sh

~/src/dotfiles/install-1password.sh
~/src/dotfiles/install-vault.sh
~/src/dotfiles/install-jira-cli.sh
~/src/dotfiles/install-bk-cli.sh

sudo apt install --yes podman pre-commit
