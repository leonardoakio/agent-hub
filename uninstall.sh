#!/usr/bin/env bash
# Com --all, apaga também as contas, os dados do hub e a linha de PATH do instalador.
set -euo pipefail
case ${1:-} in
  --all) exec "$(dirname "$0")/install.sh" --purge ;;
  "") exec "$(dirname "$0")/install.sh" --uninstall ;;
  *) printf 'uso: ./uninstall.sh [--all]\n' >&2; exit 2 ;;
esac
