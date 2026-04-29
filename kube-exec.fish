function kube-exec --wraps='kubectl exec -it' --description 'Access a pod shell by name'
  if test (count $argv) -ge 2
    kubectl exec -it $argv[1] -n $argv[2] -- /bin/sh
  else
    kubectl exec -it $argv[1] -- /bin/sh
  end
end
