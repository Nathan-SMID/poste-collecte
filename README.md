# poste-collecte

Script qui relève l'état du système et du réseau d'un Raspberry Pi et l'enregistre dans un rapport horodaté.

Contenu du dépôt

- `scripts/etat_systeme.sh` : le script de collecte
- `docs/installation.md` : la mise en service du Raspberry Pi
- `docs/reseau.md` : la configuration réseau
- `.gitignore` : les fichiers à ne pas mettre dans le dépôt

Installation

1. Avoir un raspberry
2. Se connecter au raspberry en SSh 
3. installer git.
4. Cloner le dépôt 
5. rendre le script exécutable.
6. lancer le script
7. voir les resultats

Utilisation

```bash
git clone https://github.com/Nathan-SMID/poste-collecte.git
chmod +x poste-collecte/scripts/etat_systeme.sh
mkdir -p ~/rapports
./poste-collecte/scripts/etat_systeme.sh ~/rapports
```

Auteur

Nathan Smid
