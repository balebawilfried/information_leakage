#!/bin/bash

# Repetoire distant dans la mesure où, on travaille sur un VPS, donc faudra remplacer, cette valeur par la valeur de votre repertoire distant 
# (Webhook)
DISCORD_WEBHOOK=

# Repertoire de sortie
OUTPUT_DIR="$HOME/dossierjs"
# =================================

# Vérifier que l’utilisateur a passé un argument
if [ -z "$1" ]; then
    echo "Usage: $0 <fichier|dossier>"
    exit 1
fi

INPUT_PATH="$1"

# Vérification des prérequis
check_tools(){
    local tool="$1"
    if ! command -v "$tool" &> /dev/null; then
        echo "L'outil $tool n'est pas installé. Veuillez l'installer avant de continuer."
        exit 1
    fi
}

check_tools "jsecret"
check_tools "curl"
check_tools "sort"
check_tools "mantra"


# Fonction d’analyse d’un fichier donné
process_file(){
    local file="$1"
    local filename=$(basename "$file")

    # Créer le répertoire de travail dans /home/dossierjs
    local work_dir="$OUTPUT_DIR"
    mkdir -p "$work_dir"
    mkdir -p "$work_dir/secrets"
    cd "$work_dir" || { echo "Erreur: Impossible de changer de répertoire vers $work_dir"; return 1; }
    echo "Répertoire de travail: $(pwd)"

    local txtout="$work_dir/${filename}.txt"


    # Extraction des URLs .js (forcer grep en mode texte avec -a)
    grep -a -Eo 'https?://[^ ]+\.js' "$file" | sort -u > "$txtout" 2>/dev/null

    # Si on a trouvé des URLs
    if [ -s "$txtout" ]; then
        local secretfile="secretjs_${filename}.txt"
        > "$secretfile"

        # Analyse avec jsecret
        cat "$txtout" | jsecret >> "$secretfile" 2>/dev/null

        

        # Si on a trouvé des secrets
        if [ -s "$secretfile" ]; then
            cp "$secretfile" "$OUTPUT_DIR/secrets/$secretfile"
            echo "Envoi des données de $secretfile vers Discord..."
            curl -s -F "file1=@$OUTPUT_DIR/secrets/$secretfile" \
                 -F "payload_json={\"content\":\"Secrets de $secretfile\"}" \
                 "$DISCORD_WEBHOOK" > /dev/null
        fi
    fi
}

# Cas 1 : l’utilisateur a donné un dossier
if [ -d "$INPUT_PATH" ]; then
    for file in "$INPUT_PATH"/*; do
        [ -f "$file" ] && process_file "$file"
    done

# Cas 2 : l’utilisateur a donné un fichier
elif [ -f "$INPUT_PATH" ]; then
    process_file "$INPUT_PATH"

# Cas 3 : erreur
else
    echo "Erreur: $INPUT_PATH n'est ni un fichier ni un dossier valide."
    exit 1
fi

echo "Traitement terminé. Résultats dans $OUTPUT_DIR et envoyés sur Discord."
