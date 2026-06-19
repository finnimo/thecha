#!/bin/bash

THEMES_DIR="$HOME/.config/thecha/themes"
CONFIG_MAP="$HOME/.config/thecha/config_map"
COMMAND=$1
OPTION=$2

changeTheme() {
    
    if [ -z "$OPTION" ] || ! [ -d "$THEMES_DIR/$OPTION" ]; then
        echo "Specified theme does not exist."
        exit 2
    fi

    THEME_PATH="$THEMES_DIR/$OPTION"
    echo "Applying theme: $OPTION"
    while IFS=: read -r source dest; do
        source=$(echo "$source" | xargs)
        dest=$(echo "$dest" | xargs) # get rid of whitespace


        if [ -a "$THEME_PATH/$source" ]; then
            cp "$HOME/$dest" "$HOME/$dest.bak"
            cp "$THEME_PATH/$source" "$HOME/$dest"
            echo "$source config successfully applied."
        else 
            echo "Warning: $source not found in theme folder." 
        fi
    done < $CONFIG_MAP
    echo "Theme successfully applied. Restart to see all changes."
    exit 0
}

mkdir -p "$THEMES_DIR"
touch "$CONFIG_MAP"
case $COMMAND in
    -c|--change)
        changeTheme $OPTION ;;
        
    -l|--list)
        echo "Available themes:"
        ls "$THEMES_DIR" ;;

    -h|--help)
        echo "USAGE:"
        echo "      thecha -l, --list                   lists available themes"
        echo "      thecha -c, --change [THEME]           change theme to specified theme" 
        ;;
        
    *)
        echo "use thecha -h for help" 
        exit 127
        ;;
esac
exit 0



