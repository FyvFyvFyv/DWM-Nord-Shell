xrdb -merge ~/.config/dwm/resources.conf
xrandr \
    --output DP-3 --primary --mode 2560x1440 --rotate normal \
    --output HDMI-1 --mode 2560x1440 --above DP-3 --rotate inverted &
setxkbmap -layout us,ru -option grp:alt_shift_toggle &
picom --config ~/.config/dwm/picom.conf &
feh --no-fehbg --bg-scale ~/.config/dwm/1.png ~/.config/dwm/1.png &
chmod +x ~/.config/dwm/bar.sh
while true; do 
    ~/.config/dwm/bar.sh 
    sleep 1 
done &
exec dwm
