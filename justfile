default: write

_deploy_palette VARIANT \
    background currentline \
    surface overlay \
    foreground comment \
    cyan green \
    orange pink \
    purple red \
    yellow:
    sed \
        -e "s/@@BACKGROUND@@/{{background}}/g" \
        -e "s/@@CURRENTLINE@@/{{currentline}}/g" \
        -e "s/@@SURFACE@@/{{surface}}/g" \
        -e "s/@@OVERLAY@@/{{overlay}}/g" \
        -e "s/@@FOREGROUND@@/{{foreground}}/g" \
        -e "s/@@COMMENT@@/{{comment}}/g" \
        -e "s/@@CYAN@@/{{cyan}}/g" \
        -e "s/@@GREEN@@/{{green}}/g" \
        -e "s/@@ORANGE@@/{{orange}}/g" \
        -e "s/@@PINK@@/{{pink}}/g" \
        -e "s/@@PURPLE@@/{{purple}}/g" \
        -e "s/@@RED@@/{{red}}/g" \
        -e "s/@@YELLOW@@/{{yellow}}/g" \
        -e "s/@@VARIANT@@/\u{{VARIANT}}/g" \
        .manifest.json > themes/{{VARIANT}}/manifest.json

write:
    # Cthulhu palette
    just _deploy_palette "cthulhu" \
        "[33, 35, 55]"   "[50, 52, 73]" \
        "[69, 71, 89]"   "[91, 92, 102]" \
        "[235, 250, 250]" "[112, 129, 208]" \
        "[4, 209, 249]"  "[55, 244, 153]" \
        "[247, 198, 127]" "[242, 101, 181]" \
        "[164, 140, 242]" "[241, 108, 117]" \
        "[241, 252, 121]"

    # Abyss palette
    just _deploy_palette "abyss" \
        "[23, 25, 40]"   "[37, 39, 56]" \
        "[53, 55, 70]"   "[71, 72, 82]" \
        "[216, 230, 230]" "[80, 98, 153]" \
        "[3, 150, 179]"  "[45, 204, 130]" \
        "[212, 166, 102]" "[209, 84, 161]" \
        "[139, 117, 217]" "[204, 88, 96]" \
        "[204, 214, 99]"

    # Dusk palette
    just _deploy_palette "dusk" \
        "[240, 243, 244]" "[226, 230, 232]" \
        "[213, 217, 219]" "[201, 203, 205]" \
        "[30, 32, 41]"   "[91, 115, 220]" \
        "[10, 214, 255]" "[56, 255, 159]" \
        "[255, 175, 77]" "[251, 91, 182]" \
        "[138, 105, 247]" "[251, 91, 102]" \
        "[255, 249, 82]"

optimize:
    oxipng --opt max --alpha --strip all --recursive themes
