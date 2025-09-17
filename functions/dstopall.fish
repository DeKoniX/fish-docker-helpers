function dstopall --description 'Stop all running containers'
    set -l ids (docker ps -q)
    test -n "$ids"; and docker stop $ids; or echo 'no running containers'
end
