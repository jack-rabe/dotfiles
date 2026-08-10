if status is-interactive
    set fish_cursor_insert line

    fish_add_path $HOME/.toolbox/bin
    fish_add_path /opt/homebrew/bin
    fish_add_path $HOME/go/bin

    fish_add_path /opt/homebrew/opt/curl/bin # do i need this? make homebrew curl default
    # fish_add_path $HOME/.rbenv/bin
    # fish_add_path $HOME/.cargo/bin
    # fish_add_path $HOME/.local/bin
    # eval "$(rbenv init -)"

    # TODO mise
    # TODO vi mode
    set -Ux GO111MODULE on
    set -Ux GOPRIVATE *
    set -Ux GOPROXY direct

    set -Ux DEV_ACCOUNT_ID 727646497699

    # brazil
    alias bb="brazil-build"
    alias bba="bb apollo-pkg"
    alias bbc="bb clean"
    alias bbd="bb serverDebug"
    alias bbi="bb test-integration-assert"
    alias bbj="bb build"
    alias bbr="bb release"
    alias bbs="bb server"
    alias bbt="bb single-unit-test"
    alias bbw="bb wrapper"

    alias abb="bbc && bba"
    alias bbb="bbc && bb"
    alias dbb="bbc && bbd"
    alias ibb="bbc && bbi"
    alias jbb="bbc && bbj"
    alias rbb="bbc && bbr"
    alias sbb="bbc && bbs"
    alias tbb="bbc && bbt"
    alias wbb="bbc && bbw"

    # brazil-recursive-cmd
    # https://builderhub.corp.amazon.com/docs/brazil/cli-guide/howto-use-brazil-recursive-cmd.html
    # Parallel https://w.amazon.com/bin/view/EnvImprovementNinjas/BrazilRecursiveCmdParallel/
    alias bre="brazil-recursive-cmd -all"

    function brfb
        bre brazil-build
    end
    function brfc
        bre --reverse --continue brazil-build clean
    end
    function brfj
        bre brazil-build build
    end
    function brfo
        bre brazil ws use --platform AL2_x86_64
    end
    function brfr
        bre brazil-build release
    end
    function brfw
        bre brazil-build wrapper
    end

    alias brb="bwc && brfb"
    alias brc="brfc"
    alias brj="bwc && brfj"
    alias brr="bwc && brfr"
    alias brw="brfw"

    # brazil workspace commands
    alias bwc="brazil ws clean"
    alias wbwc="wrongcommandfail"
    alias bws="brazil ws"
    alias bwm="brazil ws --sync --metadata"
    alias bsw="brazil setup platform-support"
    alias bpo="brazil ws use --platform"
    alias bso="bsw && brfo"

    set -Ux EDITOR nvim

    # fzf keybindings
    fzf_configure_bindings --processes=\co  --directory=\cp --git_log=\cu

    fish_vi_key_bindings
end

string match -q "$TERM_PROGRAM" "kiro" and . (kiro --locate-shell-integration-path fish)

# Added by AIM CLI
# set -gx PATH "$HOME/.aim/mcp-servers" $PATH

# Added by AIM CLI
set -gx PATH "$HOME/.aim/mcp-servers" $PATH
