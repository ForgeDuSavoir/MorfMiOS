# Guide de travail — MorfMi OS

## Structure du projet

- `README.md` : présentation du projet et point d’entrée de la documentation pour l’utilisateur final.
- `docs/` : documentation détaillée du projet, dont `docs/Philosophie.md` pour la vision et les principes.
- `ToDo.md` : liste des tâches à faire et des tâches terminées en attente de commit.
- `brainstorming/` : notes de travail privées, dont les réflexions personnelles et la synthèse de la discussion avec ChatGPT. Exclure tout le dossier du versionnement avec `/brainstorming/` dans le `.gitignore` à la racine du projet. Ne pas publier ces notes.
- `scripts/` : scripts propres au projet, dont `scripts/commit.sh`.

Consulte les notes de travail si elles sont utiles à la tâche. Une piste dans ces notes n’est pas une décision validée. Si un choix structurant reste ouvert, demande confirmation avant de le présenter comme acquis.

## Documentation

- Lorsqu’une décision est validée, mets à jour la documentation concernée dans le même lot de changements. Remplace les informations devenues obsolètes plutôt que d’ajouter une note par-dessus.
- Décris uniquement l’état actuel du projet et les décisions en vigueur. Lorsque la raison d’un choix aide à le comprendre ou à l’appliquer, résume-la brièvement.
- Ne consigne pas le déroulement des discussions, les options abandonnées ou l’historique des modifications : Git conserve l’historique.
- Reste concis. Évite les répétitions et ne crée un nouveau document que s’il répond à un besoin concret. Place la documentation détaillée dans `docs/` et garde le `README.md` comme point d’entrée vers les pages utiles.

## Tâches et commits

Depuis la racine, lance `./scripts/commit.sh "Message du commit"` (ou omets le message pour le saisir à l’invite). La branche doit suivre une branche distante. Le script lance `git pull`, indexe tous les changements non ignorés, crée le commit, nettoie `ToDo.md`, puis lance `git push`. Si le fichier de travail diffère de la version commitée, le script le laisse intact.

1. Ajoute les nouvelles tâches dans `ToDo.md` sous la forme `- [ ] Tâche`. Coche-les (`- [x]`) uniquement quand elles sont terminées.
2. Lors d’un commit, inclus `ToDo.md` avec les tâches nouvellement cochées correspondant au travail commité. Ne retire pas ces coches avant le commit.
3. Après la réussite du commit, retire du fichier de travail uniquement les tâches dont la coche figure dans ce commit. Laisse les autres tâches intactes. Le nettoyage sera inclus au prochain commit : ne modifie pas le commit qui enregistre les coches.
