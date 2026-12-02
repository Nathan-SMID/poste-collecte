#!/bin/bash
if [ $# -ne 1 ]; then
    echo "usage : $0 dossier" >&2
    exit 1
fi
dossier="$1"
if [ ! -d "$dossier" ]; then
    echo "le dossier $dossier existe po" >&2
    exit 2
fi
if [ ! -w "$dossier" ]; then
    echo "le dossier $dossier peut pas etre modif" >&2
    exit 3
fi
fichier="$dossier/etat_$(date +%Y%m%d_%H%M%S).txt"
passerelle=$(ip route | grep default | head -n 1 | awk '{print $3}')
{
    echo "info pc "
    echo "Nom d'hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "uname : $(uname -m)"
    echo "ressource"
    df -h /
    free -h
    echo "reseau"
    ip -4 addr | grep inet
    echo "passerelle : $passerelle"
    grep nameserver /etc/resolv.conf
    echo
    echo "connection"
    if ping -c 1 -W 2 "$passerelle" > /dev/null 2>&1; then
        echo "passe relle : OK"
    else
        echo "nul"
    fi

    if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
        echo "internet : c bon"
    else
        echo "Internet : echec"
    fi

    if ping -c 1 -W 2 google.com > /dev/null 2>&1; then
        echo "DNS : ok"
    else
        echo "DNS : echec"
    fi
    echo
    echo "proces"
    ps aux --sort=-%mem | head -n 6
} > "$fichier"
echo "rapport dans : $fichier"
exit 0
