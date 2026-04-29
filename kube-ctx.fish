function kube-ctx --wraps='kubectl config get-contexts' --description 'Show current kubectl context'
  kubectl config get-contexts
end
