function dpruneall --description 'Prune containers, images, networks, build cache (aggressive)'
    read -l -P 'This will prune unused data. Continue? [y/N] ' ans
    switch (string lower -- $ans)
        case y yes
            docker system prune -a
        case '*'
            echo aborted
    end
end
