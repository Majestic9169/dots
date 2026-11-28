source /usr/share/cachyos-fish-config/cachyos-config.fish

if status is-interactive
    set -x DEBUGINFOD_URLS "https://debuginfod.artixlinux.org"

    # Commands to run in interactive sessions can go here

    # ==================================================
    #
    #                   ALIASES
    #
    # ==================================================
    
    alias ll="eza --header --group-directories-first --long --git --icons auto"
    alias la="eza --header --group-directories-first --long --git --icons auto --all"
    alias cfg="cd ~/.dotfiles"
    alias scr="cd ~/.dotfiles/bin"
    alias mv="mv -iv"
    alias pip="pip --require-virtualenv"
    alias todo="nvim ~/.personal/TODO.md"
    alias osync="rclone bisync ~/.personal/ remote:Obsidian --remove-empty-dirs -v"
    alias vault="cd ~/git-repos/notes/content/"
    alias check="python ~/.config/my-scripts/contest_reminder.py"
    alias clean="rm ./*.out"

    # ===================================================
    #
    #                   FUNCTIONS
    #
    # ===================================================

    function fish_greeting
    end

    function flamegraph -d "alias for perf profiling script"
        perf script | stackcollapse-perf.pl | flamegraph.pl > graph.svg
        open graph.svg
    end

    function clip -d "copy to clipboard"
        cat $argv[1] | wl-copy
    end

    function stego -d "launch stego toolkit"
        sudo docker run -it  -v $(pwd):/data dominicbreuker/stego-toolkit /bin/bash
    end

    function pokefetch -d "pokemon image in fastfetch"
        ~/.config/my-scripts/pokefetch.sh
    end

    function update-all -d "update mirrors and all packages" 
        set -x TMPFILE "$(mktemp)"
        sudo true
        rate-mirrors --save="$TMPFILE" artix \
            && sudo mv /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.baka \
            && sudo mv "$TMPFILE" /etc/pacman.d/mirrorlist \
            && sudo paccache -rk3 \
            && yay -Sc --aur --noconfirm \
            && yay -Syyu --confirm
    end

    function note -d "new obsidian note"
        nvim "~/.personal/$argv[1].md"
    end

    function fcd -d "fzf cd"
        cd "$(find ~/ -type d  | fzf +i --scheme=path)"
    end

    function fshare -d "gen link to share file"
       curl -F"file=@$(find $HOME -type f | fzf --preview 'bat -f {}')" 0x0.st | wl-copy
    end

    function fopen -d "fzf xdg-open"
        xdg-open "$(find ~/Downloads/ -type f  | fzf +i --scheme=path --preview 'bat -f {}')"
    end

    function getpath -d "copy path" 
        find ~/ -type f  | fzf | sed 's/^.{2}//;s/ /\\\ /g' | tr -d '\n' | wl-copy
    end

    function build -d "compile given file"
        set -l input_file $argv[1]

        if test -z "$input_file" 
            echo "Usage: compile_file <input_file> [output_file]"
            return 1
        end

        if test -n "$argv[2]"
            set output_file $argv[2]
        else
            set -l base_name (string replace -r '\.[^.]+$' '' $input_file)
            set output_file "$base_name.out"
        end

        g++ -std=gnu++20 -Wall -Wextra -Wshadow -Wconversion -Wfloat-equal -Wduplicated-cond -Wlogical-op -ggdb $input_file -o $output_file
        if test $status -eq 0
            echo "Compilation successful: $output_file"
            chmod +x $output_file
            ./$output_file
        else
            echo "Compilation failed"
        end

    end

    starship init fish | source
end

# pnpm
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# ROS
set QT_QPA_PLATFORM xcb

# man pages
# if test -n "$NVIM_LISTEN_ADDRESS"
#   set -x MANPAGER "/usr/local/bin/nvr -c 'Man!' -o -"
# end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# pywal
# cat ~/.cache/wal/sequences

# dotfile path
fish_add_path /home/subzcuber/.dotfiles/bin
