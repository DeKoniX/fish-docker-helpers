function dcshell --description 'docker compose exec -it <service> (bash|sh)'
    if test (count $argv) -lt 1
        echo 'Usage: dcshell <service> [cmd]'
        return 1
    end
    set -l svc $argv[1]
    set -l cmd bash
    if test (count $argv) -ge 2
        set cmd $argv[2..-1]
    else
        # Попробуем bash, если нет — sh
        docker compose exec -it $svc bash 2>/dev/null; and return
        set cmd sh
    end
    docker compose exec -it $svc $cmd
end
