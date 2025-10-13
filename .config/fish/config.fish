if status is-interactive
    set -x DEBUGINFOD_URLS "https://debuginfod.artixlinux.org"

    # Commands to run in interactive sessions can go here

    # ==================================================
    #
    #                   ALIASES
    #
    # ==================================================
    
    alias ll="eza --header --group-directories-first --long --git --icons"
    alias cfg="cd ~/.config/"
    alias scr="cd ~/.config/my-scripts/"
    alias lis="cd ~/.config/my-lists/"
    alias home="cd ~/"
    alias sl="sl -e"
    alias mv="mv -iv"
    alias pip="pip --require-virtualenv"
    alias todo="nvim ~/.personal/TODO.md"
    alias osync="rclone bisync ~/.personal/ remote:Obsidian --remove-empty-dirs -v"
    alias vault="cd ~/git-repos/notes/content/"

    # ===================================================
    #
    #                   FUNCTIONS
    #
    # ===================================================

    function fish_greeting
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

    function config -d "dotfile management"
        /usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" $argv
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

    function reload -d "reload shell"
        source ~/.config/fish/**/*.fish
    end

    function build -d "compile given file"
        set input_file $argv[1]
        set output_file $argv[2]

        if test -z "$input_file" -o -z "$output_file"
            echo "Usage: compile_file <input_file> <output_file>"
            return 1
        end

        # Replace the following line with your actual compilation command
        gcc -Wall -ggdb $input_file -o $output_file

        if test $status -eq 0
            echo "Compilation successful: $output_file"
        else
            echo "Compilation failed"
        end
    end

    function btrh -d "btrfs help"
        set search $argv[1]
        btrfs --help | grep -i "$search" -A 1 -B 1 -n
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
cat ~/.cache/wal/sequences

# login stuff, source /etc/profile and start user services
if status is-login
    if not set -q __sourced_profile
        set -x __sourced_profile 1
        exec bash -c "\
            test -e /etc/profile && source /etc/profile
            test -e $HOME/.bash_profile && source $HOME/.bash_profile
            exec fish --login
        "
    end

    runsvdir -P ~/.config/service/ &

    set -e __sourced_profile
end
