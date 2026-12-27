# abhijay · bspwm rice

An ultra-lightweight, zero-bloat bspwm rice. Two themes (`aline`, `z0mbi3`),
a clickable lemonbar panel, and no picom / eww / polybar bloat.

**Repo:** https://github.com/abhijay/abhijay-dotfiles

> This rice is based on [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles),
> which is licensed under the GPL-3.0. This fork is also released under GPL-3.0
> (see `LICENSE`).

## Themes
- `aline` (kept)
- `z0mbi3` (kept)

Switch themes with `RiceSelector` or by editing `~/.config/bspwm/.rice`.

## Panel
A lemonbar panel (`~/.config/bspwm/src/bar.sh`) replaces the former polybar +
eww + picom stack. It shows clickable BSPWM workspaces, the active window
title, RAM, CPU load, battery, volume, Wi-Fi, and a clock. Colors are pulled
dynamically from the active theme's `theme-config.bash`.

## Installation Steps 
 Install dependencies 
 sudo pacman -S --needed bspwm sxhkd xorg-server xorg-xinit xorg-xsetroot rofi dunst feh alacritty pamixer brightnessctl lm_sensors jq ttf-jetbrains-mono-nerd 

INSTALL THIS TOO FROM AUR 
yay -S lemonbar-xft-git

2. clone the repo to yur home drectory by git clone https://github.com/JustAbhijay23/another-bspwm-rice.git
3. after that do cd ~/dotfiles or check where the dotfiles are loacated by running ls

   ## NOW COPY THE DOTFILES
# Copy config folders (bspwm, sxhkd, etc.)
cp -r ~/dotfiles/config/* ~/.config/

# Copy home directory dotfiles (.xinitrc, .bashrc, etc., if present)
cp -r ~/dotfiles/home/.* ~/ 2>/dev/null || true
cp -r ~/dotfiles/home/* ~/ 2>/dev/null || true

## MAKE SCRIPTS EXECUTABLE 

chmod +x ~/.config/bspwm/bspwmrc
find ~/.config/bspwm/ -type f -name "*.sh" -exec chmod +x {} +

## FINAL STEPS 

REBOOT AND LOGIN FROM YOUR LOGIN MANAGER AND ENJOY MY DOTFILES 

IF YOU FACE ANY PROBLEMS WITH DOTFILES CONTACT ME ON TELEGRAM 
@abhijay23

IF U WANT TO SUPPORT ME WITH SOME KIND WORDS I WILL REALLY APPRECIATE IT MEANS A LOT FOR A STUDENT

##OH YEAH SOME KEYBINDS U SHOULD KNOW 

⌨️ Keybindings

Key Combination| Action
"Super + X"| Close Window
"Super + Enter"| Open Terminal
"Super + Alt + Enter"| Open Floating Terminal
"Alt + Space"| Display Theme Selector
"Super + Space"| Open Application Menu
"Super + Alt + Space"| Open Bar Selector
"Super + Alt + W"| Open Wallpaper Selector
"Super + Alt + H"| Hide Bars
"Super + Alt + U"| Unhide Bars
"Super + Alt + S"| Take Screenshot
"Ctrl + Alt + Plus"| Increase Focused Window Transparency
"Ctrl + Alt + Minus"| Decrease Focused Window Transparency
"Ctrl + Alt + T"| Change Focused Window Transparency
"Ctrl + Super + Alt + P"| Power Off Computer
"Ctrl + Super + Alt + R"| Restart Computer
"Ctrl + Super + Alt + K"| Force Kill Window/Process
"Super + Alt + R"| Restart BSPWM
"Alt + F1"| Show Keybindings Cheatsheet ( may not work 🤫)


## License
GPL-3.0. Based on gh0stzk/dotfiles.
