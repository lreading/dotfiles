__k8s_ns_complete() {
  local cur
  cur="${COMP_WORDS[COMP_CWORD]}"

  local nss
  nss="$(kubectl get ns -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}' 2>/dev/null)"

  mapfile -t COMPREPLY < <(compgen -W "$nss" -- "$cur")
}

complete -F __k8s_ns_complete set_k8s_namespace
complete -F __k8s_ns_complete ns
