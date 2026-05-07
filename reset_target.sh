#!/bin/bash
# Script TOTAL RESET : Remet la cible à l'état vulnérable (Score 0)
# Annule : Hardening SSH, Hardening Kernel, et Hardening Reverse Shell

TARGET_IP="192.168.62.133" # <--- VÉRIFIEZ VOTRE IP
TARGET_USER="msfadmin"
TARGET_PASS="msfadmin"

echo "=== REMISE À ZÉRO TOTALE DE LA CIBLE ==="

# 1. Restauration de SSH (Remettre la config vulnérable)
echo "[1/4] Restauration de SSH..."
sshpass -p "$TARGET_PASS" ssh -o StrictHostKeyChecking=no $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S cp /etc/ssh/sshd_config.bak /etc/ssh/sshd_config 2>/dev/null"
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S /etc/init.d/ssh restart"

# 2. Restauration du Kernel (Remettre les failles Sysctl)
echo "[2/4] Restauration des failles Kernel..."
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S sysctl -w net.ipv4.tcp_syncookies=0"
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S sysctl -w net.ipv4.conf.all.accept_redirects=1"
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S sysctl -w net.ipv4.conf.all.accept_source_route=1"

# 3. Restauration de la Backdoor (Annuler la protection Reverse Shell)
echo "[3/4] Réactivation de Netcat et nettoyage Firewall..."
# On remet les droits d'exécution sur Netcat (chmod 755)
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S chmod 755 /bin/nc /usr/bin/nc 2>/dev/null"
# On vide le pare-feu (Supprime la règle qui bloquait le port 4444)
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "echo $TARGET_PASS | sudo -S iptables -F"

# 4. Nettoyage des fichiers temporaires
echo "[4/4] Nettoyage des rapports..."
sshpass -p "$TARGET_PASS" ssh $TARGET_USER@$TARGET_IP "rm -rf /tmp/framework_redblue /tmp/score_*.txt /tmp/f"

echo -e "\n\033[0;32m[TERMINE] La machine est VULNÉRABLE (Score 0).\033[0m"
echo "SSH Root: OK | Netcat: OK | Firewall: VIDÉ"
