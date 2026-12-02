Installation

1. Installer git :

sudo apt update
sudo apt install -y git


2. Récupérer le script :

git clone https://github.com/Nathan-SMID/poste-collecte.git
chmod +x poste-collecte/scripts/etat_systeme.sh

3. Lancer le script :

mkdir -p ~/rapports
./poste-collecte/scripts/etat_systeme.sh ~/rapports

