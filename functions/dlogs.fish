function dlogs --description 'docker logs -f with fzf picker if no arg'
    if test (count $argv) -ge 1
        command docker logs -f --tail=200 $argv
        return
    end
    if not type -q fzf
        echo 'fzf not found; usage: dlogs <container>'
        return 1
    end
    set -l line (docker ps --format '{{.ID}}	{{.Names}}	{{.Image}}' \
    | fzf --with-nth=2,3 --prompt='container> ')
    test -z "$line"; and return
    set -l id (string split 	 -- $line)[1]
    command docker logs -f --tail=200 $id
end
