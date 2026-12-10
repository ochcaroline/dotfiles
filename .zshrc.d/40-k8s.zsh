function kn () {
  kubectl get ns ; echo 
  if [[ "$#" -eq 1 ]]; then
    kubectl config set-context --current --namespace $1 ; echo
  fi
  echo "Current namespace [ $(kubectl config view --minify | grep namespace | cut -d " " -f6) ]"
}

alias k="kubectl"
alias kg="kubectl get"
alias kgp="kubectl get po"
alias kd="kubectl describe"
alias kdp="kubectl describe po"
alias kyeet="kubectl delete --force --grace-period=0"

export KUBE_EDITOR='nvim'

source <(kubectl completion zsh)
complete -F __start_kubectl k
