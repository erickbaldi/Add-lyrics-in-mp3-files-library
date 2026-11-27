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

# Conteggio cartelle .Trash-1000 e rimozione
TRASH_COUNT=$(find "$TARGET_DIR" -type d -name ".Trash-1000" | wc -l)
find "$TARGET_DIR" -type d -name ".Trash-1000" -exec rm -rf {} +

# Conteggio file corrispondenti e rimozione
FILES_COUNT=$(find "$TARGET_DIR" -type f \( \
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
\) | wc -l)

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

# Invio email di riepilogo tramite Python
python3 - "$TARGET_DIR" "$FILES_COUNT" "$TRASH_COUNT" << 'EOF'
import sys
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart

target_dir = sys.argv[1]
files_count = sys.argv[2]
trash_count = sys.argv[3]

SMTP_SERVER = "smtp.gmail.com"
SMTP_PORT = 587
EMAIL_MITTENTE = "erick.baldi.eb@gmail.com"
EMAIL_DESTINATARIO = "erickbaldi@yahoo.it"
PASSWORD = "hoae qumd tipq txjg"

messaggio = MIMEMultipart()
messaggio['From'] = EMAIL_MITTENTE
messaggio['To'] = EMAIL_DESTINATARIO
messaggio['Subject'] = "Server Linux Peppermint Erick 🧹 Pulizia Directory Completata!"

corpo_testo = f"""Ciao,
Il processo di pulizia sulla directory '{target_dir}' è terminato.

Ecco il riepilogo finale:
---------------------------------------------------------
🗂️ File rimossi: {files_count}
🗑️ Cartelle .Trash-1000 rimosse: {trash_count}
---------------------------------------------------------

A presto,
Erick
"""

messaggio.attach(MIMEText(corpo_testo, 'plain', 'utf-8'))

try:
    print("\n📧 Invio dell'email di notifica in corso...")
    server = smtplib.SMTP(SMTP_SERVER, SMTP_PORT)
    server.starttls()
    server.login(EMAIL_MITTENTE, PASSWORD)
    server.sendmail(EMAIL_MITTENTE, EMAIL_DESTINATARIO, messaggio.as_string())
    server.quit()
    print("✅ Email inviata con successo!")
except Exception as e:
    print(f"❌ Impossibile inviare l'email: {e}")
EOF
