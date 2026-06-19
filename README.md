# Installation 
1. Clone this repo/download thecha.sh
2. Move script to a dir in PATH and make it executable
```terminal
cp thecha.sh ~/.local/bin/thecha
chmod +x ~/.local/bin/thecha
```

# Command Summary
| Command             | Description 
|---------------------|-------------------------------------
| `thecha -l`         | List all available themes 
| `thecha -c <theme>` | Change theme
| `thecha -h`         | Show help 

# Description
A simple script to make swapping about different config (or any) files less of a hassle. I made this so changing wallpaper and themes would be easier for me.

File structure:
```
~/.config/thecha/
├── themes/
│   ├── cleancat/                    # theme folder 1
│   │   ├── hyprpaper                
│   │   ├── nvim
│   │   └── wofi
│   ├── gruvbox/                     # theme folder 2 
│   │   └──...
│   ...
└── config_map                       # Maps source to destination
```
In `thecha/themes/`, each theme should have a folder of its own. Let's say we have the theme `cleancat`:
`thecha/themes/cleancat/` contains files named according to the lefthand side of each line in config_map:
`config_map`:
```
hyprpaper   : .config/hypr/hyprpaper.conf
nvim        : .config/nvim/lua/plugins.lua
wofi        : .config/wofi/style.css
```
You don't necessarily need a file for every line in the map. The map just includes all config locations you might want to work with.

The right hand side is the file path to which ever config you want to replace with the file named whatever's on the left in the respective theme folder.
E.g, `thecha -c cleancat` results in `cleancat/hyprpaper` replacing `.config/hypr/hyprpaper.conf`, and etc for the rest of the files.
