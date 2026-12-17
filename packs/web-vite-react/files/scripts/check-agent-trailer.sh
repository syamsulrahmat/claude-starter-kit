#!/usr/bin/env bash
# Memastikan setiap commit punya baris "Agent: <nama>" (lihat AGENTS.md bagian 8).
#
#   scripts/check-agent-trailer.sh --file <berkas-pesan-commit>   (dipakai hook commit-msg)
#   scripts/check-agent-trailer.sh --range <base..head>           (dipakai CI pada PR)
#
# AGENT_TRAILER_SINCE (opsional, format YYYY-MM-DD): hanya commit sejak tanggal itu
# yang diperiksa, supaya riwayat sebelum aturan ini tidak membuat PR lama gagal.
# Kosong = semua commit diperiksa.
set -euo pipefail

AGENT_TRAILER_SINCE="${AGENT_TRAILER_SINCE:-}"

check_message() {
  local label="$1"
  # Cari baris "Agent: <nilai>" di mana pun dalam pesan, supaya tidak bergantung
  # pada apakah trailer berada di paragraf terakhir.
  if ! grep -Eq '^Agent: [^[:space:]]'; then
    echo "ERROR: $label tidak punya baris 'Agent: <nama>'." >&2
    echo "Tambahkan, misalnya: Agent: Codex" >&2
    echo "Lihat AGENTS.md bagian 8." >&2
    return 1
  fi
}

case "${1:-}" in
  --file)
    [ -n "${2:-}" ] || { echo "usage: $0 --file <berkas>" >&2; exit 2; }
    check_message "Pesan commit" < "$2"
    ;;
  --range)
    [ -n "${2:-}" ] || { echo "usage: $0 --range <base..head>" >&2; exit 2; }
    status=0
    since_args=()
    if [ -n "$AGENT_TRAILER_SINCE" ]; then
      since_args=(--since="$AGENT_TRAILER_SINCE")
    fi
    # Jika range tidak valid, rev-list gagal dan skrip berhenti (set -e). Jangan
    # membaca daftar lewat process substitution: kegagalannya akan tersembunyi.
    commits="$(git rev-list --no-merges "${since_args[@]}" "$2")"
    for sha in $commits; do
      git show -s --format=%B "$sha" | check_message "Commit $(git rev-parse --short "$sha")" || status=1
    done
    if [ "$status" -eq 0 ]; then
      echo "OK: semua commit yang diperiksa punya baris Agent:"
    fi
    exit "$status"
    ;;
  *)
    echo "usage: $0 --file <berkas> | --range <base..head>" >&2
    exit 2
    ;;
esac
