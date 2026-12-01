# Philosophie de MorfMi OS

## L’ambition : un système qui s’adapte à l’utilisateur

MorfMi OS veut rendre la personnalisation du système accessible sans demander à l’utilisateur de devenir administrateur système. L’objectif est de partir d’un système simple à installer et prêt à l’emploi, puis de pouvoir l’adapter à sa façon de travailler sans avoir à apprendre comment il est construit.

Le projet privilégie la **liberté d’usage** : choisir ce que le système fait et comment il se comporte. Elle se distingue de la **liberté d’implémentation** : choisir les outils qui produisent ce comportement. Par exemple, l’utilisateur doit pouvoir décider quand ses notifications l’interrompent sans devoir comparer plusieurs gestionnaires de notifications. MorfMi OS fournit un ensemble cohérent de composants de départ : il ne bloque pas leur remplacement, mais n’en fait pas une étape de la personnalisation qu’il propose.

## Les moyens : des choix au service de cette ambition

### S’appuyer sur Linux sans en transférer la complexité à l’utilisateur

MorfMi OS s’appuie sur une distribution et des composants existants plutôt que de réimplémenter et maintenir leurs fonctions. L’image ISO est le moyen retenu à terme pour simplifier l’installation. Une distribution de base ne se juge donc pas seulement à la facilité de produire une ISO, mais aussi à la compatibilité matérielle et logicielle, à la simplicité des mises à jour et à la possibilité de retrouver un système fonctionnel après un problème.

### Privilégier des outils simples, ouverts et combinables

Dans l’esprit des outils Unix et de l’approche *suckless*, le projet privilégie des composants aux responsabilités claires, avec peu de couches techniques. Le but n’est pas d’avoir le moins de fonctionnalités possible, mais de réduire ce qu’il faut comprendre et maintenir pour les faire fonctionner ensemble. Pour qu’un agent puisse utiliser un outil de façon fiable, le code ouvert ne suffit pas : ses réglages, commandes et événements doivent être documentés, et ses interfaces doivent permettre de le piloter ou de le combiner avec d’autres outils sans adaptateur maison.

### Décrire le résultat plutôt que programmer son obtention

Pour répondre à un besoin, on cherche d’abord un réglage existant, puis une combinaison de composants qui savent déjà communiquer. On privilégie les configurations déclaratives qui décrivent l’état ou le comportement voulu plutôt qu’une suite de commandes à rejouer. Un outil est moins adapté si chaque demande courante se traduit par un script à maintenir. Si les possibilités de configuration ne suffisent pas, mieux vaut expliquer la limite que promettre une solution fragile.

### Utiliser l’IA pour personnaliser, pas pour faire tourner le système

L’agent IA sert à traduire un besoin formulé par l’utilisateur en changements de configuration. Il prend en charge la complexité technique sans décider à la place de l’utilisateur du comportement souhaité. Une fois les changements appliqués, le système doit continuer à fonctionner sans agent ni accès à un modèle.

Pour que cette délégation soit fiable, les outils doivent permettre d’examiner les changements, de les valider avant leur application et de revenir à une configuration fonctionnelle. Les permissions de l’agent doivent limiter les effets d’une erreur : de bonnes consignes ne remplacent ni un contrôle technique ni la possibilité d’un retour arrière.

## Trancher entre deux options

Partir d’un besoin utilisateur concret et vérifier comment chaque option y répond : que doit faire l’utilisateur lui-même ? Que peut-on obtenir par configuration ? Le résultat fonctionne-t-il sans IA et peut-on revenir en arrière ? À besoin couvert, privilégier la solution qui simplifie le plus l’usage sans reporter la complexité sur du code spécifique à maintenir.
