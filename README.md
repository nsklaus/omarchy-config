# omarchy-config

La configuration de mon bureau [Omarchy](https://omarchy.org), pour la retrouver sur une
machine où Omarchy vient d'être installé.

## Installer

```bash
git clone https://github.com/nsklaus/omarchy-config ~/Sources/omarchy-config
~/Sources/omarchy-config/config install
```

Le script :

1. propose d'enlever les applications et les webapps fournies avec Omarchy, et
   désinstalle tmux et Herdr ;
2. installe les plugins [omarchy-switcher](https://github.com/nsklaus/omarchy-switcher),
   [hyprland-touchpad-zoom](https://github.com/nsklaus/hyprland-touchpad-zoom) et
   [Removable Drives](https://github.com/Wian47/omarchy-removable-drives) ;
3. copie les fichiers de `home/` dans le dossier personnel. Ceux qu'il remplace sont
   gardés dans `~/omarchy-config-backup/` ;
4. installe les thèmes additionnels listés dans `themes`, met le thème, le fond d'écran et
   la transparence notés dans `apparence`, puis redémarre l'interface.

## Ce qu'il y a dedans

- **Bureau** (`hypr/`) : raccourcis, focus au clic, glisser à trois doigts, zoom, bordures,
  transparence. `monitors.lua` règle l'échelle d'un écran nommé `eDP-2` : à adapter à la
  machine (`hyprctl monitors` donne le nom).
- **Barre et menus** (`omarchy/`) : disposition, espacement réduit, pas de dock, ni écran
  de veille ni verrouillage automatiques.
- **Fonds d'écran** (`Pictures/backgrounds/`) et **thèmes** (`themes`) : ceux que j'utilise.
- **Son** (`wireplumber/`) : volume de l'enceinte Bluetooth Marshall Acton II réglé par
  l'ordinateur.
- **Terminal** : `.bashrc`, sans les alias de tmux et Herdr.
- **Programmes** : réglages de `mpv`, `lf` et `newsboat`, à installer soi-même. Les scripts, polices et
  icônes de `mpv` viennent de leurs auteurs respectifs. Pour `newsboat`, un filtre enlève
  les shorts et les vidéos pas encore disponibles des flux YouTube : dans `urls`, écrire
  `filter:ytf:` devant l'adresse.
- **Texte** : gras partout, taille 12 dans le terminal (foot).

Ni programmes, ni données personnelles : seulement des réglages.

## Le script `config`

Il se lance depuis le dépôt :

```bash
cd ~/Sources/omarchy-config
./config push
```

| Commande | Effet |
|---|---|
| `./config install` | met tout en place sur un Omarchy neuf |
| `./config push [message]` | copie les réglages de cette machine, montre ce qui a changé, demande confirmation, puis envoie sur GitHub |
| `./config pull` | récupère la version de GitHub et la met en place |
| `./config list` | les fichiers suivis, et ceux qui ont changé |
| `./config check [chemin]` | ce qui n'est pas suivi dans un dossier, ou dans tous les dossiers suivis |
| `./config add <chemin>` | suit un fichier, ou tous ceux d'un dossier |
| `./config remove <chemin>` | ne le suit plus, sans toucher à l'original |
| `./config save` | copie dans le dépôt, sans rien envoyer |

Les chemins sont ceux des vrais fichiers, par exemple `~/.config/mpv`.

- `add` et `remove` partent au `push` suivant.
- Le fond d'écran et le thème en cours s'ajoutent à chaque `push`, et y restent. Pour
  retirer un fond : `remove`. Pour un thème : effacer sa ligne dans `themes`.
- Un fichier créé plus tard dans un dossier suivi n'est pas ajouté tout seul : `check` le
  montre.
- `pull` remplace les réglages de la machine. Les anciens sont gardés dans
  `~/omarchy-config-backup/`. Il n'installe pas les plugins, c'est `install` qui le fait.
- Pour `push` depuis une autre machine, il faut d'abord se connecter avec `gh auth login`
  et donner son nom et son adresse à git.
- Un fichier retiré reste dans l'historique de GitHub s'il a déjà été envoyé.
