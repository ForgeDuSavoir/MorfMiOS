#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage : $0 [\"message de commit\"]"
}

if [[ ${1:-} == -h || ${1:-} == --help ]]; then
    usage
    exit 0
fi
if (( $# > 1 )); then
    usage >&2
    exit 1
fi

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
if ! root=$(git rev-parse --show-toplevel 2>/dev/null) || [[ "$root" != "$(pwd -P)" ]]; then
    echo "Erreur : la racine de MorfMi OS doit être la racine d’un dépôt Git." >&2
    exit 1
fi

check_private_notes() {
    local private_files
    private_files=$(git ls-files -- brainstorming)
    if [[ -n "$private_files" ]]; then
        echo "Erreur : des fichiers de brainstorming/ sont déjà dans l’index. Retire-les de l’index avant de continuer." >&2
        exit 1
    fi
    if [[ -L brainstorming ]] || ! git check-ignore -q -- brainstorming/; then
        echo 'Erreur : vérifie que /brainstorming/ est exclu dans le .gitignore.' >&2
        exit 1
    fi
}

message=${1:-}
if [[ -z "$message" ]]; then
    read -r -p 'Message de commit : ' message
fi
if [[ -z "${message//[[:space:]]/}" ]]; then
    echo 'Erreur : le message de commit est vide.' >&2
    exit 1
fi

check_private_notes
echo '==> Récupération des changements distants…'
git pull
check_private_notes

git add -A
echo '==> Changements indexés :'
git diff --cached --stat

echo '==> Création du commit…'
git commit -m "$message"

cleanup_todo() (
    # Si un hook ou une autre édition a modifié ToDo.md, ne rien écraser.
    if [[ -L ToDo.md || ! -f ToDo.md ]] || ! git cat-file -e HEAD:ToDo.md 2>/dev/null; then
        exit 0
    fi
    snapshot=$(mktemp)
    trap 'rm -f -- "$snapshot"' EXIT
    git show HEAD:ToDo.md > "$snapshot"
    checked='^[[:blank:]]*-[[:blank:]]+\[[xX]\]([[:space:]]|$)'
    if ! grep -Eq "$checked" "$snapshot"; then
        exit 0
    fi
    if ! cmp -s -- "$snapshot" ToDo.md; then
        echo 'Attention : ToDo.md diffère de la version commitée ; aucun nettoyage effectué.' >&2
        exit 0
    fi
    sed -Ei "/$checked/d" ToDo.md
    echo '✓ Tâches cochées retirées de ToDo.md ; le nettoyage reste à commiter.'
)
cleanup_todo

echo '==> Envoi du commit…'
if ! git push; then
    echo 'Erreur : le commit reste local. Une fois le problème résolu, relance git push.' >&2
    exit 1
fi
