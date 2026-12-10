if [[ -f ~/.secrets ]]; then
  set -a
  source ~/.secrets
  set +a
fi
