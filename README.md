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

## Installer sur un autre PC (Windows 10 ou 11)

### 1. Burnusb
1. Sur la page GitHub : **Code** puis **Download ZIP** (connexion au compte nécessaire tant que le dépôt est privé).
2. Clic droit sur le ZIP > **Propriétés** > cocher **Débloquer** > OK, puis **Extraire tout** dans `Documents\Burnusb`.
3. Double-cliquer sur `Burnusb.cmd` et accepter la demande d'administrateur. Si « Windows a protégé votre ordinateur » s'affiche : **Informations complémentaires** > **Exécuter quand même**.
4. Clic droit sur le widget > **Créer un raccourci sur le bureau**.

Pour exFAT, NTFS et FAT32, il n'y a rien d'autre à installer.

### 2. Format ext4 (facultatif) : Cygwin + e2fsprogs
1. Télécharger `setup-x86_64.exe` sur <https://cygwin.com>.
2. Le lancer : **Install from Internet**, dossier `C:\cygwin64` (ne pas le changer), puis choisir un miroir.
3. Dans la liste des paquets : **View** = **Full**, chercher `e2fsprogs`, choisir la version la plus récente dans la colonne **New**.
4. **Suivant** jusqu'à la fin, puis relancer Burnusb : le bouton **ext4** n'est plus grisé.

Ou en une seule ligne, depuis PowerShell ouvert dans le dossier du téléchargement :

    .\setup-x86_64.exe -q -P e2fsprogs -R C:\cygwin64 -s https://mirrors.kernel.org/sourceware/cygwin/

Une clé en ext4 n'est pas lisible sous Windows : si Windows propose de la formater, cliquer sur **Annuler**.
