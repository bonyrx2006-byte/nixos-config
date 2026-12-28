P=spotify
COVER=/tmp/np-cover.jpg
W=20; H=10          # размер обложки в клетках
X=$((W + 2))        # колонка, с которой начинается текст
TW=30               # ширина текстовой области и прогресс-бара
last=""

tput civis
trap 'tput cnorm; kitten icat --clear; clear' EXIT
clear

# line СТРОКА КОЛОНКА ТЕКСТ
line() { tput cup "$1" "$2"; tput el; printf '%s' "$3"; }

# обрезка длинных названий
cut_to() { local s="$1" n="$2"; [ "${#s}" -gt "$n" ] && s="${s:0:$((n-1))}…"; printf '%s' "$s"; }

while true; do
  title=$(playerctl -p $P metadata title 2>/dev/null)
  url=$(playerctl -p $P metadata mpris:artUrl 2>/dev/null)
  key="$title|$url"

  if [ -z "$title" ]; then
    if [ "$last" != "none" ]; then
      last="none"; kitten icat --clear; clear
      echo "Ничего не играет"
    fi
    sleep 1; continue
  fi

  if [ "$key" != "$last" ]; then
    last="$key"
    curl -sL "$url" -o "$COVER"
    clear
    kitten icat --clear
    kitten icat --align left --scale-up --place "${W}x${H}@0x0" "$COVER"
  fi

  artist=$(playerctl -p $P metadata artist)
  album=$(playerctl -p $P metadata album)
  status=$(playerctl -p $P status)
  pos=$(playerctl -p $P position 2>/dev/null | cut -d. -f1)
  len=$(( $(playerctl -p $P metadata mpris:length) / 1000000 ))

  filled=$(( len > 0 ? pos * TW / len : 0 ))
  fill=$(printf '%*s' "$filled" '')
  rest=$(printf '%*s' $((TW - filled)) '')
  bar="${fill// /█}${rest// /░}"

  # текст по вертикали примерно по центру обложки
  r=$(( H / 2 - 3 ))
  [ "$r" -lt 0 ] && r=0

  line $((r))     $X "$(cut_to "$title" $TW)"
  line $((r + 1)) $X "$(cut_to "$artist" $TW)"
  line $((r + 2)) $X "$(cut_to "$album" $TW)"
  line $((r + 4)) $X "$bar"
  line $((r + 5)) $X "$(printf '%d:%02d / %d:%02d  [%s]' $((pos/60)) $((pos%60)) $((len/60)) $((len%60)) "$status")"

  sleep 1
done
