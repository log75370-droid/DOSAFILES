function fish_prompt
    # Цвета: brwhite (яркий белый), normal (стандартный серый/белый)
    set -l white (set_color brwhite)
    set -l gray (set_color 757575)
    set -l normal (set_color normal)

    # Первая строка: zxc by _ юзернейм
    echo -s $gray "zxc by _ " $white $USER $normal

    # Вторая строка: полная_директория ->
    # prompt_pwd -d 0 выводит полный путь вместо сокращенного
    echo -s $white (prompt_pwd -d 0) $gray " -> " $normal
end
