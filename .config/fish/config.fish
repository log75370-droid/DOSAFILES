if status is-interactive
    # =========================================================================
    # 1. ПОЛНОЕ ОТКЛЮЧЕНИЕ ПОДСВЕТКИ СИНТАКСИСА (ВСЁ ОДНОТОННОЕ)
    # =========================================================================
    
    # Принудительно сбрасываем все стандартные цвета Fish в значение по умолчанию (normal)
    set -g fish_color_normal normal
    set -g fish_color_command normal
    set -g fish_color_keyword normal
    set -g fish_color_quote normal
    set -g fish_color_redirection normal
    set -g fish_color_end normal
    set -g fish_color_error normal
    set -g fish_color_param normal
    set -g fish_color_comment normal
    set -g fish_color_operator normal
    set -g fish_color_escape normal
    set -g fish_color_autosuggestion 888888 # Оставляем только приглушенный цвет подсказки
    
    # Сброс цветов для встроенного меню автодополнения (Pager)
    set -g fish_pager_color_progress normal
    set -g fish_pager_color_prefix normal
    set -g fish_pager_color_completion normal
    set -g fish_pager_color_description normal

    # Перезаписываем функцию инициализации цветов, чтобы Fish не включал её заново
    function __fish_config_interactive
        # Пустая функция блокирует стандартную раскраску Fish
    end

    # =========================================================================
    # 2. СИСТЕМНЫЕ НАСТРОЙКИ (ИСТОРИЯ СТРЕЛКАМИ РАБОТАЕТ ПО УМОЛЧАНИЮ)
    # =========================================================================
    set -g fish_greeting ""

    # Внимание: Никаких кастомных биндов для истории здесь больше нет.
    # Стандартный механизм Fish теперь гарантированно вернет полную строку команды.

    # =========================================================================
    # 3. ПЕРЕМЕННЫЕ ОКРУЖЕНИЯ (ENVIRONMENT VARIABLES)
    # =========================================================================
    set -gx EDITOR nvim
    set -gx VISUAL nvim

    # =========================================================================
    # 4. АЛИАСЫ (СОКРАЩЕНИЯ КОМАНД)
    # =========================================================================
    alias ls="ls --color=auto"
    alias ll="ls -lh"
    alias la="ls -A"
    alias l="ls -lah"

    alias rm="rm -i"
    alias cp="cp -i"
    alias mv="mv -i"

    alias ..="cd .."
    alias ...="cd ../.."
    alias ....="cd ../../.."

    alias gst="git status"
    alias gga="git add ."
    alias ggc="git commit -m"
    alias ggp="git push"

    alias reload="source ~/.config/fish/config.fish"

    # =========================================================================
    # 5. ИНТЕГРАЦИЯ С ИНСТРУМЕНТАМИ
    # =========================================================================
    if test -d /opt/homebrew/bin
        /opt/homebrew/bin/brew shellenv | source
    else if test -d /home/linuxbrew/.linuxbrew/bin
        /home/linuxbrew/.linuxbrew/bin/brew shellenv | source
    end

    if type -q zoxide
        zoxide init fish | source
        alias cd="z"
    end

    if type -q fzf
        fzf --fish | source
    end
end
