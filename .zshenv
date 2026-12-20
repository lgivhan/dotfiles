# Sourced for every zsh invocation (login, non-login, interactive, non-interactive) —
# unlike .zshrc, this also covers login-only shells (GUI apps, `zsh -l -c ...`, some
# editor/job-runner shells) that would otherwise fall through to Homebrew's node on PATH.
# Homebrew isn't on PATH yet when .zshenv runs (path_helper runs later, in /etc/zprofile).
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"
