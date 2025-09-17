function dcrs --description 'Restart service in docker compose: dcrs <service>'
    if test (count $argv) -lt 1
        echo 'Usage: dcrs <service>'
        return 1
    end
    docker compose stop $argv
    docker compose rm -f $argv
    docker compose up -d $argv
end
