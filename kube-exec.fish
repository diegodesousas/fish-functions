function kube-exec --wraps='kubectl exec -it' --description 'Access a pod shell by name'
  kubectl exec -it $argv[1] -- /bin/sh
end
