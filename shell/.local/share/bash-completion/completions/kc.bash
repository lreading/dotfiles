# Load kubectl completions if not already loaded.
if ! declare -F __start_kubectl >/dev/null; then
  source <(kubectl completion bash)
fi

# Register completions for the kubectl alias.
complete -o default -F __start_kubectl kc
