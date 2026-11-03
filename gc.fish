function gc --wraps='git checkout' --description 'checkout branch; fetch from origin if missing locally'
    if test (count $argv) -eq 1; and not string match -q -- '-*' $argv[1]
        set -l branch $argv[1]

        if git show-ref --verify --quiet refs/heads/$branch
            git checkout $branch
            return
        end

        if git fetch origin $branch
            git checkout --track origin/$branch
            return
        end
    end

    git checkout $argv
end
