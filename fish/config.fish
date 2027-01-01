# --- PATH ---------------------------------------------------------------
# Outside the interactive block, so fish scripts can find these too.
fish_add_path -g ~/.local/bin
fish_add_path -g ~/.rokit/bin
fish_add_path -g ~/.opencode/bin

if status is-interactive
    # --- Keys -----------------------------------------------------------
    # vim keys: Esc for normal mode, i for insert mode
    fish_vi_key_bindings

    # fzf: Ctrl+R history, Ctrl+T files, Alt+C cd into a folder
    # (after the vi line, so these keys also work in vi mode)
    if type -q fzf
        fzf --fish | source
    end

    # --- Abbreviations: expand when you press space or enter ------------
    # git
    abbr -a g git
    abbr -a gs git status
    abbr -a ga git add
    abbr -a gd git diff
    abbr -a gl git log
    abbr -a gpl git pull
    abbr -a gph git push
    # puts the cursor where the % is, between the quotes
    abbr -a gcm --set-cursor 'git commit -m "%"'

    # zellij
    abbr -a zz zellij attach --create
    abbr -a zza zellij attach
    abbr -a zzl zellij list-sessions
    abbr -a zzd zellij delete-session

    # everyday
    abbr -a v nvim
    abbr -a s sudo
    abbr -a cl clear
    abbr -a py python
    abbr -a cat bat
    abbr -a yt yt-dlp

    # systemd
    abbr -a sc sudo systemctl
    abbr -a scu systemctl --user
    abbr -a jcu journalctl --user

    # ... becomes cd ../../ , one more ../ per extra dot
    function multicd --description 'Expansion for the dotdot abbreviation'
        echo cd (string repeat -n (math (string length -- $argv[1]) - 1) ../)
    end
    abbr -a dotdot --regex '^\.\.+$' --function multicd
end

alias lsa='ls -a'
