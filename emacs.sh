#!/bin/bash

set -e

d="$(cd "$(dirname "$0")" || exit 1; pwd)"

: "${EMACSD:=${HOME}/.emacs.d}"

readonly site_lisp="${EMACSD}/site-lisp"
mkdir -p "$site_lisp"
ln -snvf "${d}/emacs-minimal-init" "${site_lisp}/emacs-minimal-init"

readonly init_el="${EMACSD}/init.el"
touch "$init_el"
if grep -q "emacs-minimal-init" "$init_el" ; then
    echo "emacs-minimal-init is already linked!"
    exit
fi

echo "Append script to load emacs-minimal-init to ${init_el}."
cat - <<EOS >> "$init_el"
(add-to-list 'load-path "${site_lisp}/emacs-minimal-init")
(require 'minimal-init)
(minimal-init-setup)
EOS
