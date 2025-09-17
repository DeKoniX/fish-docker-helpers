function drmstopped --description 'Remove all stopped containers'
    set -l ids (docker ps -aq -f status=exited)
    test -n "$ids"; and docker rm $ids; or echo 'no stopped containers'
end
