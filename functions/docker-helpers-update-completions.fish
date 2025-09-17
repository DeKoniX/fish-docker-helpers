function docker-helpers-update-completions --description 'Install docker completions (official way)'
    set -l usercompdir (string join "/" $XDG_CONFIG_HOME fish completions)
    if test -z "$XDG_CONFIG_HOME"
        set usercompdir ~/.config/fish/completions
    end
    mkdir -p "$usercompdir"

    if type -q docker
        echo 'Generating docker completions (official)…'
        docker completion fish >"$usercompdir/docker.fish"
        echo "ok: $usercompdir/docker.fish"
    else
        echo 'docker not found'
    end
end
