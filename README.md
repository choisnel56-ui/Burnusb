# Burnusb

Widget Windows pour effacer et reformater des clés USB, en un seul fichier.

![Burnusb](docs/apercu.png)

## Utilisation

1. Double-cliquer sur `Burnusb.cmd` et accepter la demande d'administrateur.
2. Brancher les clés, les cocher.
3. Choisir exFAT, NTFS, FAT32 ou ext4, puis **EFFACER**.

**Effacement complet** : la clé est réécrite avec des zéros (long). En mode rapide, les fichiers restent récupérables.

**Mode atelier** : chaque clé branchée après l'activation est effacée après 5 secondes, sans autre confirmation.

Clic droit sur le widget : créer un raccourci avec l'icône sur le bureau.

## Sécurités

- Seuls les disques USB de 256 Go maximum sont proposés.
- Le disque Windows et celui qui contient le programme sont exclus.
- En mode atelier, seuls les supports amovibles sont effacés.

En FAT32, une clé de plus de 32 Go reçoit une partition d'environ 32 Go.

## Format ext4 (Linux)

Il faut [Cygwin](https://cygwin.com) dans `C:\cygwin64` avec le paquet `e2fsprogs`. Sans lui, le bouton ext4 est grisé. Une clé en ext4 n'est pas lisible sous Windows.
