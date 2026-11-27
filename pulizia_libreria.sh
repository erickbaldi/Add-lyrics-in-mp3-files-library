#!/bin/bash

# Controllo se è stato fornito un argomento
if [ -z "$1" ]; then
  echo "Errore: Nessuna directory specificata."
  echo "Uso: $0 /percorso/della/directory"
  exit 1
fi

TARGET_DIR="$1"

# Controllo se il percorso specificato è una directory valida
if [ ! -d "$TARGET_DIR" ]; then
  echo "Errore: '$TARGET_DIR' non è una directory valida."
  exit 1
fi

echo "Avvio pulizia nella directory: $TARGET_DIR"

# Rimozione della cartella .Thrash-1000 e di tutto il suo contenuto
find "$TARGET_DIR" -type d -name ".Thrash-1000" -exec rm -rf {} +

# Esecuzione con operatori logici standard
find "$TARGET_DIR" -type f \( \
  -iname "*.old" -o -iname "*.backup" -o -iname "*.log" -o -iname "*.txt" -o -iname "*.pdf" \
  -o -iname "*.gif" -o -iname "*.doc" -o -iname "*.exe" -o -iname "*.bat" -o -iname "*.cmd" \
  -o -iname "*.py" -o -iname "*.sh" -o -iname "*.xls" -o -iname "*.xlsm" -o -iname "*.bmp" \
  -o -iname "*.tif" -o -iname "*.md" -o -iname "*.cue" -o -iname "*.dll" -o -iname "*.m3u" \
  -o -iname "*.m3u8" -o -iname "*.rar" -o -iname "*.rtf" -o -iname "*.zip" -o -iname "*.7z" \
  -o -iname "*.ogg" -o -iname "*.ogv" -o -iname "*.mpg" -o -iname "*.mpeg" -o -iname "*.wma" \
  -o -iname "*.wmv" -o -iname "*.wav" -o -iname "*.flac" -o -iname "*.ini" \
  -o -iname "*.webm" -o -iname "*.apk" -o -iname "*.bin" -o -iname "*.m4a" -o -iname "*.mov" \
  -o -iname "*.mkv" -o -iname "*.avi" -o -iname "*.qt" -o -iname "*.mpc" -o -iname "*.mpp" \
  -o -iname "*.mp+" -o -iname "*.tar" -o -iname "*.gz" -o -iname "*.bz2" -o -iname "*.tgz" \
  -o -iname "*.asx" -o -iname "*.wpl" -o -iname "*.xspf" -o -iname "*.pla" -o -iname "*.part" \
  -o -iname "*.jar" -o -iname "*.wsv" -o -iname "*.csv" -o -iname "*.sql" -o -iname "*.script" \
  -o -iname "*.asp" -o -iname "*.aspx" -o -iname "*.cer" -o -iname "*.nfo" -o -iname "*.sfv" \
  -o -iname "*.url" \
\) -delete

echo "Pulizia completata!"
