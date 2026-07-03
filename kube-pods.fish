function kube-pods --wraps='kubectl get pods' --description 'List pods in a namespace'
  set -l result
  if test (count $argv) -ge 1
    set result (kubectl get pods -n $argv[1])
  else
    set result (kubectl get pods)
  end
  if test (count $argv) -ge 2
    printf '%s\n' $result | grep $argv[2]
  else
    printf '%s\n' $result
  end
end
