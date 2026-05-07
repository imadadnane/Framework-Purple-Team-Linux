#!/bin/bash
# Script de déploiement automatique pour Kali -> Metasploitable

# --- CONFIGURATION (CHANGEZ L'IP ICI !) ---
TARGET_IP="192.168.62.133" 
TARGET_USER="msfadmin"
TARGET_PASS="msfadmin"

# Dossiers
LOCAL_PROJECT_DIR="$HOME/framework_redblue" # Le dossier sur votre Kali
REMOTE_DIR="/tmp/framework_redblue"         # Où ça ira sur la victime

# Couleurs pour faire joli
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}[1/5] Nettoyage de l'ancien projet sur la cible...${NC}"
sshpass -p "$TARGET_PASS" ssh -o StrictHostKeyChecking=no $TARGET_USER@$TARGET_IP "rm -rf $REMOTE_DIR"

echo -e "${BLUE}[2/5] Envoi du nouveau code vers la cible...${NC}"
# On envoie tout le dossier framework_redblue vers /tmp/
sshpass -p "$TARGET_PASS" scp -O -o StrictHostKeyChecking=no -r "$LOCAL_PROJECT_DIR" $TARGET_USER@$TARGET_IP:/tmp/

echo -e "${BLUE}[3/5] Activation des permissions sur la cible...${NC}"
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "chmod +x $REMOTE_DIR/framework.sh $REMOTE_DIR/modules/*/*.sh"

echo -e "${BLUE}[4/5] Exécution du test : $1 ...${NC}"
# On lance le framework en mode root (sudo) via ssh
COMMAND="echo $TARGET_PASS | sudo -S $REMOTE_DIR/framework.sh --mode $1"
sshpass -p "$TARGET_PASS" ssh -t $TARGET_USER@$TARGET_IP "$COMMAND"

echo -e "${BLUE}[5/5] Récupération des rapports sur Kali...${NC}"
mkdir -p ~/Rapports_Projet5
sshpass -p "$TARGET_PASS" scp -O -r $TARGET_USER@$TARGET_IP:$REMOTE_DIR/reports/* ~/Rapports_Projet5/ 2>/dev/null
sshpass -p "$TARGET_PASS" scp -O -r $TARGET_USER@$TARGET_IP:/tmp/*_report.txt ~/Rapports_Projet5/ 2>/dev/null

echo -e "${GREEN}[SUCCÈS] Terminé ! Regardez dans le dossier ~/Rapports_Projet5${NC}"
# ... (votre code existant d'exécution du framework) ...

echo -e "\n[INFO] Tentative de récupération des rapports offensifs..."
mkdir -p ./reports

# Récupération automatique des fichiers créés par les modules offensifs
sshpass -p "$TARGET_PASS" scp -o StrictHostKeyChecking=no "$TARGET_USER@$TARGET_IP:/tmp/pivot_report.txt" ./reports/pivot_report_$(date +%H%M).txt 2>/dev/null
sshpass -p "$TARGET_PASS" scp -o StrictHostKeyChecking=no "$TARGET_USER@$TARGET_IP:/tmp/arp_sniff_report.txt" ./reports/arp_report_$(date +%H%M).txt 2>/dev/null

if [ $? -eq 0 ]; then
    echo -e "  \033[0;32m✓\033[0m Rapports récupérés dans le dossier ./reports/"
else
    echo -e "  (Aucun rapport offensif trouvé à récupérer, normal si mode Scan)"
fi

# Fin du script
