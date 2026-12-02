#!/bin/bash
set -e

BASE="${BASE:-/home/bob/Documents}"
FLAG="${FLAG:-CIEL{find_et_grep_sont_vos_amis}}"

# Nettoyage au cas où le conteneur redémarre
rm -rf "$BASE"
mkdir -p "$BASE"

# Création du fichier d'indice dans /home/bob/LISEZMOI.txt
cat > "$(dirname "$BASE")/LISEZMOI.txt" <<EOT
Bienvenue sur le serveur de la Cogip.
Un administrateur a oublié un secret quelque part dans le dossier Documents.
Retrouvez-le, il a la forme CIEL{...}
EOT

# Génération d'une arborescence "bruit" (dossiers et fichiers factices)
SERVICES=("RH" "Comptabilite" "Projets" "Archives" "Infra_Reseau" "Marketing")
ANNEES=("2023" "2024" "2025" "2026")

for srv in "${SERVICES[@]}"; do
    for an in "${ANNEES[@]}"; do
        DOSSIER="$BASE/$srv/$an"
        mkdir -p "$DOSSIER"
        for i in $(seq 1 15); do
            echo "Rapport interne $srv - Année $an - Document n°$i : RAS." > "$DOSSIER/note_${i}.txt"
            echo "LOG [INFO] Sauvegarde effectuée le 12/05/$an" > "$DOSSIER/audit_${i}.log"
        done
    done
done

# Dissimulation du secret :
# 1. Dossier caché (.config_sys)
# 2. Fichier caché (.backup_cle)
# 3. Contenu encodé en Base64
DOSSIER_CACHE="$BASE/Infra_Reseau/2025/.config_sys"
mkdir -p "$DOSSIER_CACHE"

FLAG_B64=$(echo -n "$FLAG" | base64)

cat > "$DOSSIER_CACHE/.backup_cle" <<EOT
# Sauvegarde temporaire admin - Ne pas supprimer
TOKEN_ADMIN=$FLAG_B64
EOT
