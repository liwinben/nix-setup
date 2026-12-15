dir="$HOME/Pictures/Screenshots"

accent=$(awk '$1 == "color4" {print $2; exit}' \
    "$HOME/.config/theme/colors-kitty.conf")

geometry=$(slurp \
    -b "#00000080" \
    -c "${accent}ff" \
    -s "#00000000" \
    -w 2) || exit 0

[ -n "$geometry" ] || exit 0

mkdir -p "$dir"

grim -g "$geometry" -t ppm - | satty --filename -
