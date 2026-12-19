# LPRoles — rôles supplémentaires pour LOCKDOWN Protocol

Version 0.16.2, **jamais lancée en jeu**, pas encore publiée sur GitHub (https://github.com/Freyzah/LPRoles). La dernière version publiée est la 0.16.1, jouée à 7 le 19 décembre 2026 : c'est elle que reçoit la mise à jour automatique tant que la 0.16.2 n'est pas publiée. Ce document décrit la 0.16.2.

À partir de la 0.9.0, le mod se met à jour tout seul au lancement du jeu (voir « Mise à jour automatique »). Vos amis installent la 0.9.0 une dernière fois à la main, avec l'archive complète `LPRoles-<version>-pour-les-joueurs.zip` (ou celle de la 0.9.0, qui se mettra à jour seule).

**État des tests :**
- **0.1.0** : testée en solo par l'hôte (chargement, rêve, recharge, envol, carte du Shérif).
- **0.2.1** et **0.2.2** : plantaient le jeu au chargement, en construisant l'onglet LPROLES.
- **0.2.3** : testée en jeu le 3 octobre 2026. Tout fonctionne d'après l'utilisateur, onglet LPROLES compris.
- **0.3.0** : ajoute neuf rôles et renomme l'Infecteur en Recruteur. Pas encore lancée en jeu.
- **0.3.1** : ajoute la touche « consommer l'objet en main ». Testée en jeu par l'utilisateur : elle fonctionne.
- **0.3.2** : le Rêveur et la Fée ne voient plus leurs mains ni l'objet tenu pendant qu'ils sont fantômes.
- **0.3.3** : l'onglet LPROLES est placé juste après « Règles » dans la colonne des onglets. Pas encore lancée en jeu.
- **0.3.4** : après consommation, le bocal devient sale (à nettoyer dans la machine prévue), au lieu de redevenir propre. Pas encore lancée en jeu.
- **0.4.0** : nouveau rôle Métamorphe, et page du rôle sur la tablette. La page ne s'affichait pas.
- **0.4.1** : la page trouve la tablette par la tablette en main. Testée en jeu : elle fonctionne.
- **0.4.2** : l'onglet LPROLES et la page de la tablette montrent où en est le rôle (utilisations, effet en cours, temps restant, cible) et comment l'utiliser, avec les valeurs réglées par l'hôte. Testée en jeu : les textes s'affichent.
- **0.4.3** : page de la tablette mise en forme. Testée : couleurs déformées par l'écran de la tablette.
- **0.5.0** : page de la tablette refaite avec les « encres » de l'écran, son de consommation personnalisé, rôles Nettoyeur et Clandestin. Testée : page de la tablette nette, test des couleurs fait.
- **0.5.1** : noms de plantes dans la couleur de la plante sur la tablette ; test des couleurs retiré. Testée à deux : le jeu plantait à la fin de la session (défaut présent depuis la 0.5.0).
- **0.5.2** : correction de ce plantage. Pas encore lancée en jeu.
- **0.5.3** : le son de consommation n'est plus coupé à la fin ; les mises à jour ne touchent plus au dossier `sounds`. Testée : le son se joue en entier. À deux joueurs, le second n'a reçu aucun rôle (réglages « Joueurs minimum » à 4 ou plus).
- **0.5.4** : l'hôte est prévenu quand des rôles activés ne sont pas attribués faute de joueurs ; réglage de test « Ignorer les joueurs minimum » ; journal du mod conservé d'un lancement à l'autre. Pas encore lancée en jeu.
- **Test à deux du 3 octobre (version 0.5.3)** : Recruteur, Médium, Clandestin, Martyr et Liés fonctionnent. Défauts relevés : plantage du Métamorphe, Traqueur sans vue à travers les murs, Revenant réduit à une faible lumière, sphère rouge pour la personne sûre du Shérif, sphères restées au-dessus des têtes dans le lobby.
- **0.6.0** : corrige ces cinq défauts ; les Liés deviennent un lien qui s'ajoute aux rôles ; le rappel « détails » disparaît de l'annonce des rôles. Testée à deux : chez la joueuse invitée, plus d'onglet, de bandeau ni de page de tablette après avoir rejoint la partie.
- **0.6.1** : l'horloge du mod tourne dans le fil du jeu et se relance si elle s'arrête ; la sécurité anti-plantage ne coupe plus l'onglet ni la page pour de bon ; F10 remet tout en route ; le mod signale une installation incomplète. Pas encore lancée en jeu.
- **0.7.0** : chaque rôle à utilisations limitées a un objet de recharge, plante ou poisson. Retour de l'utilisateur : le Médium garde les yeux fermés quand sa vision commence.
- **0.7.1** : les yeux se rouvrent tout seuls dès qu'un pouvoir est lancé en fermant les deux yeux (Rêveur, Médium, Clandestin, Revenant, recharge par les yeux). Testée à deux : Métamorphe et recharge par un poisson fonctionnent. Retour de l'utilisateur : des descriptions de la tablette semblent boguées ou incomplètes.
- **0.7.2** : toutes les descriptions relues et corrigées ; la tablette ne garde plus de lignes de la page précédente. Pas encore lancée en jeu.
- **0.7.3** : les descriptions ne parlent plus des joueurs sans le mod (tous l'auront). Pas encore lancée en jeu.
- **0.7.4** : pendant l'envol de la Fée, les autres voient une boule violette à la place de son corps. Testée à deux : la boule apparaît, mais le corps reste visible.
- **0.7.5** : le corps de la Fée est réellement caché pendant l'envol ; boule de 25 cm ; envol de 5 s. Le journal note comment chaque réglage est changé ; un lien est révélé en une ligne à la fin. Testée à deux : tout fonctionne.
- **0.7.6** : le Métamorphe garde sa propre couleur dans la liste des joueurs pendant le déguisement. Jouée à cinq le 6 octobre ; ce correctif n'est pas confirmé (le journal de l'hôte dit n'avoir pas trouvé sa propre ligne). Un blocage du jeu au lancement d'une partie, cause non établie (D72).
- **0.8.0** : une touche lance tous les pouvoirs (les yeux fermés ne servent plus qu'au Rêveur) ; le Métamorphe peut prendre l'apparence d'un cadavre ; le Shérif n'a plus de carte dans son sac, une carte d'accès posée dans le vaisseau lui est montrée en surbrillance. Installée avec la 0.8.3 ; pas encore lancée en jeu.
- **0.8.1** : le protégé de l'Ange gardien se relève même s'il était le dernier employé en vie, sans que la partie se termine. Installée avec la 0.8.3 ; pas encore lancée en jeu.
- **0.8.2** : le lien des Liés ne joue plus qu'une fois : un lié relevé (par un Ange gardien, par exemple) n'est pas retué si l'autre meurt de nouveau. Installée avec la 0.8.3 ; pas encore lancée en jeu.
- **0.8.3** : l'apparition du Revenant dure 20 s par défaut (réglable jusqu'à 60 s) ; il retrouve ses apparitions à chaque mort, donc un Revenant réanimé qui meurt de nouveau peut se manifester encore. Installée avec la 0.8.3 ; pas encore lancée en jeu.
- **0.8.4** : son de l'envol de la Fée (le son fait par une amie de l'utilisateur), entendu par la Fée elle-même, coupé en fondu à la durée exacte de l'envol. Lancée seul par l'utilisateur le 7 octobre : la touche de pouvoir lance bien l'envol, et la copie du son à la durée de l'envol est écrite.
- **0.8.5** : les joueurs proches d'une Fée entendent aussi son envol, là où elle se trouve, de moins en moins fort avec la distance. Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.6** : Traqueur, Hypnotiseur, Métamorphe et Échangeur agissent dès l'appui sur la touche, sans cible à garder en vue ; seul l'Ange gardien garde sa confirmation. Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.7** : deux sons courts faits par un ami de l'utilisateur répondent à chaque tentative d'utiliser un pouvoir : un quand il démarre (deux variantes au choix), un quand il échoue. Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.8** : un seul son de démarrage (la variante longue), joué aussi au départ de la Fée ; le son de son envol arrive en fondu. Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.9** : l'Échangeur a son propre son, à la place du son de démarrage : entendu par lui, par le joueur échangé, et autour des deux par les joueurs proches. Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.10** : nouveau son de l'échange (une meilleure version, de la même autrice). Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.11** : les pouvoirs à cible atteignent enfin la portée réglée (ils étaient tous plafonnés à environ 6 m, quel que soit le réglage). Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.12** : son de l'échange remplacé une nouvelle fois (troisième version de la même autrice). Installée le 7 octobre ; pas encore lancée en jeu.
- **0.8.13** : les cinq sons du mod sont mis au même niveau d'écoute (ils différaient de 14 dB), et chaque joueur a un réglage « Volume des sons du mod ». Essayée par l'utilisateur : les sons suivent le curseur de volume du jeu, le réglage du mod fonctionne, les niveaux conviennent.
- **0.8.14** : son de l'envol de la Fée baissé de 3 dB, à la demande de l'utilisateur. Installée le 7 octobre.
- **0.8.15** : les deux boutons latéraux de la souris (SOURIS 4, SOURIS 5) s'ajoutent aux touches proposées pour « activer le pouvoir » et « consommer l'objet en main ». Essayée par l'utilisateur : les boutons fonctionnent.
- **0.9.0** : le projet devient un dépôt GitHub ; le mod se met à jour tout seul au lancement du jeu (et par `mettre-a-jour.bat`). Aucun changement de jeu. Publiée et installée le 8 octobre. Mise à jour vérifiée hors du jeu, contre la vraie page GitHub. Premier lancement en jeu par l'utilisateur le 8 octobre : la vérification passe, le mod se charge normalement. Une vraie mise à jour depuis le jeu reste à voir.
- **0.10.0** : six rôles de plus, Empoisonneur, Bâillonneur, Voleur, Écho, Amnésique et Bouffon (les deux derniers sont neutres). **Aucun n'a encore été lancé en jeu.** Installée le 8 octobre, pas publiée.
- **0.11.0** : deux rôles de plus, proposés par l'utilisateur, Vampire et Loup-garou. **Jamais lancés en jeu.** Installée le 8 octobre, pas publiée.
- **0.11.1** : l'onglet LPROLES de l'hôte n'affiche plus qu'un groupe de réglages à la fois, TEST en deuxième ; les groupes des huit nouveaux rôles, absents de l'onglet en 0.10.0 et 0.11.0, y sont. **Jamais lancée en jeu.** Installée le 8 octobre, pas publiée.
- **0.11.2** : Empoisonneur revu à la demande de l'utilisateur : 3 minutes, victime prévenue quand il en reste 2, antidote = l'échantillon raffiné d'une plante tirée au hasard. **Jamais lancée en jeu.** Installée le 8 octobre, pas publiée.
- **0.11.3** : ligne du poison raccourcie pour tenir sur une rangée du bandeau de la tablette. **Jamais lancée en jeu.** Installée le 8 octobre, pas publiée.
- **0.11.4** : la vie en plus du Vampire s'ajoute au nombre affiché sur la barre de vie du jeu. **Publiée le 8 octobre** à la demande de l'utilisateur, avec tout ce qui s'était accumulé depuis la 0.9.0 (huit rôles, nouvel onglet, antidote). Mise à jour vérifiée contre la vraie page depuis une copie exacte de la 0.11.3 et de la 0.9.0. **Rien de tout cela n'a encore tourné en jeu.**
- **Essai à deux du 8 octobre (0.11.3, d'après le journal de l'hôte)** : Écho, Amnésique (rôle d'un employé puis d'un dissident), Empoisonneur (antidote pris une fois, mort à 180 s l'autre fois), Bâillonneur, Voleur, Bouffon (victoire puis fin de partie 3 s après), Vampire et Loup-garou ont tous fait ce qu'ils devaient côté hôte, sans aucune erreur. Le nouvel onglet a servi tout du long. Le journal ne dit pas ce que les joueurs ont vu ou entendu (micro coupé, lignes de la tablette, vie du Vampire) : à confirmer par l'utilisateur.
- **Mise à jour automatique faite depuis le jeu** (8 octobre, 0.11.3 → 0.11.4) : téléchargée, installée et chargée dans le même lancement, fichiers identiques à la version publiée.
- **Retour de l'utilisateur après l'essai à deux (8 octobre)** : « J'ai pu un peu tout tester et tout a l'air de fonctionner ». Le Loup-garou qui dévore deux fois un joueur réanimé puis retué est voulu.
- **0.11.5** : bandeaux qui ne se coupent plus mal (un « % » seul sur le bandeau suivant), portée du Voleur à 6 m par défaut, groupe RÔLE FORCÉ dans l'onglet. **Jamais lancée en jeu.** Jamais installée seule : comprise dans la 0.12.0.
- **0.12.0** : un rôle de plus, proposé par l'utilisateur, le Médecin. **Jamais lancé en jeu.** Installée le 8 octobre, pas publiée.
- **0.13.0** : dix sons de plus et deux sons refaits, tous de la même amie (Clandestin, Métamorphe, hypnose, Nettoyeur, recrutement, Revenant, Ange gardien, Martyr ; envol et échange). **Jamais lancée en jeu.** Installée le 9 octobre, pas publiée.
- **0.13.1** : correction demandée par l'utilisateur : le son « Hypnose Proc » est pour l'hypnotisé, au moment où ses yeux se ferment, et le son de l'hypnose s'enchaîne. **Jamais lancée en jeu.** Installée le 9 octobre.
- **Publication de la 0.13.1** (10 octobre, à la demande de l'utilisateur), avec tout ce qui s'était accumulé depuis la 0.11.4 : bandeaux, portée du Voleur, groupe RÔLE FORCÉ, Médecin, sons des rôles. Mise à jour vérifiée contre la vraie page depuis une copie exacte de la 0.11.4. **Rien de tout cela n'a encore tourné en jeu.**
- **0.14.0** : le rôle sur l'écran de début de partie, l'écran de fin du Bouffon, le récapitulatif de la dernière partie dans l'onglet LPROLES ; le plus gros script découpé en plusieurs fichiers. **Jamais lancée en jeu.** Installée le 22 octobre, pas publiée.
- **0.14.1** : groupe TEST, « Simuler la victoire du Bouffon », pour voir sa fin de partie sans personne pour le tuer. Installée le 22 octobre.
- **Essai seul de l'utilisateur (22 octobre, 0.14.0 et 0.14.1)** : le rôle s'écrit sur l'écran de début (Rêveur, Bouffon, Amnésique), l'écran de fin affiche « LE BOUFFON GAGNE », le récapitulatif arrive à chaque fin de partie où son réglage est sur OUI. « Ça marche nickel. »
- **0.14.2** : plus de bandeaux avec les rôles à la fin de la partie (le retour au lobby les effaçait), le récapitulatif les remplace. **Jamais lancée en jeu.** Installée le 22 octobre, une fois le jeu fermé ; pas publiée.
- **0.15.0** : encyclopédie des rôles sur l'écran des tutoriels du lobby, évènements aléatoires (groupe ÉVÈNEMENTS), statistiques dans l'onglet LPROLES. Installée le 22 octobre, pas publiée.
- **Essai seul de l'utilisateur (0.15.0)** : l'encyclopédie s'affiche sur le grand écran, mais le texte est beaucoup trop grand (coupé à gauche, à droite et en haut). L'utilisateur la veut commune à tous, tournée avec les boutons de l'ordinateur et non avec des touches.
- **0.15.1** : encyclopédie commune à tous, tournée avec les flèches de l'ordinateur des tutoriels ; police adaptée à l'écran. **Jamais lancée en jeu.** Installée le 22 octobre (jeu fermé), pas publiée.
- **0.16.0** : douze nouveaux évènements aléatoires remplacent les cinq de la 0.15.0, sur un nouveau socle (groupe ÉVÈNEMENTS, plus un groupe ÉV. par évènement) ; réglage personnel « Sons des évènements ». **Jamais lancée en jeu.** Installée le 22 octobre (jeu fermé), pas publiée.
- **0.16.1** : corrections (aucun pouvoir pendant une mort déjà en route, second essai pour retuer un corps nettoyé relevé, recrutement pendant la protection de l'Ange gardien, plus aucun appel sur les objets d'une carte quittée, Aimantés plus léger, sons préparés plus vite), et tout ce qui s'est accumulé depuis la 0.13.1 (0.14.0 à 0.16.0). Préparée pour la publication, avec une section du journal des versions qui reprend le tout. **Jamais lancée en jeu.**
- **0.16.2** : le gel du jeu pendant le tirage des analyses de plantes (un défaut du jeu, avec ou sans le mod) est évité par le mod de l'hôte. **Jamais lancée en jeu.**

## Ce qui est installé

Dans le dossier du jeu, sous `LockdownProtocol\Binaries\Win64\` :

| Élément | Rôle |
|---|---|
| `dwmapi.dll` | Chargeur UE4SS (build officielle `experimental-latest`) |
| `ue4ss\` | UE4SS et ses mods |
| `ue4ss\Mods\LPRoles\` | Le mod |
| `ue4ss\Mods\LPRoles\config.txt` | Réglages (créé au premier lancement) |
| `ue4ss\Mods\LPRoles\statistiques.txt` | Statistiques des parties, sur la machine de l'hôte (créé à la première partie comptée) |
| `ue4ss\UE4SS_Signatures\GUObjectArray.lua` | Signature nécessaire à UE4SS pour ce jeu |
| `ue4ss\UE4SS.log` | Journal d'UE4SS, recommencé à chaque lancement du jeu |
| `ue4ss\Mods\LPRoles\journal.txt` | Journal du mod, conservé d'un lancement à l'autre : c'est là qu'il faut regarder en cas de souci (chaque joueur a le sien) |

Le jeu doit être **relancé** pour charger une nouvelle version du mod.

## Mise à jour automatique

- **À chaque lancement du jeu**, avant de charger ses scripts, le mod regarde sur sa page GitHub si une version plus récente est publiée. Si oui, il la télécharge, la vérifie et l'installe : elle sert dès ce lancement. Un bandeau « LPROLES MIS À JOUR : VERSION … » le signale.
- **Ce qui est gardé :** `config.txt` (vos réglages), les journaux, `statistiques.txt` (les statistiques de l'hôte), et tout son que vous avez remplacé par le vôtre.
- **Sans réseau**, ou si GitHub ne répond pas : le lancement attend quelques secondes au plus, puis continue avec la version en place.
- **À la main :** double-clic sur `mettre-a-jour.bat` dans `ue4ss\Mods\LPRoles\`, jeu fermé. Même mise à jour, avec un message qui dit ce qui a été fait. Il remet aussi en état une installation abîmée.
- **Pour la couper :** MES RÉGLAGES, « Mise à jour automatique au lancement » sur NON (ou `auto_update = false` dans `config.txt`).
- **Le journal** (`journal.txt`) note à chaque lancement ce que la mise à jour a fait et le temps qu'elle a pris.
- Le mod ne revient jamais à une version plus ancienne que celle installée.
- **Lancée depuis le jeu le 8 octobre** (0.9.0, rien de nouveau à installer) : la vérification a pris 4,8 s, pendant que le jeu chargeait ; le mod s'est mis en place au même moment qu'avant, sans erreur. **Pas encore vu :** une vraie mise à jour faite depuis le jeu (ce sera la prochaine version). L'utilisateur n'a vu aucune fenêtre noire au démarrage.

**Pour tout désactiver :** renommer `dwmapi.dll` en `dwmapi.dll.off`.
**Pour désactiver seulement LPRoles :** supprimer `ue4ss\Mods\LPRoles\enabled.txt`.

## Qui doit l'installer

**Tous les joueurs.** L'hôte attribue les rôles et applique les règles ; la machine de chaque joueur affiche son rôle et fait fonctionner ses pouvoirs. Ce document suppose que tout le monde a le mod.

Pour un joueur : ouvrir `LPRoles-pour-les-joueurs.zip` (UE4SS + le mod, 8,5 Mo) et coller son contenu (le dossier `LockdownProtocol`) dans le dossier racine du jeu, celui qui contient `LockdownProtocol.exe`. Accepter la fusion des dossiers : les fichiers arrivent dans `LockdownProtocol\Binaries\Win64\`. Tout le monde doit avoir la **même version** : renvoyez l'archive après chaque mise à jour.

## Les touches

Chaque joueur a au plus un rôle spécial, donc la même touche sert à tous les rôles. Les clins d'œil ne servent plus à rien dans le mod.

| Touche ou geste | Sert à |
|---|---|
| **Touche B** (réglable) : activer le pouvoir | Tous les pouvoirs, sauf celui du Rêveur (détail ci-dessous) |
| **Touche G** (réglable) : consommer l'objet en main | Récupérer une utilisation du pouvoir avec un bocal de plante ou un poisson |
| **Deux yeux fermés 3 s** | Rêveur seulement : rêver, puis se réveiller plus tôt. Les yeux se rouvrent tout seuls quand le rêve commence |

Ce que fait la touche de pouvoir selon le rôle :

| Rôle | Effet de la touche |
|---|---|
| **Fée**, **Médium** | Le pouvoir part aussitôt |
| **Clandestin** | Se cache, près d'une bouche d'aération ; un nouvel appui (après 1 s) le fait sortir |
| **Revenant** | Se manifeste, une fois mort |
| **Écho** | Le retour en arrière part aussitôt |
| **Empoisonneur, Bâillonneur, Voleur, Médecin** | Comme le Traqueur : appuyer en regardant un joueur, le pouvoir agit aussitôt (le Voleur doit être à 6 m au plus) |
| **Amnésique** | Appuyer en regardant un cadavre, ou à moins de 2,5 m de lui |
| **Bouffon** | Rien : il n'a pas de pouvoir à lancer |
| **Traqueur, Hypnotiseur, Métamorphe, Échangeur** | Appuyer en regardant un joueur : le pouvoir agit **aussitôt** sur lui. Sans personne en vue, rien ne se passe et rien n'est dépensé (« PERSONNE EN VUE ») |
| **Ange gardien** | Appuyer en regardant un joueur : son nom s'affiche (« CIBLE : … »), puis il faut le garder en vue 1,5 s (réglage « Protégé à garder en vue », groupe ANGE GARDIEN ; 0 = choix immédiat). Sans personne en vue, le mod cherche pendant 2,5 s |
| **Recruteur** | Appuyer près d'un employé, puis rester près de lui 4 s |
| **Vampire, Loup-garou** | Appuyer près d'un cadavre, puis rester près de lui 3 s |
| **Nettoyeur** | Appuyer près d'un cadavre, puis rester près de lui 3 s |
| **Rêveur** | Rien : le bandeau rappelle de fermer les deux yeux |

## Les rôles

| Rôle | Camp par défaut | Pouvoir |
|---|---|---|
| **Shérif** | Employé | Une carte d'accès posée dans le vaisseau lui est montrée en surbrillance (lui seul la voit ainsi) ; connaît une personne sûre, marquée 20 s d'une sphère verte |
| **Recruteur** | Dissident | Convertit un employé en dissident, 45 s après le geste. Une fois par partie, pas pendant la première minute |
| **Rêveur** | Les deux | Fantôme 18 s ; son corps reste assis, yeux fermés, vulnérable. Une charge |
| **Fée** | Les deux | Fantôme rapide et intouchable 5 s ; les autres voient une boule violette et une lumière à la place de son corps, qui réapparaît là où elle se pose. Une charge |
| **Médium** | Employé | Vision de 10 s : voit et entend les morts. 2 visions par partie |
| **Ange gardien** | Employé | Choisit un protégé une fois par partie ; à sa première mort, le protégé se relève aussitôt, même s'il était le dernier employé en vie |
| **Taupe** | Dissident | Invisible des autres dissidents (sphère et liste des joueurs), et ne les voit pas. Le jeu l'affiche comme employé. Seulement s'il y a au moins 2 dissidents |
| **Traqueur** | Dissident | Voit la silhouette de sa cible à travers les murs pendant 15 s. 2 traques par partie |
| **Hypnotiseur** | Dissident | Ferme de force les yeux d'un joueur proche pendant 3 s. 2 hypnoses par partie |
| **Métamorphe** | Dissident | Prend l'apparence exacte du joueur visé pendant 15 s (vue par tous). Marche aussi sur un cadavre, visé ou à moins de 2,5 m. 2 fois par partie |
| **Nettoyeur** | Dissident | Fait disparaître un cadavre, qui ne peut plus être réanimé. 2 fois par partie |
| **Clandestin** | Les deux | Se cache dans une bouche d'aération 20 s : invisible et intouchable pour tous, mais immobile. 2 fois par partie |
| **Échangeur** | Les deux | Échange sa place avec le joueur visé. 1 fois par partie |
| **Martyr** | Employé | S'il est tué par un joueur, tout le monde apprend le camp de son tueur (ou son nom, selon le réglage) |
| **Revenant** | Les deux | Une fois mort, son fantôme devient visible et audible de tous pendant 20 s. 1 fois à chaque mort : réanimé puis mort de nouveau, il peut recommencer |
| **Empoisonneur** | Dissident | Empoisonne le joueur visé : il meurt 3 minutes plus tard, sans coup de personne. Prévenu quand il lui reste 2 minutes, il peut se sauver en buvant l'échantillon raffiné d'une plante tirée au hasard. 1 fois par partie |
| **Bâillonneur** | Dissident | Coupe le micro du joueur visé pendant 20 s : plus personne ne l'entend. 2 fois par partie |
| **Voleur** | Les deux | À 6 m au plus, prend l'objet que tient le joueur visé. 2 fois par partie |
| **Écho** | Les deux | Revient aussitôt là où il était 5 s plus tôt. 2 fois par partie |
| **Amnésique** | Neutre | Sans pouvoir au départ. Prend, une fois pour toutes, le rôle et le camp d'un mort |
| **Bouffon** | Neutre | Gagne seul s'il est tué par un employé ; sa victoire termine la partie |
| **Vampire** | Dissident | Vampirise le cadavre d'un joueur qu'il a tué : +10 PV de vie maximale, une fois par cadavre |
| **Loup-garou** | Employé | Dévore un cadavre : sa vie et son endurance se régénèrent 10 % plus vite, une fois par cadavre |
| **Médecin** | Employé | Voit en permanence la vie de chaque joueur au-dessus de sa tête ; rend toute sa vie au joueur visé. 2 soins par partie |

**Liés** n'est pas un rôle mais un lien entre deux joueurs, qui s'ajoute à leurs rôles éventuels : au premier des deux qui meurt, l'autre meurt aussi. Le lien ne joue qu'une fois : ensuite il est rompu, même si l'un des deux revient (défibrillateur, Ange gardien). Un lié sauvé par un Ange gardien d'une mort ordinaire ne déclenche pas le lien. Chacun connaît le nom de l'autre. Le lien ne compte pas dans le nombre de rôles par partie. Réglages dans le groupe LIÉS (activé ou non, joueurs minimum, camps des deux liés).

- **Nombre de rôles par partie :** chaque partie tire au hasard, parmi les rôles actifs, au plus **4** rôles spéciaux (réglage « Rôles spéciaux par partie »). Mettre 16 pour avoir tous les rôles possibles à chaque partie.
- Les rôles sont annoncés 7 s après le début, par le seul nom du rôle. Le mode d'emploi est sur la page de la tablette et dans l'onglet LPROLES.
- Pendant qu'ils sont fantômes, le Rêveur et la Fée ne voient ni leurs mains ni l'objet tenu. Ils les retrouvent au retour dans leur corps.
- Le Rêveur rouvre les yeux tout seul au début et à la fin du rêve. Il n'entend que les vivants, ne voit pas les morts et ne peut rien toucher. S'il est attaqué, il se réveille aussitôt dans son corps.
- Le Shérif ne peut pas être recruté (réglable).

## Les six rôles de la 0.10.0

**Aucun n'a encore été lancé en jeu.** Tous se règlent dans l'onglet LPROLES, chacun dans son groupe.

### Empoisonneur (dissident)

- Il vise un joueur à 4 m au plus et appuie : la victime mourra **3 minutes** plus tard (« Mort après », 180 s). Rien ne se voit ni ne s'entend.
- **Quand il lui reste 2 minutes** (« Prévenu avant sa mort », 120 s ; 0 = jamais, une valeur au moins égale au délai = aussitôt), la victime lit « EMPOISONNÉ : MORT DANS 120 S », puis « ANTIDOTE : G3M RAFFINÉ À BOIRE » (ou une autre plante).
- **L'antidote** est l'**échantillon raffiné d'une seule plante**, celui que la centrifugeuse fait d'un bocal de cette plante. La plante est **tirée au hasard à chaque empoisonnement**, parmi les cinq (G3M, Y8Z, BO4, WX2, RU2). Un échantillon sorti du mélangeur (deux plantes) ne compte pas.
- **Pour se soigner :** boire l'échantillon comme n'importe quel échantillon du jeu (la victime en reçoit aussi l'effet habituel). La touche de consommation du mod marche aussi, l'échantillon en main : il est alors consommé sans son effet.
- Tant qu'elle est empoisonnée et prévenue, la victime lit « Poison : mort dans … s - antidote : G3M raffiné », avec le compte à rebours, **sur sa tablette et dans l'onglet LPROLES** :
  - avec un rôle, dans le **bandeau sombre** en haut de la page du rôle, à la place de la ligne d'état du rôle (utilisations restantes, etc.), qui revient une fois le poison terminé ;
  - sans rôle, en **première ligne** de la page (qui dit ensuite « Aucun rôle spécial pour cette partie »).
- Le bon échantillon soigne même s'il est bu avant l'avertissement.
- L'Empoisonneur ne connaît pas la plante. Il lit sur sa page « … est empoisonné : mort dans … s », et apprend si son poison a été soigné.
- Réglage « Antidote : un échantillon raffiné » sur NON : aucun antidote.
- La mort par poison n'a pas de tueur : le Martyr n'annonce rien, le Bouffon ne gagne pas, le Vampire n'en tire rien. Un protégé de l'Ange gardien se relève comme d'habitude ; un Lié entraîne l'autre.
- Le poison disparaît si la victime meurt autrement entre-temps. Il agit même si l'Empoisonneur est mort.

### Bâillonneur (dissident)

- Il vise un joueur à 10 m au plus et appuie : le **micro de la victime est coupé 20 s**. Personne ne l'entend, vivants ou morts.
- La victime lit « BÂILLONNÉ : MICRO COUPÉ 20 S » ; l'icône de micro du jeu passe à l'état coupé. À la fin : « TON MICRO REMARCHE ».
- C'est la machine de la victime qui coupe son propre micro, par le même réglage que le jeu utilise pour un Rêveur endormi.
- La mort de la victime met fin au bâillon.

### Voleur (les deux camps)

- Il vise un joueur à **6 m** au plus (« Portée », 600 cm depuis la 0.11.5, 250 avant) et appuie : l'objet que la victime **tient en main** passe dans la main du Voleur, dans le même état (munitions, plante du bocal…).
- Il faut que la main du Voleur soit vide (« TA MAIN DOIT ÊTRE VIDE ») et que la victime tienne quelque chose (« IL NE TIENT RIEN »). Dans ces deux cas rien n'est dépensé.
- La victime lit « ON T'A VOLÉ TON OBJET », sans le nom du Voleur.
- Le sac n'est pas touché. On ne vole pas un Rêveur endormi.

### Écho (les deux camps)

- Il appuie : il est renvoyé aussitôt là où il se tenait **5 s** plus tôt (« Retour en arrière de »), tourné comme il l'était.
- Le trajet repart de zéro après chaque retour, après un envol, un rêve ou une cachette : pendant la première seconde, « PAS ENCORE DE TRAJET À REJOUER ».

### Amnésique (neutre)

- Il n'a ni rôle ni pouvoir au départ. Il vise un **cadavre** à 10 m au plus (ou se tient à moins de 2,5 m de lui) et appuie : il prend **le rôle et le camp du mort**, avec toutes ses utilisations. Le choix est définitif.
- Si le mort était dissident, l'Amnésique devient dissident (« TU DEVIENS DISSIDENT ») ; le jeu le compte alors parmi les dissidents.
- Un mort sans rôle ne donne rien, et l'Amnésique peut essayer un autre corps. Le lien des Liés ne se transmet pas.
- **Tant qu'il n'a rien pris, il compte comme un employé** pour la fin de partie.

### Bouffon (neutre)

- Il n'a pas de pouvoir. Il **gagne seul si un employé le tue**. Tué par un dissident, par le poison, une explosion ou une chute, il a perdu.
- Sa victoire est annoncée à tous (« LE BOUFFON … GAGNE »), puis la partie s'arrête 3 s plus tard, comme quand l'hôte l'arrête lui-même : aucun camp n'est déclaré gagnant, et l'écran de fin affiche « LE BOUFFON GAGNE » (depuis la 0.14.0 ; « SESSION STOPPED » avant). L'annonce est répétée au retour dans le lobby.
- Réglage « Sa victoire termine la partie » sur NON : la victoire est seulement annoncée, la partie continue sans lui.
- Pour le reste du jeu, il compte comme un employé : les dissidents doivent aussi l'éliminer pour gagner.
- Le tueur est celui qui l'a frappé dans les 3 s avant sa mort, comme pour le Martyr.

### Vampire (dissident, depuis la 0.11.0)

- À 2,5 m au plus du **cadavre d'un joueur qu'il a tué**, il appuie et reste près de lui **3 s** : sa **vie maximale monte de 10 PV**, qu'il gagne aussitôt. Chaque cadavre ne sert qu'une fois ; le corps reste en place.
- « Qu'il a tué » : c'est lui qui a porté le dernier coup, dans les 3 s avant la mort (comme pour le Martyr). Une grenade ou un poison ne comptent pas. Réglage « Seulement ses propres victimes » sur NON : n'importe quel cadavre convient.
- **Le jeu plafonne la vie à 100.** La vie en plus est donc tenue par le mod, comme une **réserve au-dessus des 100** : après chaque coup reçu, la vie est remontée depuis la réserve. Depuis la 0.11.4, le **nombre écrit sur la barre de vie** du jeu compte la réserve : 115 pour une vie pleine et 15 en réserve. La barre elle-même reste celle du jeu (pleine à 100) ; le détail se lit aussi sur la page du rôle (« Vie en plus : 15 PV sur 20 »).
- La réserve **se régénère** au rythme de la vie du jeu, une fois la vie elle-même revenue à 100.
- **Limite :** un coup qui retire 100 PV d'un seul coup tue quand même, le jeu décidant de la mort avant que le mod puisse intervenir.
- À sa mort, la réserve est perdue ; s'il est réanimé, son maximum reste acquis et la réserve se refait peu à peu.
- Réglages (groupe VAMPIRE) : « PV max gagnés par cadavre » (10), « Seulement ses propres victimes » (OUI), « Portée » (250 cm), « Durée du geste » (3 s).

### Loup-garou (employé par défaut, depuis la 0.11.0)

- À 2,5 m au plus d'un **cadavre**, quel qu'il soit, il appuie et reste près de lui **3 s** : sa **vie et son endurance se régénèrent 10 % plus vite**, jusqu'à la fin de la partie. Chaque cadavre ne sert qu'une fois ; les effets s'additionnent (deux cadavres : 20 %).
- Le jeu a déjà une régénération : l'endurance revient quand on se repose, et la vie remonte d'un point à intervalles réguliers. Le mod accélère ces valeurs-là, sur la machine du Loup-garou seulement, et les remet comme elles étaient à la fin de la partie, s'il change de rôle ou s'il quitte la partie. Le journal note les valeurs du jeu la première fois.
- Pour la vie, le nouveau rythme prend effet au repos suivant.
- Le Vampire et le Loup-garou peuvent se servir du même cadavre, chacun une fois. Un corps que le Nettoyeur a fait disparaître ne sert plus à personne.
- Réglages (groupe LOUP-GAROU) : « Camp » (employé), « Régénération par cadavre » (10 %), « Portée » (250 cm), « Durée du geste » (3 s).

### Médecin (employé par défaut, depuis la 0.12.0)

- **En permanence :** il voit la **vie de chaque joueur**, un nombre au-dessus de sa tête, vert à partir de 70, orange à partir de 30, rouge en dessous. Lui seul le voit.
  - Le nombre est un texte posé dans le vaisseau, tourné vers le Médecin : **un mur le cache**, il ne sert pas à repérer quelqu'un à travers une cloison.
  - Il n'est pas affiché pour un mort. La réserve d'un Vampire est comptée (115 pour 100 + 15).
  - Réglage « Voit la vie au-dessus des têtes » sur NON : il ne garde que son soin.
- **Son pouvoir :** il vise un joueur à 6 m au plus et appuie : ce joueur **retrouve toute sa vie aussitôt** (« … EST SOIGNÉ » chez lui, « UN MÉDECIN T'A SOIGNÉ » chez le joueur). 2 soins par partie.
  - Viser un joueur dont la vie est déjà pleine ne dépense rien (« IL A DÉJÀ TOUTE SA VIE »).
  - Il ne peut pas se soigner lui-même.
- **Comment il connaît la vie des autres :** la vie d'un joueur n'est connue que de sa propre machine. Dès qu'un Médecin est dans la partie, la machine de chaque joueur dit sa vie à l'hôte chaque fois qu'elle change, et l'hôte la transmet au Médecin. Personne d'autre ne la reçoit.
- Réglages (groupe MÉDECIN) : « Camp » (employé), « Voit la vie au-dessus des têtes » (OUI), « Soins par partie » (2), « Portée de visée » (600 cm), « Objet de recharge » (aucun).

### Les rôles neutres et le jeu

Le jeu ne connaît que deux camps. L'Amnésique et le Bouffon sont donc tirés parmi les employés, et le jeu continue de les compter comme tels : la partie ne se termine par « tous les employés sont morts » qu'une fois eux aussi morts (ou l'Amnésique passé dissident).

## Recharger un pouvoir

Un rôle dont les utilisations sont comptées peut en récupérer une en consommant un objet : le bon objet en main, puis la touche de consommation (G par défaut).

| Rôle | Objet par défaut | Où le trouver |
|---|---|---|
| **Rêveur** | Bocal de plante G3M (verte) | Plante récoltée dans un bocal |
| **Fée** | Bocal de plante WX2 (blanche) | idem |
| **Médium** | Bocal de plante BO4 (bleue) | idem |
| **Clandestin** | Bocal de plante Y8Z (jaune) | idem |
| **Échangeur** | Bocal de plante RU2 (rouge) | idem |
| **Traqueur** | Poisson TUNA (thon) | Machine à poissons |
| **Hypnotiseur** | Poisson SALMON (saumon) | idem |
| **Métamorphe** | Poisson SHRIMP (crevette) | idem |
| **Nettoyeur** | Poisson COD (cabillaud) | idem |
| **Recruteur** | Aucun | |

- Les poissons portent le nom affiché sur l'écran de la machine à poissons (le jeu est en anglais). On choisit le poisson avec les boutons de la machine ; son nom s'affiche sur l'écran.
- Un objet rend **une** utilisation, sans dépasser le maximum du rôle. Le bandeau affiche « UTILISATION RÉCUPÉRÉE » (« CHARGE RÉCUPÉRÉE » pour le Rêveur et la Fée).
- L'utilisation n'est rendue qu'une fois l'objet réellement consommé. Lâcher le bocal au moment d'appuyer ne donne rien : on garde la plante, et le bandeau redemande l'objet 3 s plus tard.
- Le bocal devient **sale**, comme après la centrifugeuse : il faut le passer au nettoyeur de bocaux avant de récolter à nouveau. Le poisson disparaît de la main.
- Quand il ne reste plus d'utilisation, le bandeau nomme l'objet à trouver (« PAS DE CHARGE : POISSON TUNA »). La page de la tablette et l'onglet LPROLES le rappellent aussi.
- **Réglages de l'hôte :**
  - « Objet de recharge », dans le groupe de chaque rôle : aucun, une des cinq plantes ou un des quatre poissons. Deux rôles peuvent avoir le même objet.
  - « Recharges par partie (0 = illimité) », dans GÉNÉRAL : nombre de recharges permis à chaque joueur.
  - Rêveur et Fée sans objet (« AUCUN ») : ils commencent toujours avec leur charge, quel que soit « Charge au départ ».
  - Dans `config.txt`, chaque réglage à choix liste ses valeurs possibles ; le libellé du menu est accepté aussi.
- Pas de recharge pour le Shérif, l'Ange gardien, la Taupe et le Martyr (rien à récupérer), ni pour le Revenant (ses apparitions ne servent qu'une fois mort).

## Touche « activer le pouvoir »

- Par défaut **B**. Chaque joueur la choisit pour lui-même dans l'onglet LPROLES, groupe **MES RÉGLAGES**, parmi les touches que le jeu n'utilise pas : les lettres G, B, N, L, M, Y, I, P et les deux boutons latéraux de la souris, **SOURIS 4** (celui de l'arrière) et **SOURIS 5** (celui de l'avant).
- Elle ne peut pas être la même touche que celle de consommation : si on choisit celle de l'autre, les deux réglages échangent leurs touches.
- Boutons de souris (depuis la 0.8.15) : essayés en jeu par l'utilisateur, ils fonctionnent. Deux limites connues : si un joueur a lui-même mis une action du jeu sur l'un de ces boutons (réglages de touches du jeu), le bouton fera les deux à la fois ; et une souris dont le logiciel (Logitech, Razer...) a donné un autre rôle à ces boutons n'envoie plus « bouton 4 / 5 », le mod ne la verra donc pas.
- Elle ne fait rien quand le menu Échap est ouvert, pendant un envol ou un rêve, ni pour un joueur hypnotisé.
- Pendant certains évènements aléatoires, elle sert à l'évènement : voter (réunion d'urgence), monter dans la navette ou en descendre (sur une place seulement), biper pour un mort (les morts savent). Pendant le débat d'une réunion, elle ne fait rien. Voir « Évènements aléatoires ».
- La page du rôle sur la tablette et l'onglet LPROLES écrivent la touche choisie.
- Le Rêveur garde son geste (les deux yeux fermés) : pour lui, la touche affiche seulement « RÊVEUR : FERME LES DEUX YEUX ».

## Carte d'accès du Shérif

- Le Shérif ne reçoit plus de carte. Sept secondes après le début (à l'annonce des rôles), l'hôte pose **une carte d'accès de plus** à l'un des emplacements d'objets du jeu, au hasard, comme le jeu pose les siennes.
- Sur l'écran du Shérif seulement, cette carte est entourée d'une **boule jaune** surmontée d'une **colonne jaune** de 3 m. Par défaut, elles se voient **à travers les murs**.
- Les autres joueurs voient une carte ordinaire et peuvent la ramasser. Dès que quelqu'un la prend, la surbrillance disparaît et le Shérif lit « LA CARTE A ÉTÉ RAMASSÉE ».
- **Réglages de l'hôte**, groupe SHÉRIF :
  - « Une carte d'accès en surbrillance » : NON = ni carte ni surbrillance.
  - « Carte posée en plus de celles du jeu » : NON = le mod ne pose rien et met en surbrillance une des cartes que le jeu a posées (s'il n'y en a aucune, le Shérif lit « PAS DE CARTE D'ACCÈS À MONTRER »).
  - « Surbrillance vue à travers les murs » : NON = une boule lumineuse visible seulement en vue directe.

## Touche « consommer l'objet en main »

- Par défaut **G**. Chaque joueur la choisit pour lui-même dans l'onglet LPROLES, groupe **MES RÉGLAGES**, parmi les touches que le jeu n'utilise pas : les lettres G, B, N, L, M, Y, I, P et les deux boutons latéraux de la souris, **SOURIS 4** (celui de l'arrière) et **SOURIS 5** (celui de l'avant).
- Elle consomme l'objet tenu en main pour rendre une utilisation du pouvoir (voir « Recharger un pouvoir »).
- Pendant certains évènements aléatoires, elle sert aussi : diffuser la cassette du corbeau, cassette en main près d'une radio ; biper pour un Revenant mort qui a encore des apparitions (les morts savent). Pendant le débat et le vote d'une réunion, et pour le consigné, elle ne fait rien, sauf qu'un présent empoisonné qui le sait peut boire son antidote pendant le débat ou le vote.
- Elle ne fait rien quand le menu Échap ou la tablette est ouvert, quand les mains sont occupées (échange entre la main et le sac, objet tout juste pris ou posé), pour un Clandestin caché, ni pour un rôle qui n'a pas d'objet de recharge.
- L'ancienne recharge en fermant les yeux est désactivée par défaut. L'hôte peut la remettre pour le Rêveur (groupe RÊVEUR, « Recharger aussi en fermant les yeux »).
- Elle n'apparaît pas dans le menu des touches du jeu (voir `decisions-mod.md`, D38).

## Volume des sons du mod

- Les quinze sons du mod sont réglés au **même niveau d'écoute**, -23 LUFS, mesuré comme le fait la radiodiffusion (ITU-R BS.1770) sur les 0,4 s les plus fortes de chaque son. C'est le niveau qu'avaient déjà le son de l'envol et le son de consommation, ceux que l'utilisateur avait entendus en jeu sans les trouver déplacés.
- Exception : le son de l'envol de la Fée est 3 dB plus bas (-26 LUFS), l'utilisateur le trouvant un peu fort à l'écoute en jeu.
- Deux sons restent un peu en dessous, `shapeshift` (-25,6) et `clean` (-24,1) : les monter davantage les ferait saturer.
- Les seize sons des évènements aléatoires (0.16.0, `ev_….wav`) suivent la même règle : -23 LUFS pour les sons brefs, -26 pour ceux qui durent ou se répètent (souffle de la cassette, sifflement et toux du gaz, grésillement des aimantés). Le réglage ci-dessous s'applique aussi à eux (pas encore entendu en jeu).
- Chaque joueur règle le tout dans MES RÉGLAGES, « Volume des sons du mod (%) », de 10 à 200 % (100 par défaut). Essayé en jeu : il fonctionne.
- Les sons du mod suivent le curseur de volume du jeu (vérifié en jeu par l'utilisateur le 7 octobre) : le réglage ci-dessus s'y ajoute.
- Les sons du jeu lui-même n'ont pas pu être mesurés (ils sont dans un format que rien ici ne sait lire) : le niveau par rapport au jeu se juge à l'oreille, avec ce réglage.
- Pour mesurer ou remettre à niveau un son : `python tools\lp\loudness.py fichier.wav`, ou `python tools\lp\loudness.py --set -23 fichier.wav`.

## Sons des pouvoirs

- **Quand un pouvoir démarre**, celui qui l'a lancé entend `sounds\success.wav` (1 s ; c'est la variante longue, que l'utilisateur a retenue). Il se coupe dans MES RÉGLAGES, « Son d'un pouvoir qui démarre ».
- **Quand il ne démarre pas**, quelle que soit la raison (personne en vue, plus d'utilisation, pas de bouche d'aération, joueur hypnotisé ou mort, pouvoir déjà en cours…), il entend `sounds\fail.wav` (0,2 s). Réglage « Son d'un pouvoir qui échoue ».
- Les autres joueurs n'entendent ni l'un ni l'autre.
- La Fée l'entend aussi à son départ, en même temps que le son de son envol qui monte en fondu. Le Rêveur, qui s'endort en fermant les yeux, a les deux sons comme les autres.
- La touche de consommation garde son propre son et n'a pas de son d'échec.
- Les trois fichiers viennent des OGG fournis, convertis en WAV 16 bits stéréo et mis au même niveau d'écoute que les autres (voir « Volume des sons du mod »). Pour en changer un, remplacer le fichier du même nom.

## Son de l'échange (Échangeur)

- Quand un Échangeur échange sa place, `sounds\swap.wav` (0,5 s) est joué à la place du son de démarrage habituel.
- L'Échangeur et le joueur échangé l'entendent tel quel. Les autres l'entendent **autour de chacun des deux**, de moins en moins fort avec la distance (même portée que l'envol de la Fée : plein volume à moins de 3 m, plus rien au-delà de 21 m).
- Il se coupe dans MES RÉGLAGES, « Son des échanges de place », pour ses propres échanges comme pour ceux des autres.
- Un échange raté garde le son d'échec ordinaire.
- Chez les autres joueurs, le son placé dans l'espace repose sur le même mécanisme que l'envol de la Fée, **jamais essayé en jeu**.

## Sons des rôles

Dix sons composés par la même amie (9 octobre 2026). Un joueur les coupe tous d'un coup dans MES RÉGLAGES, « Sons des autres rôles » : il n'entend alors plus ni les siens ni ceux des autres, et retrouve le son de démarrage ordinaire pour ses propres pouvoirs.

| Rôle | Fichier (`sounds\`) | Quand | Qui l'entend |
|---|---|---|---|
| Clandestin | `vent_in.wav`, `vent_out.wav` | il entre dans la bouche, il en sort | lui, et **les joueurs proches de la bouche** |
| Métamorphe | `shapeshift.wav` | il prend une apparence, puis quand il reprend la sienne | lui, et **les joueurs proches de lui** |
| Nettoyeur | `clean.wav` | le corps disparaît | lui, et **les joueurs proches de lui** |
| Revenant | `revenant.wav` | il se manifeste | lui, et **les joueurs proches de son fantôme** |
| Ange gardien | `angel.wav` | son protégé se relève | l'Ange et le protégé, et **les joueurs proches du protégé** |
| Hypnotiseur | `hypnosis.wav`, puis `hypnotized.wav` | les yeux de sa cible se ferment, puis tant qu'ils restent fermés | la cible seule |
| Recruteur | `recruit.wav` | le recruté devient dissident | le recruté seul |
| Martyr | `martyr.wav` | l'annonce de son tueur | tous les joueurs, où qu'ils soient |

- **« Les joueurs proches » :** même portée que l'envol de la Fée, plein volume à moins de 3 m, plus rien au-delà de 21 m, à travers les murs. Les pages du Clandestin, du Métamorphe et du Nettoyeur le disent : leur pouvoir s'entend.
- Pour celui qui lance le pouvoir, le son du rôle **remplace** le son de démarrage ordinaire.
- **Clandestin :** le son est posé à l'endroit de la bouche, pas sur son personnage (envoyé 40 m plus bas pendant la cachette). Pas de son autour quand la cachette finit avec la partie.
- **Métamorphe :** pas de son autour de lui quand il reprend sa peau en mourant, ni à la fin de la partie.
- **Nettoyeur :** le son est autour de lui, qui se tient à 2,5 m au plus du corps.
- **Hypnose :** les deux sons sont pour la cible. Le premier (3 s : un coup, puis une résonance) part quand ses yeux se ferment ; le second (18 s) monte en fondu par-dessous, en 0,8 s, et dure autant que l'hypnose réglée par l'hôte, avec un fondu de sortie de 0,4 s. L'Hypnotiseur, lui, garde le son de démarrage ordinaire.
- **Martyr :** rien n'est joué quand rien n'est annoncé (explosion, poison, chute).
- **Recruteur :** lui-même garde le son de démarrage ordinaire quand son geste réussit ; le son est pour le recruté, avec le bandeau « RECRUTÉ : TU ES DISSIDENT ».
- Les sons qui viennent du geste de quelqu'un d'autre (Martyr, recrutement, sauvetage par l'Ange, hypnose) ne sont pas coupés par le son d'un pouvoir lancé pendant ce temps.
- **Jamais lancés en jeu.** Deux nouveautés à surveiller : quatre des sons placés autour d'un joueur sont maintenant en stéréo (échange, envol, Revenant, Ange gardien), ce qui n'avait pas encore été essayé ; et le son posé à un endroit fixe (Clandestin) est une première.
- Pour en changer un : remplacer le fichier du même nom dans `sounds` (WAV 16 bits, ou un MP3 du même nom, prioritaire).

## Son de l'envol de la Fée

- Quand une Fée s'envole, le fichier `ue4ss\Mods\LPRoles\sounds\fairy.wav` est joué sur sa machine, et sur celle de chaque autre joueur **à l'endroit où elle se trouve** : on l'entend à plein volume à moins de 3 m d'elle, de moins en moins fort ensuite, plus du tout au-delà de 21 m. Le son la suit pendant son vol et traverse les murs.
- Chaque machine joue son propre exemplaire du fichier : un joueur qui a remplacé `fairy.wav` entend le sien.
- **Le son suit la durée de l'envol** réglée par l'hôte : le mod en joue une copie coupée à cette durée, qui arrive en fondu (1 s) et se termine en fondu (0,4 s). Pour un envol très court, le fondu d'entrée ne prend pas plus de la moitié de la durée. Si le son est plus court que l'envol, il est répété. Une copie est écrite par durée utilisée (`LPRoles-son-…-50b.wav` pour 5 s) ; elles se refont toutes seules.
- Le son fourni dure 12,2 s : c'est la seconde version composée par une amie (9 octobre), convertie de l'OGG au WAV (le lecteur du jeu ne lit pas l'OGG), en stéréo comme l'original, et mise au niveau des autres. Rien d'autre n'a été changé.
- Pour le remplacer : un autre `fairy.wav` en **WAV 16 bits**, ou convertir un fichier avec `python tools\lp\sound.py entrée.ogg fairy.wav`. Un `fairy.mp3` est prioritaire mais n'est pas coupé en fondu : il est simplement arrêté à la fin de l'envol.
- Si l'envol s'arrête plus tôt que prévu (fin de partie), le son est coupé net.
- Il se coupe dans MES RÉGLAGES (« Son de l'envol des Fées ») : pour soi-même et pour les envols des autres.
- **Chez les autres joueurs :** le 7 octobre, la machine de l'utilisateur a placé le son autour d'une Fée et le moteur a accepté les réglages de distance (son journal le dit) ; ce qu'on entend vraiment n'a pas été rapporté. Si le moteur refuse les réglages de distance, le mod ne joue pas le son chez eux plutôt que de le faire entendre partout ; le journal de chaque joueur dit ce qui a été fait (ligne « Son fairy autour de … »).

## Son de consommation

- Quand une plante ou un poisson est consommé, le fichier `ue4ss\Mods\LPRoles\sounds\consume.wav` est joué, sur la machine de celui qui consomme seulement.
- Pour mettre votre propre son, remplacez ce fichier par un autre `consume.wav`, ou ajoutez un `consume.mp3` (prioritaire).
- Le son fourni est provisoire (deux « glouglous » et un carillon), généré pour l'occasion.
- Le lecteur du jeu coupait la fin des sons. Le mod joue donc une copie du fichier suivie d'une seconde de silence, écrite dans le dossier du mod (`LPRoles-son-….wav`). Elle est refaite toute seule si vous changez le fichier ; vous pouvez la supprimer sans risque.
- Une mise à jour ne remplace un son que s'il est encore celui du mod : un son que vous avez remplacé par le vôtre reste.
- Il se coupe dans MES RÉGLAGES (« Son à la consommation »).

## Page du rôle sur la tablette

- Pendant la partie, deux flèches **<** et **>** apparaissent dans le bandeau du haut de la tablette.
- **>** affiche la page du rôle à la place de la liste des tâches et de la carte ; **<** revient aux tâches.
- La page (comme l'onglet LPROLES) donne le nom du rôle, où il en est (utilisations restantes, effet en cours et temps restant, protégé, cible, personne sûre…) et comment l'utiliser, avec les durées, portées et gestes réglés par l'hôte et votre propre touche de consommation. Elle se met à jour chaque seconde.
- Juste après l'annonce du rôle, elle affiche « En attente des informations de l'hôte » le temps de recevoir ses réglages (moins d'une seconde).
- Pour relire toutes les pages sans lancer le jeu : `python tools\lp\pages.py` (ou `python tools\lp\pages.py chemin\vers\config.txt` pour vos réglages).
- Mise en forme : le nom du rôle en grand et en gras ; la ligne d'état en texte clair dans un bandeau sombre ; les explications en lignes à puces, avec les valeurs et les mots-clés en gras.
- Le nom de la plante qui recharge le pouvoir est écrit dans la couleur de la plante : G3M vert, Y8Z jaune, BO4 cyan, RU2 rouge, WX2 blanc lumineux. Le nom d'un poisson est en gras, sans couleur.
- L'écran de la tablette ne montre pas les couleurs telles quelles. Il n'a que trois « encres » : une encre sombre (le texte du jeu), un blanc lumineux, et une encre qui prend la couleur de la pièce de la carte située à cet endroit de l'écran (gris hors des pièces). D'où les couleurs qui changeaient d'un endroit à l'autre dans la version 0.4.3.
- Pour les plantes, le mod change les couleurs des pièces de la carte pendant que la page du rôle est affichée (la carte est alors cachée) et les remet dès qu'on revient aux tâches. Cela ne touche que votre tablette.
- La page revient aux tâches dès que la tablette quitte l'écran de partie (lobby, vidéo, tutoriel).
- Elle se désactive dans MES RÉGLAGES (« Page du rôle sur la tablette »).
- Si le jeu s'arrête pendant sa construction, elle est mise en pause au lancement suivant seulement ; après deux arrêts de suite, jusqu'à ce qu'on appuie sur **F10**. Même règle pour l'onglet LPROLES.

## Bandeaux

- Le bandeau du jeu affiche une trentaine de caractères. Un message plus long est coupé en plusieurs bandeaux, montrés l'un après l'autre.
- Depuis la 0.11.5 : la longueur est comptée en caractères (les lettres accentuées comptaient pour deux, ce qui coupait trop tôt) ; un signe ou une unité reste avec le mot qui précède (« 10 % », « 120 S », « SOURIS 5 ») ; et quand il faut deux bandeaux, ils sont de longueurs voisines.
- Tous les bandeaux sans nom de joueur tiennent en un seul. Avec un nom très long, un bandeau peut encore passer sur deux.
- `python tools/lp/banners.py` le vérifie pour chaque bandeau, avec des valeurs types ; la publication le lance aussi.

## Menu Échap, onglet LPROLES

Un onglet **LPROLES** s'ajoute au menu Échap du jeu, juste après l'onglet « Règles ».

- **Pour tous :** le rôle du joueur et le rappel de son fonctionnement (les mêmes lignes que sur la tablette ; une ligne longue continue sur la rangée suivante).
- **Pour tous :** le groupe MES RÉGLAGES (touche de pouvoir, touche de consommation, page de la tablette, sons), enregistré sur sa propre machine.
- **Pour l'hôte :** tous les réglages de la partie, **un groupe à la fois** (depuis la 0.11.1). La première rangée de réglages, « Réglages affichés », choisit le groupe avec ses flèches ; seul ce groupe occupe la page.
  - Ordre des groupes : **MES RÉGLAGES**, **TEST**, **RÔLE FORCÉ**, **GÉNÉRAL**, **ÉVÈNEMENTS**, les douze groupes des évènements (**ÉV. RÉUNION**, **ÉV. CASSETTE**, **ÉV. ARMES**, **ÉV. PANNE**, **ÉV. MICRO**, **ÉV. COLIS**, **ÉV. MORTS**, **ÉV. PATATE**, **ÉV. SOLEIL**, **ÉV. GAZ**, **ÉV. NAVETTE**, **ÉV. AIMANTÉS**, depuis la 0.16.0), **RÔLES ACTIFS**, puis les rôles par ordre alphabétique. La flèche gauche depuis MES RÉGLAGES mène aux derniers rôles de l'alphabet.
  - **TEST** est à un clic de MES RÉGLAGES.
  - **RÔLE FORCÉ** (depuis la 0.11.5) liste tous les rôles, un par rangée, par ordre alphabétique : un clic sur un rôle le force pour l'hôte (OUI), un clic de plus l'enlève. Une seule rangée est sur OUI à la fois. C'est le même réglage que « Rôle forcé pour l'hôte » du groupe TEST, qui reste là. Quand un rôle est forcé, l'onglet s'ouvre directement sur ce groupe.
  - **RÔLES ACTIFS** réunit l'interrupteur OUI/NON de chaque rôle (et des Liés), par ordre alphabétique. Chaque rôle garde aussi le sien dans son propre groupe : les deux rangées restent identiques.
  - Le groupe affiché est retenu jusqu'à la fermeture du jeu.
  - « Rôle forcé pour l'hôte » propose désormais les rôles par ordre alphabétique.
- Les flèches changent les choix (oui/non, camp) et bouclent du dernier au premier ; les champs numériques se saisissent ou se font glisser. Chaque changement est enregistré aussitôt dans `config.txt`.

Tout est réglable : rôles actifs, nombre de rôles par partie, nombre minimum de joueurs, camps, durées, portées, nombre d'utilisations, durée des gestes.

**Attention au premier clic :** à chaque ouverture du menu Échap, le jeu replace le curseur au centre de l'écran. Si l'onglet LPROLES est resté affiché, le curseur se trouve sur une ligne de réglage, et un clic la change. Le journal du mod (`journal.txt`) note chaque changement de réglage et par où il est passé.

Si le jeu s'arrête pendant la construction de l'onglet, l'onglet est mis en pause au lancement suivant seulement ; après deux arrêts de suite, jusqu'à ce qu'on appuie sur **F10**. Un bandeau le signale. Pour le couper à la main : `menu_tab = false` dans `ue4ss\Mods\LPRoles\config.txt` (F10 le remet). Le reste du mod fonctionne sans lui.

### Touches de secours

Si l'onglet n'apparaît pas (le journal contient alors « Onglet LPROLES incomplet »), les réglages restent accessibles à l'hôte :

| Touche | Action |
|---|---|
| F5 / F6 | Réglage précédent / suivant |
| F7 / F8 | Diminuer / augmenter (ou oui/non) |
| F9 | Nombre de joueurs dont le mod a répondu à l'hôte (pour repérer une installation qui ne marche pas) |
| F10 | Diagnostic (tout joueur), détail dans le journal. Remet aussi en route l'onglet LPROLES et la page de la tablette s'ils étaient coupés |

## Début et fin de partie

**Écran de début.** Quand la partie commence, le jeu affiche le camp (« EMPLOYEE » ou « DISSIDENT ») et une phrase d'explication. Depuis la 0.14.0, cette phrase est remplacée par le rôle du mod : « TU ES MÉDECIN », ou deux lignes pour la Taupe, l'Amnésique et le Bouffon (les mêmes que leurs bandeaux). Un joueur sans rôle garde le texte du jeu.

- L'hôte tire les rôles une seconde environ après l'apparition de l'écran et les dit aussitôt à chacun ; les bandeaux, eux, attendent toujours « Annonce des rôles après » (7 s par défaut).
- La Taupe garde le titre « EMPLOYEE » : le jeu l'affiche comme employé, c'est voulu. La ligne du dessous dit qu'elle est la Taupe.

**Écran de fin du Bouffon.** Quand la victoire du Bouffon termine la partie, le jeu affiche son écran d'arrêt de partie ; le mod remplace son titre « SESSION STOPPED » par « LE BOUFFON GAGNE ». Un vrai arrêt de la partie par l'hôte garde « SESSION STOPPED ». Le logo reste celui du jeu.

**Récapitulatif.** À la fin de chaque partie, l'onglet LPROLES (menu Échap) affiche pour tous, sous « TON RÔLE », un groupe « DERNIÈRE PARTIE » :

- comment la partie s'est terminée, et sa durée ;
- pour chaque joueur : son rôle (« AMNÉSIQUE puis MÉDECIN » s'il en a hérité), son camp à la fin (« neutre » pour le Bouffon et l'Amnésique sans héritage) et son sort : « survit », « meurt (son tueur) », « meurt (poison) », « meurt (lié à …) » ;
- puis, minute par minute : morts et tueurs, recrutements (au moment où le recruté devient dissident), sauvetages de l'Ange gardien, corps nettoyés, échanges, empoisonnements et antidotes, bâillons, vols, héritages de l'Amnésique, victoire du Bouffon, Vampire et Loup-garou, soins, métamorphoses, hypnoses, traques, apparitions du Revenant.

Les pouvoirs qui ne touchent que celui qui les lance (Fée, Médium, Rêveur, Écho, Clandestin) n'y figurent pas, pour que la liste reste lisible. Le récapitulatif reste affiché dans le lobby et disparaît quand la partie suivante commence. Il dit le rôle de chacun : il n'est envoyé que si le réglage « Récapitulatif de fin de partie » (groupe GÉNÉRAL, « Révéler les rôles à la fin » avant la 0.14.2) est sur OUI. Les rôles ne sont plus annoncés en bandeaux à la fin de la partie : le retour au lobby les effaçait avant qu'on puisse les lire.

**Jamais essayé en jeu.** À vérifier : que l'écran de début est encore là quand le rôle arrive, que la phrase tient sur deux lignes, que les noms sont bien lus à la fin de la partie.

**Essayer seul (depuis la 0.14.1).**

1. Onglet LPROLES, groupe RÔLE FORCÉ : choisir Bouffon. Lancer une partie : l'écran de début doit dire « TU ES LE BOUFFON / FAIS-TOI TUER PAR UN EMPLOYÉ ».
2. En partie, onglet LPROLES, groupe TEST : mettre « Simuler la victoire du Bouffon » sur OUI, puis **fermer le menu aussitôt**. Le bandeau « LE BOUFFON … GAGNE » s'affiche, et 3 s plus tard l'écran de fin, qui doit dire « LE BOUFFON GAGNE ».
3. De retour dans le lobby, onglet LPROLES : le groupe « DERNIÈRE PARTIE » doit dire « Victoire du Bouffon … », votre ligne de joueur, et l'évènement de la victoire.

La rangée revient seule sur NON : elle agit une fois par clic. Hors d'une partie, ou sans être le Bouffon, elle ne fait rien d'autre qu'afficher « TEST : IL FAUT ÊTRE LE BOUFFON ». Le réglage « Sa victoire termine la partie » (groupe BOUFFON) doit être sur OUI, comme par défaut.

## Encyclopédie des rôles (lobby)

Dans le lobby, sur l'**ordinateur des tutoriels**, les **flèches gauche et droite** (les boutons de l'ordinateur, qu'on presse comme les autres) changent de rôle sur le **grand écran**. **Tout le monde voit la même page** : on peut présenter les rôles à tout le monde.

- le grand écran affiche le nom du rôle, son camp, s'il est activé par l'hôte (et à partir de combien de joueurs), puis son fonctionnement avec **les réglages de l'hôte** ; l'ordinateur affiche « RÔLES 3/25 » ;
- 24 rôles plus les Liés, par ordre alphabétique ; la première pression montre le premier rôle (flèche droite) ou le dernier (flèche gauche), puis la page montrée en dernier quand on y revient ;
- une vidéo en cours s'arrête pour tout le monde (dans le jeu, ces flèches avançaient ou reculaient la vidéo de 10 secondes) ; les autres boutons de l'ordinateur relancent les vidéos comme avant, et l'écran redevient celui du jeu ;
- la taille du texte s'adapte à chaque page pour tenir sur l'écran.

C'est l'hôte qui tient la page et l'envoie aux machines qui ont le mod (messages `BOOK` pour le contenu des pages, `BOOKPAGE` pour la page montrée) ; un joueur qui arrive reçoit la page en cours. **Il faut que l'hôte ait le mod** ; un joueur sans le mod voit l'écran du jeu. Le mod remet les textes du jeu en place quand une vidéo commence ou quand une partie commence.

- **Jamais essayé en jeu** : la nouvelle taille du texte (le journal note « Encyclopédie ouverte… » avec la taille d'une lettre et la place disponible, puis la police choisie), les flèches de l'ordinateur captées par l'hôte, l'arrêt de la vidéo chez tout le monde.

## Évènements aléatoires

**Depuis la 0.16.0**, douze évènements remplacent les cinq de la 0.15.0 (panne de radio, grand échange, soins pour tous, les morts se montrent, fuite d'informations). Ceux-là ont été retirés à la demande de l'utilisateur : ils ne faisaient que copier des pouvoirs de rôles. **Aucun des douze n'a encore été lancé en jeu.**

### Règles communes

- **Quand.** Pendant une partie, une fois les rôles annoncés. Le premier vient 2 min après le début. Les suivants viennent après une pause de 2 min 30 en moyenne (plus ou moins un quart, au hasard), **comptée depuis la fin de l'évènement précédent**.
- **Un seul à la fois**, tiré au hasard parmi ceux qui sont activés et possibles à ce moment. Chacun a ses conditions (nombre de vivants, temps au chrono, un mort, un dissident en vie…), données avec chaque évènement. Jamais deux fois de suite le même, sauf s'il est le seul possible. Si aucun ne l'est, l'hôte réessaie 10 s plus tard.
- **Jamais dans la dernière minute du chrono**, sauf la navette si son attente est réglée sous 40 s : elle peut partir tant qu'il reste l'attente + 20 s.
- **Interrupteurs, groupe ÉVÈNEMENTS.** « Évènements aléatoires » (OUI) les coupe tous. Puis un interrupteur par évènement, tous sur OUI **sauf « Dernière navette (peut finir la partie) », sur NON** : elle peut décider de la partie. Couper un interrupteur arrête aussitôt l'évènement en cours, sauf un évènement lancé par le groupe TEST, qui ignore les interrupteurs : seuls « Mod actif » sur NON, la fin de la partie ou la rangée TEST l'arrêtent avant sa fin.
- **Réglages du groupe ÉVÈNEMENTS :** « Premier évènement après (s) » (120), « Pause moyenne entre deux (s) » (150). Chaque évènement a en plus son propre groupe (ÉV. RÉUNION, ÉV. CASSETTE…), décrit plus bas.
- **Ce qu'on voit.** Des bandeaux annoncent l'évènement. Ce qui presse (un compte à rebours, un vote, « SOLEIL ! ») s'écrit sur la ligne du haut de l'écran, tout de suite, à la place du message d'avant. La page du rôle sur la tablette (flèche **>**) met l'évènement dans son bandeau sombre, avec le temps qui reste, quel que soit le rôle. Des colonnes lumineuses, des lumières et des sons montrent les lieux. Colonnes et lumières ne sont jamais rouges : c'est la couleur des dissidents.
- **Quel nom est dit.** Ce qui se voit nomme le visage porté : un Métamorphe déguisé est annoncé sous le nom de celui qu'il copie (un vote, le porteur de la bombe, le joueur au micro…). Ce que le vaisseau enregistre nomme le vrai joueur (l'appel de la réunion, le scan des armes, la relance de la panne, la cassette). L'écart entre les deux est un indice, voulu.
- **À la fin d'un évènement,** tout ce qu'il a posé est retiré : colonnes, lumières, sons, sirènes, chrono figé, machines bloquées, trêves, touches, voiles, et la cassette, le colis ou la capsule où qu'ils soient. Les dégâts, la fatigue, les objets tombés, les armes confisquées et le temps gagné ou perdu au chrono restent.
- **Le chrono.** À zéro, les dissidents gagnent (règle du jeu). Du temps gagné aide donc les employés, du temps perdu les dissidents.
- **Morts d'un évènement** (fuite de gaz ; bombe de la patate chaude, si elle peut tuer ; départ en navette) : la mort n'a pas de tueur. Le Martyr ne révèle rien, le Bouffon ne gagne pas, le Vampire ne peut pas boire le corps (avec « Seulement ses propres victimes », sur OUI par défaut), personne ne compte d'élimination. Le récapitulatif dit « meurt (fuite de gaz) », « meurt (bombe) » ou « part en navette ». Un coup porté par un joueur **après** l'explosion garde son tueur (un survivant achevé). Un Lié suit son partenaire comme d'habitude ; l'Ange gardien relève son protégé, sauf un passager de la navette.
- **Épuisé** (soleil, patate chaude, gaz, aimantés) : l'objet en main tombe et le joueur titube un moment. Courir épuisé fait perdre de la vie : c'est la règle du jeu. Un joueur sans le mod n'est épuisé que par une surcharge des aimantés : son objet tombe et il s'arrête net.
- **Un joueur hypnotisé** ne peut pas se servir des touches d'un évènement (voter, monter dans la navette, biper) : il entend le son d'échec.
- **Pas d'évènement** quand le mod est désactivé, ni pendant une fin de partie (les 3 s de la victoire du Bouffon, les 3 s avant la fin par la navette).
- **Récapitulatif.** Chaque évènement y a ses lignes : « Évènement : … », puis ce qui s'est passé (votes, lecteurs de la cassette, porteurs d'armes, livreur, bips, joueurs pris…). Le journal du mod note le début et la fin de chacun (« Évènement … commencé », « … terminé »).

**Tous les joueurs doivent avoir la 0.16.0.** Une machine plus ancienne ignore les messages des évènements : ni bandeau, ni colonne, ni touche, et un passager de la navette pourrait marcher. Ce que fait le jeu lui-même (chrono, machines bloquées, explosions, poussées) touche tout le monde.

**Sons.** Les sons des évènements sont provisoires, générés pour l'occasion : bips, carillons, souffle, grésillements, toux. La voix « un, deux, trois… soleil ! » est la voix française de Windows (Hortense). L'amie qui a fait les sons des rôles pourra les remplacer : même nom de fichier dans `sounds` (`ev_meeting_chime.wav`, `ev_sun_voice.wav`…), converti avec `python tools\lp\sound.py` et mis au niveau avec `python tools\lp\loudness.py --set -23` (`--set -26` pour un son qui dure ou se répète). Chaque joueur les coupe tous pour lui dans MES RÉGLAGES, « **Sons des évènements** » (OUI). Les sons du jeu lui-même (sirènes des boîtiers, explosions, musique des radios) restent.

**Essayer : groupe TEST, « Déclencher un évènement ».** En partie, choisissez l'évènement avec les flèches : il part quand la rangée est restée **une seconde et demie** sur lui, puis la rangée revient sur AUCUN.
- Il part sans ses conditions (nombre de joueurs, moment de la partie), **même si son interrupteur est sur NON** (c'est ainsi qu'on essaie la navette), et sans compter comme sa fois de la partie. Un évènement en cours est d'abord arrêté.
- **« ARRÊTER L'ÉVÈNEMENT »** arrête celui qui tourne (« TEST : ÉVÈNEMENT ARRÊTÉ », ou « TEST : RIEN À ARRÊTER »).
- Hors d'une partie : « TEST : PAS DE PARTIE EN COURS ». Un évènement impossible dit pourquoi (« TEST : AUCUNE RADIO LIBRE »…) ou « TEST : ÉVÈNEMENT IMPOSSIBLE ».
- Ce qui s'essaie seul est dit avec chaque évènement. Une partie où la rangée a servi ne compte pas dans les statistiques.

### Réunion d'urgence

Une fois par partie, à 4 vivants au moins, pas avant 3 min de partie, ni sous 1 min 30 au chrono.

- **L'appel.** Un carillon, puis « RÉUNION D'URGENCE », « RESTAURANT, DANS 45 S », « CHRONO ET MACHINES ARRÊTÉS ». Une colonne cyan marque le lieu pour tous, morts compris, à travers les murs. La sirène d'un boîtier d'alarme du secteur sonne par à-coups, pour guider à l'oreille (le lieu est tiré dans un secteur qui en a un, quand c'est possible). Personne n'est téléporté : on voit qui vient avec qui.
- **Pendant la marche,** le chrono est figé et aucune machine de tâche ne prend ni ne rend d'objet : sécher la réunion ne fait rien gagner sur les tâches. Les pouvoirs restent libres.
- **L'appel, à l'heure dite,** compte les vivants à 12 m au plus de la colonne, au même étage. Un Rêveur endormi compte si son corps est là ; un Clandestin caché n'est jamais présent. « TOUT LE MONDE EST LÀ », ou « ABSENTS : … » (vrais noms, morts et vivants mêlés ; au-delà de quatre, leur nombre, et les noms sur la tablette).
- **Le débat (30 s) se tient en trêve.** Les présents ne peuvent ni frapper, ni tirer, ni ramasser, poser ou changer d'objet ; ils marchent et parlent. **Les pouvoirs des rôles sont bloqués aussi** (« TRÊVE : POUVOIR BLOQUÉ »), le geste du Rêveur compris. Seule exception : un empoisonné qui le sait peut boire son antidote. Un vivant qui arrive en retard est annoncé (« EN RETARD : … »), entre dans la trêve et peut voter.
- **Le vote** occupe les 20 dernières secondes du débat. Visez un joueur de la réunion et appuyez sur la touche de pouvoir (« TON VOTE : … ») ; sans personne en vue, c'est un vote blanc. On peut changer d'avis jusqu'au bout. Les votes restent secrets jusqu'au récapitulatif.
- **Le résultat.** Chrono, machines et trêve repartent aussitôt. Il faut au moins 2 voix, au moins la moitié des voix exprimées, et pas d'égalité en tête ; sinon « PAS DE MAJORITÉ ».
- **La fouille.** « FOUILLÉ : … » (vrai nom), puis ce qu'il a en main et dans son sac (« MAIN : PISTOLET », « SAC : OBJET », ou « POCHES VIDES ») : tout tombe à ses pieds, chacun peut le ramasser. Puis il est **consigné** 30 s : ni marcher, ni agir, ni pouvoir ; il peut parler et regarder, et on peut le frapper. **Son camp n'est jamais dit.** Un désigné endormi, en vol ou caché est d'abord ramené dans son corps (le Clandestin sort là où il s'était caché), puis fouillé.
- **Un coup pendant la trêve** est annoncé, sous le visage vu : « … A FRAPPÉ EN RÉUNION » (un présent, en gardant la gâchette du SMG, par exemple) ou « … ATTAQUE LA RÉUNION » (un absent qui frappe un présent).
- **Réglages (ÉV. RÉUNION) :** « Temps pour venir (s) » (45), « Durée du débat (s) » (30), « Vote : dernières secondes du débat » (20), « Rayon de l'appel (cm) » (1200), « Consigne du fouillé (s, 0 = non) » (30).
- **Rôles.** Le poison s'arrête de courir tant que les machines sont bloquées (l'antidote ne peut pas être fait) : le temps restant reste figé sur les pages. Un Bouffon désigné puis consigné reste un appât : tué par un employé, il gagne. Un joueur sans le mod est compté, mis en trêve et fouillé, mais ne vote pas, et sa consigne ne bloque que ses actions.
- **Seul :** l'hôte est le seul présent, « PAS DE MAJORITÉ ». À deux, une voix suffit pendant un essai.

### La cassette du corbeau

Une fois par partie, à 3 vivants au moins dont un dissident, pas sous 1 min 30 au chrono.

- **Une cassette anonyme** (une cassette de musique du jeu) apparaît dans un secteur annoncé (« CASSETTE ANONYME », « SECTEUR BOTANIQUE »), à 12 m au moins de tout vivant quand c'est possible. Une colonne violette la montre à tous, à travers les murs, tant qu'elle est au sol.
- **Son contenu** est tiré et figé quand elle apparaît : l'heure du chrono (« ENREGISTRÉE À 6:12 AU CHRONO ») et deux noms de vivants, trois à partir de 6 vivants, **dont au moins un dissident** (peut-être tous). Ce sont les vrais noms : un Métamorphe déguisé y est sous le sien. La Taupe et les recrues déjà converties comptent comme dissidents ; le Bouffon, l'Amnésique sans rôle de dissident et une recrue pas encore convertie, non.
- **Le premier qui la ramasse l'écoute seul :** un grésillement chez lui, les bandeaux du contenu, puis le contenu reste sur sa tablette avec la façon de la diffuser. Les autres lisent seulement « LA CASSETTE A ÉTÉ RAMASSÉE », sans nom. Chaque nouveau porteur l'écoute à son tour, une fois : deux lecteurs peuvent se confirmer, ou se contredire.
- **La diffuser :** la glisser dans le lecteur d'une radio, ou appuyer sur la touche « consommer », cassette en main, à 2,5 m au plus d'une radio (sinon « APPROCHE-TOI D'UNE RADIO »). « LA CASSETTE PARLE » : tout le monde reçoit le contenu, un grésillement part de la radio, et le contenu reste 30 s sur toutes les tablettes. La cassette disparaît.
- **Posée ou tombée** (un porteur tué, par exemple), elle est annoncée au sol 2 s plus tard (« CASSETTE AU SOL : … ») et sa colonne revient. Un porteur qui quitte la partie la fait réapparaître dans son dernier secteur.
- **Pas diffusée à temps :** « LA CASSETTE S'EST EFFACÉE », et elle disparaît.
- **Réglage (ÉV. CASSETTE) :** « Effacée au bout de (s) » (150).
- **Rôles.** Le Voleur peut la prendre dans la main d'un porteur, sans bandeau : personne ne l'a vu. Un Clandestin caché qui la porte ne révèle rien. Un bâillonné peut la diffuser. Un joueur sans le mod peut la ramasser, mais n'entend rien ; il peut la glisser dans une radio.
- **Seul :** sans dissident vivant, l'essai fabrique un contenu fictif, annoncé comme tel (« TEST : CONTENU FICTIF »).

### Contrôle des armes

Une fois par partie, à 3 vivants au moins, pas dans la dernière minute.

- **Le préavis.** « CONTRÔLE DES ARMES », « DANS 30 S : MAIN ET SAC ». Chacun peut cacher son arme, la confier à quelqu'un, ou la garder. 10 s avant, « CONTRÔLE DANS 10 S », et chaque porteur lit, pour lui seul, ce qu'il porte (« TU PORTES : COUTEAU ») : un sac s'oublie vite.
- **Le scan.** La sirène de chaque boîtier d'alarme (huit au plus) sonne une seconde, un bip de scanner, un éclair cyan sur l'écran de chaque vivant qui a le mod, « SCAN DU VAISSEAU ». La main et le sac de chaque vivant sont lus, joueurs sans le mod compris.
- **Les armes :** couteau, scalpel, pistolet, revolver, shorty, fusil à pompe, SMG, fusil, C4, détonateur, grenade. Une arme posée au sol, dans une caisse ou dans une machine, une C4 posée ou une grenade lancée échappent au scan.
- **Le résultat.** « PORTEURS D'ARMES : 2 », puis un bandeau par porteur, trois au plus (« PAUL PORTE : PISTOLET + COUTEAU ») ; au-delà, « 5 PORTEURS : VOIR TABLETTE ». Ou « AUCUNE ARME DÉTECTÉE ». La liste reste 40 s sur toutes les tablettes. Ce sont les vrais noms : le scan lit la personne, pas le visage. Par défaut, rien n'est confisqué : chacun fait ce qu'il veut de l'information.
- **Réglages (ÉV. ARMES) :** « Préavis (s) » (30), « Confisquer les armes trouvées » (NON). Sur OUI, chaque arme trouvée est retirée et reposée à 25 m au moins de son porteur, avec ses munitions ; elle reste dans la partie (« ARMES CONFISQUÉES », « TON ARME EST CONFISQUÉE »). Un porteur endormi, en vol ou caché garde la sienne jusqu'à son retour.
- **Rôles.** Un Rêveur endormi, une Fée en vol et un Clandestin caché sont contrôlés et nommés ; la cachette n'est pas révélée. Les morts ne sont pas contrôlés. Le Voleur peut prendre une arme pendant le préavis : c'est l'état au moment du scan qui compte.
- **Seul :** l'évènement s'essaie seul.

### Panne générale

À 4 vivants au moins, pas sous 1 min 30 au chrono.

- **Le courant saute.** Aucune machine de tâche ne prend ni ne rend d'objet (le chargeur du défibrillateur non plus), les écrans des caméras sont noirs, les radios se taisent. Les lumières, les portes et les lecteurs de carte ne sont pas touchés.
- **Deux boîtiers d'alarme** de deux secteurs différents, loin l'un de l'autre (30 m au moins quand c'est possible), deviennent des balises. Chacune sonne 2 s toutes les 15 s, la seconde 7 s après la première, pour les trouver à l'oreille. « PANNE GÉNÉRALE », « BOTANIQUE + MACHINES », « APPUYEZ ENSEMBLE AUX ALARMES ».
- **Relancer :** deux joueurs différents appuient sur le bouton des deux boîtiers à 3 s d'écart au plus. « COURANT RÉTABLI », « PAR … ET … » : les vrais noms, le réseau du vaisseau enregistre les appuis. Un seul appui : « RATÉ, SEUL BOTANIQUE A APPUYÉ » (le côté, jamais le nom) ; on peut réessayer aussitôt. Un coup sur le bouton compte aussi.
- **Sans relance,** le courant revient seul au bout de 75 s (« LE COURANT REVIENT »).
- **Attention :** appuyer sur un boîtier armé (fusible en place) déclenche aussi sa vraie alarme et l'use pour la partie. Le tirage évite les boîtiers armés quand il le peut.
- **Réglages (ÉV. PANNE) :** « Durée maximale (s) » (75), « Écart permis entre les appuis (s) » (3), « Relance rapide : surrégime des machines » (NON). Sur OUI, une relance dans les 30 premières secondes fait tourner les machines deux fois plus vite pendant 1 min (chargeur de batteries, centrifugeuse, mélangeur, analyseur, nettoyeurs de filtres et de bocaux).
- **Rôles.** Le poison s'arrête de courir pendant la panne (pas d'antidote possible). L'Échangeur et l'Écho n'aident pas : il faut deux joueurs différents. Les morts, un Rêveur endormi, une Fée en vol et un Clandestin caché ne peuvent pas appuyer. Un joueur sans le mod peut appuyer ; il garde ses écrans de caméras.
- **Seul :** pendant un essai, la paire de boîtiers la plus proche est tirée, l'écart permis passe à 20 s et le même joueur peut faire les deux appuis.

### Micro ouvert

À 3 vivants au moins.

- **Pendant 60 s,** le pupitre de la salle des caméras devient le haut-parleur du vaisseau : une colonne orange et une lampe orange « à l'antenne » le marquent. « MICRO OUVERT (60 S) », « PUPITRE DES CAMÉRAS ».
- **Le vivant le plus proche du clavier,** à 2 m au plus et au même étage, prend le micro. Chaque joueur qui a le mod l'entend alors comme s'il parlait juste devant lui, avec un son de haut-parleur, où qu'il soit, morts compris. « AU MICRO : … » en haut de l'écran, et un carillon à chaque changement.
- **Un seul orateur à la fois.** Il garde la place jusqu'à 50 cm au-delà de la distance. S'il s'éloigne, meurt, s'endort, s'envole ou se cache, la place va au plus proche (« MICRO LIBRE » s'il n'y a personne).
- **À la fin,** « MICRO FERMÉ » : les voix redeviennent celles du jeu, entendues de près.
- **Réglages (ÉV. MICRO) :** « Durée (s) » (60), « Distance du pupitre (cm) » (200).
- **Rôles.** Le bâillon gagne : un bâillonné ne prend pas un micro libre, et un orateur bâillonné garde la place, muet. Un Métamorphe déguisé est annoncé sous le visage porté, mais on entend sa vraie voix. Un joueur sans le mod peut parler au micro, mais ne l'entend pas. L'orateur est seul, à un endroit que tout le monde connaît.
- **Seul :** l'hôte peut prendre le micro, mais il faut une seconde machine pour l'entendre.

### Colis prioritaire

À 3 vivants au moins, avec plus de 3 min au chrono (et plus que le temps pour livrer + 30 s). Il peut revenir dans la même partie.

- **Un colis** (une boîte de conserve du jeu) apparaît dans un secteur, à 12 m au moins de tout vivant quand c'est possible ; une balise (colonne cyan) l'attend dans un des deux secteurs les plus éloignés. « COLIS PRIORITAIRE », « BOTANIQUE VERS HÔPITAL », « À LIVRER EN 2:30 », « LIVRÉ : +2:00, PERDU : -1:00 ». Au sol, le colis a une colonne verte, à travers les murs.
- **Son porteur ne se cache pas :** une lumière verte pulse sur lui et un bip doux s'entend autour (jusqu'à une dizaine de mètres), colis en main comme dans le sac. Personne n'est nommé : la lumière dit qui l'a. Chaque nouveau porteur lit « TU PORTES LE COLIS » et la balise.
- **Livrer :** rester 3 s à 3 m au plus de la balise, **colis en main** (compte à rebours en haut de l'écran ; dans le sac : « SORS LE COLIS DU SAC »). « COLIS LIVRÉ : +2:00 » : le chrono gagne 2 min.
- **Pas livré à temps :** « COLIS PERDU : -1:00 », le chrono perd 1 min, sans jamais descendre sous 30 s. Un rappel tombe 30 s avant la fin. Un colis tombé hors du vaisseau est perdu aussi. Un porteur qui quitte la partie le fait réapparaître, sans pénalité.
- **N'importe qui** peut le livrer, le garder, le perdre ou tuer son porteur : le porteur est à la fois l'escorté, la cible et le suspect.
- **Réglages (ÉV. COLIS) :** « Temps pour livrer (s) » (150), « Gain au chrono (s) » (120), « Perte si échec (s) » (60) ; 0 : pas de gain, ou pas de perte.
- **Rôles.** Une Fée doit se poser pour livrer. Un Clandestin caché ne livre pas, et sa lumière et son bip s'éteignent tant qu'il est caché. Le corps d'un Rêveur endormi dans la zone, colis en main, livre. Le Voleur peut prendre le colis dans la main de son porteur. Un dissident peut livrer pour paraître innocent : le gain profite aux employés.
- **Seul :** l'évènement s'essaie seul (les conditions de chrono sont sautées).

### Les morts savent

À 2 vivants au moins et un mort, avec plus de 2 min 30 au chrono.

- **Une capsule de secours** (un œuf cyan du jeu, qui ne sert à aucune tâche) est perdue dans le vaisseau, à 15 m au moins de tout vivant quand c'est possible (sinon 10 m, puis 5 m). **Seuls les morts** la voient : une colonne cyan, à travers les murs.
- Les vivants lisent « CAPSULE DE SECOURS PERDUE », « LES MORTS SAVENT OÙ », « TROUVEZ-LA : +2:00 AU CHRONO ». Les morts lisent « LA CAPSULE BRILLE POUR VOUS », « B : BIPER OÙ TU ES ».
- **Chaque fantôme** appuie sur sa touche de pouvoir pour faire sonner un bip là où il flotte, entendu de tous autour (pleinement jusqu'à 3 m, plus rien au-delà d'environ 18 m, à travers les murs). Un bip toutes les 4 s au plus ; trop tôt, le son d'échec. Les morts dissidents peuvent biper aux mauvais endroits.
- **Le vivant qui la ramasse,** quel que soit son camp, donne 2 min au chrono : « CAPSULE TROUVÉE : +2:00 », « TROUVÉE PAR … » (visage vu). Un dissident ne peut donc pas la garder.
- **Pas trouvée à temps :** « LA CAPSULE S'EST ÉTEINTE », sans pénalité.
- **Réglages (ÉV. MORTS) :** « Durée (s) » (120), « Gain au chrono (s) » (120), « Attente entre deux bips (s) » (4).
- **Rôles.** Un Revenant mort qui a encore des apparitions bipe avec la touche « consommer » : sa touche de pouvoir garde l'apparition. Un joueur qui meurt pendant l'évènement peut biper 2,5 s plus tard ; un relevé ne bipe plus (« TU ES VIVANT : PLUS DE BIP »). Un mort sans le mod ne voit pas la colonne et ne peut pas biper. Le récapitulatif dit combien de fois chaque mort a bipé.
- **Seul :** impossible, il faut un mort qui a le mod (« TEST : AUCUN MORT AVEC LE MOD »).

### Patate chaude

À 3 joueurs présents au moins (dans leur corps), dont 2 qui ont le mod, pas avant 1 min de partie, ni sous 1 min 30 au chrono.

- **Un joueur tiré au sort reçoit une bombe :** une lumière orange pulse sur lui, un bip s'entend autour de lui, son écran se voile d'orange. « PATATE CHAUDE ! », « … A LA BOMBE », « COLLEZ-LA À QUELQU'UN ! ».
- **La passer :** s'approcher à 1,5 m d'un autre joueur, au même étage, sans mur entre les deux. Une passe par seconde au plus, et pas de retour immédiat à celui qui vient de la donner (5 s). « TU AS LA BOMBE ! », « BOMBE PASSÉE », et chacun lit qui l'a.
- **Elle explose** sur celui qui la tient au bout d'un délai secret, tiré entre 45 et 75 s ; le bip et la lumière accélèrent dans les 10 dernières secondes. « BOUM SUR … ! », avec la boule de feu et le bruit d'une C4 du jeu (pas sa vraie explosion) : le porteur prend 50 PV, est arrêté net et épuisé ; ceux qui sont à 8 m au plus et en vue en prennent moins, d'autant moins qu'ils sont loin, et sont repoussés.
- **Par défaut, elle ne tue pas :** chacun garde au moins 10 PV.
- **Un porteur qui ne peut plus la porter** (mort, endormi, envolé, caché, parti) la perd aussitôt au profit du joueur le plus proche (« LA BOMBE SAUTE ! ») ; s'il n'y a plus personne, « BOMBE DÉSAMORCÉE ».
- **Réglages (ÉV. PATATE) :** « Explose après : minimum (s) » (45), « Explose après : maximum (s) » (75), « Dégâts au centre (PV) » (50), « Peut tuer » (NON).
- **Rôles.** Seuls les joueurs présents qui ont le mod la portent : pas un mort, un Rêveur endormi, une Fée en vol ni un Clandestin caché. Une Fée qui s'envole s'en débarrasse, c'est permis. Le Voleur vole l'objet en main, pas la bombe. Avec « Peut tuer », une mort par la bombe n'a pas de tueur.
- **Seul :** l'hôte reçoit la bombe, qui explose sur lui.

### 1, 2, 3, soleil !

À 3 vivants au moins, dont 2 présents qui ont le mod, pas sous 1 min 30 au chrono. Il faut une radio qui ne joue pas de cassette.

- « 1, 2, 3, SOLEIL ! », « BOUGEZ PENDANT LA MUSIQUE », « FIGEZ-VOUS AU SILENCE ! ». Toutes les radios qui ne jouent pas de cassette jouent la même musique du jeu, fort. Chaque machine qui a le mod la joue aussi, doucement, pour ceux qui sont loin d'une radio.
- **Chaque manche :** 6 à 15 s de musique, au hasard. Une voix dit « un, deux, trois… soleil ! » et la musique s'arrête net sur « soleil » : « SOLEIL ! » en haut de l'écran.
- **Puis il faut se figer 3 s,** jugées après 0,8 s de battement (les coups et les tirs comptent dès 0,3 s). Est pris celui qui se déplace de plus de 40 cm (sauter sur place est permis), **qui frappe quelqu'un ou qui tire**. Un coup dans le vide ne compte pas. Le joueur pris est épuisé (« TU AS BOUGÉ : ÉPUISÉ ») ; à la fin de la manche, « PRIS : … » (visages vus). Puis « BOUGEZ ! » et la manche suivante. 4 manches.
- **Excusés :** celui qu'un coup repousse, et celui qu'un pouvoir déplace (Échangeur, Écho, Rêveur qui se réveille).
- **Réglages (ÉV. SOLEIL) :** « Manches » (4), « Durée de l'arrêt (s) » (3), « Mouvement toléré (cm) » (40).
- **Rôles.** Seuls les vivants présents qui ont le mod sont jugés : pas un Rêveur endormi, ni une Fée en vol (elle peut voler pendant « SOLEIL »), ni un Clandestin caché. Un joueur sans le mod n'est jamais pris. Les radios qui jouent déjà une cassette sont laissées tranquilles ; un joueur qui appuie sur Lecture d'une radio de l'évènement la récupère avec sa cassette. À la fin, chaque radio est remise selon sa cassette du moment (titre, temps, volume), sans rien relancer.
- **« Sons des évènements » sur NON** coupe la voix et la copie douce de la musique, pas les radios.
- **Seul :** l'hôte est jugé.

### Fuite de gaz

Choisie par l'utilisateur à la place d'un séisme : « on est dans un vaisseau spatial ». Un joueur présent au moins, pas dans la dernière minute.

- **Le gaz fuit** dans un secteur où se trouve un joueur, au point d'apparition le plus proche des joueurs de ce secteur ; jamais dans un secteur où une bouteille de gaz est en surpression. « FUITE DE GAZ : MACHINES », « EXPLOSION DANS 30 S ».
- **Le préavis.** Les boîtiers d'alarme du secteur sonnent sans arrêt, le gaz siffle autour de la fuite, une boule et une lumière vertes la marquent (pas à travers les murs), et un léger voile vert prévient qui s'en approche à 6 m. Les 5 dernières secondes sont comptées en haut de l'écran. La sirène réveille un Rêveur endormi dont le corps est à portée (« LA SIRÈNE TE RÉVEILLE »).
- **L'explosion** est celle du jeu, calculée par la machine de chacun : les murs protègent ; 60 PV au centre, de moins en moins jusqu'à rien à 15 m ; le souffle et les effets de l'explosion de gaz du jeu. Elle peut tuer un joueur déjà affaibli : mort sans tueur, « meurt (fuite de gaz) ».
- **Après,** l'air reste vicié 60 s (« MACHINES IRRESPIRABLE ») : à 12 m au plus de la fuite, on se fatigue chaque seconde jusqu'à l'épuisement, avec un voile vert, une toux entendue autour et « GAZ : TU T'ÉPUISES ». Puis « MACHINES RESPIRABLE ».
- **Réglages (ÉV. GAZ) :** « Préavis avant l'explosion (s) » (30), « Gaz après l'explosion (s) » (60 ; 0 = pas de gaz après), « Dégâts au centre (PV) » (60), « Vraie explosion du jeu (100 PV) » (NON). Sur OUI, c'est l'explosion d'une bouteille de gaz du jeu : jusqu'à 100 PV, mortelle de près, portée 30 m.
- **Rôles.** Ni les morts, ni une Fée en vol, ni un Clandestin caché ne sont touchés par l'explosion par défaut, le voile ou l'air vicié (la vraie explosion du jeu frappe comme le jeu le décide). Un Rêveur endormi près de la fuite n'y échappe pas : la sirène le réveille et l'explosion le touche dans son corps. Un joueur sans le mod prend l'explosion, mais l'air vicié ne le fatigue pas. Un bâillonné tousse quand même (la toux est un son du mod). Les blessés qui survivent sont notés au récapitulatif. Arrêtée avant l'explosion : « FUITE DE GAZ COLMATÉE ».
- **Seul :** l'évènement s'essaie seul, dans le secteur de l'hôte.

### Dernière navette

**Sur NON par défaut : elle peut décider de la partie.** Une fois par partie, seulement dans les 3 dernières minutes du chrono et avec encore 1 min 20 au moins (l'attente + 20 s), à 2 vivants au moins dont 2 employés, jamais en entraînement. Allumée, elle passe avant les autres : dans les 30 s qui précèdent sa fenêtre, aucun autre évènement ne commence, et elle part dès que la fenêtre s'ouvre (après la fin d'un évènement en cours).

- **Une navette s'arrête à un quai,** avec deux places marquées de colonnes cyan (deux points d'apparition d'un secteur tiré au hasard ; aucune navette n'est dessinée, seules les colonnes montrent le quai). « DERNIÈRE NAVETTE : HÔPITAL », « 2 EMPLOYÉS : ILS GAGNENT », « UN SEUL DISSIDENT : IL GAGNE », et en haut de l'écran « MONTER : TOUCHE B ». La règle complète est sur la tablette.
- **Monter :** se tenir sur une place libre et appuyer sur la touche de pouvoir (« À BORD : … », la colonne passe à l'orange). À bord, on ne marche plus, mais on peut regarder, parler, se servir de ses objets et se défendre. Un nouvel appui fait descendre (« … DESCEND »). Ailleurs que sur une place, la touche garde le pouvoir du rôle.
- **10 s avant le départ,** « PORTES FERMÉES » : plus personne ne monte ni ne descend, et la sirène du quai sonne. Compte à rebours 3, 2, 1 en haut de l'écran.
- **Au départ** (au bout de 60 s), les deux passagers décident :
  - deux non-dissidents : **les employés gagnent** ;
  - un dissident et un non-dissident : **les dissidents gagnent** ;
  - deux dissidents : ils **quittent le vaisseau** (ils meurent, sans tueur, sans corps, et ne sont jamais relevés) et la partie continue ;
  - personne ou un seul passager : « LA NAVETTE PART À VIDE ».
- **Une victoire** est une vraie fin de partie du jeu, 3 s plus tard. L'écran de fin affiche « VICTOIRE PAR LA NAVETTE » ou « DÉFAITE PAR LA NAVETTE », et elle compte comme une victoire ordinaire dans les statistiques.
- Un passager tué, parti, ou déplacé à plus de 2,5 m de sa place la libère (« PLACE LIBÉRÉE »).
- **Réglages (ÉV. NAVETTE) :** « Attente au quai (s) » (60), « Seulement dans les dernières (s) » (180). La fenêtre doit dépasser l'attente d'au moins 20 s, sinon la navette ne vient jamais.
- **Rôles.** Le Bouffon et l'Amnésique (tant qu'il n'a pas pris de rôle) montent comme des non-dissidents : rien n'est révélé. Le Bouffon ne gagne pas avec un camp : il lit « DÉFAITE PAR LA NAVETTE », sauf s'il avait déjà gagné par sa mort dans cette partie. Les camps sont lus au départ : la Taupe et une recrue convertie pendant l'attente sont dissidentes. Un Métamorphe déguisé est annoncé sous le visage porté, mais c'est son vrai camp qui compte. Un Rêveur peut s'endormir à bord : son corps reste assis et compte. Un dissident parti entraîne son Lié. Un joueur sans le mod ne peut pas monter.
- **Seul :** l'hôte peut monter, descendre et voir les portes se fermer. S'il est le seul vivant et seul à bord au départ, il décide pour deux (« TEST : UN SEUL PASSAGER ») : la partie se termine, ce qui montre l'écran de fin.

### Aimantés

À 3 joueurs présents au moins, pas dans la dernière minute.

- **Pendant 40 s,** les joueurs se repoussent comme des aimants de même pôle. « AIMANTÉS : 40 S », « GARDEZ VOS DISTANCES ! ».
- **Deux joueurs à 2,5 m l'un de l'autre,** au même étage et en vue, pendant 0,3 s : chacun reçoit une décharge, une poussée faible qui l'écarte de l'autre (de tous les autres s'ils sont plusieurs), un éclair bleu, « DÉCHARGE ! », un claquement et un peu de fatigue. Puis la paire est tranquille 1,5 s.
- **Trois décharges en 10 s** épuisent le joueur : « SURCHARGE : ÉPUISÉ ».
- Pas de décharge à travers un mur, ni quand l'un des deux est en l'air : personne n'est poussé au-dessus d'un vide.
- Chaque machine prévient son joueur quand un autre joueur aimanté est à moins de 4 m : un léger voile bleu et un grésillement.
- « VOUS POUVEZ VOUS RAPPROCHER » à la fin. Le récapitulatif dit qui a été le plus repoussé.
- **Réglages (ÉV. AIMANTÉS) :** « Durée (s) » (40), « Distance de répulsion (cm) » (250), « Force de la poussée (faible) » (0,3, de 0,1 à 1). La poussée est faible exprès, pour éviter les chutes mortelles : 0,3 pousse à environ 3,4 m/s, 1 à 8 m/s.
- **Rôles.** Seuls les vivants présents sont aimantés : ni les morts, ni le corps d'un Rêveur endormi, ni une Fée en vol, ni un Clandestin caché, ni les cadavres. Les pouvoirs à courte portée deviennent plus durs à utiliser : on est repoussé avant d'arriver. Un joueur sans le mod est repoussé aussi (c'est le jeu qui pousse), sans le reste, sauf qu'une surcharge lui fait lâcher son objet.
- **Seul :** l'évènement part, mais il faut un second joueur pour une décharge.

### Jamais essayé en jeu : quoi regarder d'abord

1. **Le voile de couleur** (gaz, patate chaude, aimantés) : tient-il, ou clignote-t-il ?
2. **Les machines bloquées** (réunion, panne) : refusent-elles de prendre et de rendre chez les autres joueurs, et une machine en plein cycle repart-elle ensuite ?
3. **Les sirènes des boîtiers d'alarme :** entendues depuis le couloir, et chaque boîtier remis comme avant à la fin.
4. **Le chrono :** figé sans saut pendant la réunion ; le temps gagné ou perdu (colis, capsule) affiché chez tous dans la seconde.
5. **La poussée** (aimantés, explosions) : dans le bon sens, et 0,3 vraiment faible.
6. **L'épuisement :** l'objet tombe, le joueur titube, sans perdre de vie.
7. **La fouille et la confiscation :** le sac vidé une seule fois, des deux côtés, l'arme avec ses munitions.
8. **Les colonnes qui suivent un objet** (cassette, colis, capsule) : elles le retrouvent, le suivent, et s'effacent quand on le ramasse.
9. **Les morts :** un fantôme qui bipe avec B, un Revenant mort avec la touche « consommer » ; un mort qui ouvre sa tablette voit-il la ligne de l'évènement ?
10. **Le micro :** la voix entendue partout avec un son de haut-parleur, puis remise exactement comme avant.
11. **Les radios et les écrans** (soleil, panne) : musique lancée et coupée chez tous, écrans des caméras noirs puis revenus, chaque radio remise comme elle était.
12. **La navette :** l'écran de fin « VICTOIRE PAR LA NAVETTE » reste affiché ; un dissident parti ne laisse pas de corps.
13. **Un empoisonné pendant une réunion ou une panne :** le temps restant reste figé sur sa page et sur celle de l'Empoisonneur, puis repart.
14. **« FUSIL À POMPE »** sur un bandeau : les espaces s'affichent bien.

## Statistiques

Dans l'onglet LPROLES, sous le récapitulatif : le nombre de parties enregistrées (dont ce soir), puis pour chaque joueur présent ses victoires sur ses parties (et le pourcentage), ses éliminations, ses survies, et sa soirée ; enfin les victoires par rôle.

- **Qui gagne :** les employés quand les employés gagnent, les dissidents (Taupe, Vampire, recrutés compris) quand les dissidents gagnent ; le Bouffon seulement s'il a été tué par un employé, même si sa victoire n'a pas terminé la partie ; l'Amnésique compte avec son camp à la fin (employé tant qu'il n'a rien pris). Une victoire par la navette (0.16.0) compte comme une victoire ordinaire de son camp.
- **Éliminations :** chaque mort dont un joueur a porté le dernier coup (dans les 3 s), même si la victime a été relevée ensuite. Poison, chute, explosion et départ en navette ne comptent pour personne.
- **Ne comptent pas :** une partie arrêtée par l'hôte ou dont la fin est inconnue, une partie d'entraînement, une partie jouée avec une aide du groupe TEST (rôle forcé, joueurs minimum ignorés, victoire simulée, évènement déclenché), une partie à moins de deux joueurs, une partie jouée avec « Récapitulatif de fin de partie » sur NON.
- **Où :** dans `statistiques.txt`, dans le dossier du mod **de l'hôte** (une ligne par partie, une par joueur). Les mises à jour et `tools\deploy.py` ne le touchent pas. Pour repartir de zéro : le supprimer, jeu fermé. Un autre hôte a ses propres statistiques ; le fichier se copie d'une machine à l'autre.
- Les joueurs sont reconnus par leur **nom Steam** : un changement de nom recommence ses statistiques.
- Elles ne s'affichent que si « Récapitulatif de fin de partie » est sur OUI, et une partie jouée avec ce réglage sur NON n'est pas comptée : sinon, les nouveaux totaux diraient qui jouait dans quel camp.
- **« Ce soir »** : depuis le lancement du jeu de l'hôte.

## Tester les nouveaux rôles

**À deux ou trois joueurs :** chaque rôle a un réglage « Joueurs minimum » (4 à 6 par défaut). En dessous, le rôle n'est donné à personne, même activé. Pour tester à peu de joueurs, baissez ce réglage rôle par rôle, ou activez « Ignorer les joueurs minimum » dans le groupe TEST. L'hôte voit le message « N RÔLE(S) NON ATTRIBUÉ(S) : RÉGLAGE JOUEURS MINIMUM » au début de la partie quand c'est le cas.

**Si le mod d'un joueur ne répond pas** (installation incomplète, version différente), l'hôte voit « N JOUEUR(S) SANS LE MOD » au début de la partie. C'est le signal qu'il faut lui renvoyer l'archive ; lui-même peut appuyer sur F10 et envoyer son `journal.txt`.

**À deux joueurs, le jeu ne désigne aucun dissident**, sauf en difficulté Custom avec la règle du nombre de dissidents à 1. Les rôles réservés aux dissidents (Recruteur, Taupe, Traqueur, Hypnotiseur, Métamorphe, Nettoyeur) ne peuvent donc être donnés à personne. Les rôles « Les deux » ou « Employé » (Rêveur, Fée, Médium, Ange gardien, Clandestin, Échangeur, Martyr, Revenant, Shérif) fonctionnent. Le réglage « Joueurs minimum » du Recruteur, de la Taupe et des Liés ne descend pas sous 3 : seul « Ignorer les joueurs minimum » les autorise à deux.

Le réglage `Rôle forcé pour l'hôte` (groupe TEST) donne à l'hôte le rôle choisi, même en difficulté Training. Mais presque tous les nouveaux rôles ont besoin d'un deuxième joueur : une cible à viser, un mort à voir, un partenaire lié ou un tueur.

**Testable seul :** la touche de consommation.
- *Avec une plante :* mettre « Rôle forcé pour l'hôte » sur Rêveur, rêver une fois pour vider la charge, récolter une plante verte G3M dans un bocal, puis appuyer sur G, bocal en main. On doit voir « CHARGE RÉCUPÉRÉE » et le bocal se vider.
- *Avec un poisson :* mettre « Rôle forcé pour l'hôte » sur Médium et, dans le groupe MÉDIUM, « Objet de recharge » sur POISSON SALMON. Avoir une vision (touche B), sortir un SALMON de la machine à poissons, puis appuyer sur G, poisson en main. On doit voir « UTILISATION RÉCUPÉRÉE », le poisson disparaître de la main, et la page de la tablette revenir à « 2 sur 2 ».
- Avec toutes ses utilisations, le même geste doit afficher « UTILISATIONS DÉJÀ AU MAXIMUM » et laisser l'objet en main.

Ce qu'il faut regarder en priorité, à plusieurs :
1. **Médium** : les fantômes apparaissent-ils et s'entendent-ils pendant 10 s, puis disparaissent-ils ?
2. **Hypnotiseur** : l'écran de la cible devient-il noir 3 s, et ses yeux se rouvrent-ils ensuite ?
3. **Ange gardien** : le protégé se relève-t-il bien à l'endroit de sa mort ?
4. **Revenant** : son fantôme est-il vu et entendu de tous pendant la durée réglée, et ses yeux se rouvrent-ils ?
5. **Échangeur**, **Traqueur**, **Taupe**, **Liés**, **Martyr** : effet attendu, et messages affichés.

## Limites connues

- **Métamorphe :** sa voix, son nom et sa couleur dans la liste des joueurs, et sa sphère de dissident ne changent pas (la couleur de la liste se règle : « Garde sa couleur dans la liste »). À sa mort, il reprend aussitôt sa vraie apparence.
- **Métamorphe et cadavres :** le corps d'un mort est repéré par l'endroit de sa mort, pas par son dessin exact : viser le sol à côté du corps peut suffire. Un corps nettoyé par le Nettoyeur ne peut plus être copié.
- **Carte du Shérif :** jamais essayée en jeu. La carte posée tombe au sol pendant la première seconde ; la surbrillance la suit. Si la carte ne peut pas être posée, le mod se rabat sur une carte du jeu et le note dans le journal. Un Shérif mort garde la surbrillance jusqu'à ce que la carte soit prise.
- **Touche de pouvoir :** jamais essayée en jeu. Un joueur qui garde une ancienne version du mod n'a pas cette touche : tout le monde doit passer à la 0.8.3 en même temps.
- **Traqueur :** la silhouette est faite de trois formes arrondies (jambes, buste, tête) posées sur la cible, pas de son vrai corps : elle reste debout même si la cible s'accroupit. Elle n'existe que sur l'écran du Traqueur.
- **Revenant :** la durée par défaut (20 s) ne remplace pas celle déjà enregistrée dans vos réglages (3 s) : elle se change dans le groupe REVENANT, jusqu'à 60 s. Un Revenant réanimé pendant qu'il se manifeste cesse aussitôt d'être montré.
- **Tablette :** la place des flèches et de la page est calculée d'après la disposition de la tablette, mesurée en jeu. Le premier essai peut demander un ajustement ; le journal `UE4SS.log` note les mesures (lignes « Tablette : »).
- **Recharge :** un poisson posé dans un emplacement dans le dixième de seconde qui suit la touche rend l'utilisation et reste dans l'emplacement (le jeu ne consulte pas l'hôte). « Recharges par partie » borne l'abus.
- **Clandestin :** pendant la cachette, son corps est envoyé 40 m sous la bouche pour tout le monde. Il ne peut ni marcher, ni utiliser ou frapper quoi que ce soit, et sa voix n'est probablement plus entendue (elle part de son corps). Il peut encore sauter sur place, sans effet visible pour les autres.
- **Visée :** un joueur derrière un mur n'est pas visé. Jusqu'à 5 m, le mod se fie au point que le jeu calcule pour le regard de chaque joueur (un joueur juste derrière un obstacle bas ou fin, à moins de 80 cm du point regardé, peut être visé). Au-delà, l'hôte fait tracer par le moteur une ligne entre les yeux du joueur et sa cible ; un autre joueur placé entre les deux arrête la ligne. Ce tracé n'a jamais été essayé en jeu : s'il échoue, les murs situés à plus de 5 m ne sont plus vérifiés et le journal de l'hôte le dit (« Visée : le tracé de visibilité… »).
- **Ange gardien :**
  - Le protégé meurt réellement avant de se relever : il lâche ses objets, qui restent à ses pieds, et revient avec peu de vie.
  - La résurrection du jeu efface aussi les cadavres affichés chez lui.
  - Si le protégé était le dernier employé en vie, il se relève et la partie continue : tant qu'un employé est protégé, le mod inscrit les dissidents dans la liste que le jeu consulte pour décider de sa fin, puis les en retire. Jamais essayé en jeu.
  - Seul cas où la partie se termine quand même : plus aucun dissident n'est en vie non plus au moment où il meurt. L'ange lit alors « TROP TARD : PARTIE TERMINÉE ».
- **Martyr :** une mort par grenade, poison ou chute ne révèle rien. Le tueur n'est révélé que si son coup date de moins de 3 s.
- **Rêveur :** une explosion est calculée à l'endroit où se trouve son fantôme, pas son corps.
- **Amnésique déjà recruté :** un Amnésique que le Recruteur a converti reste dissident, même s'il prend ensuite le rôle d'un employé mort.
- **Bouffon et grenades :** une mort par explosion n'a pas de tueur connu du mod ; un employé qui tue le Bouffon à la grenade ne le fait pas gagner.
- **Voleur :** l'objet volé arrive dans la main avec l'animation de ramassage du jeu.
- **Médecin :** le nombre au-dessus des têtes est éclairé comme un objet du décor : dans une pièce sombre il se lit moins bien. Il se tourne vers le Médecin dix fois par seconde, ce qui peut se voir quand on court autour de quelqu'un.
- **Évènements aléatoires :** jamais lancés en jeu (ce qu'il faut regarder d'abord est à la fin de leur section). Un joueur sans le mod, ou avec une version plus ancienne, subit ce que fait le jeu (chrono, machines bloquées, explosions, poussées) sans rien voir ni pouvoir s'en servir avec les touches. Les pièces fermées par une carte ne sont pas écartées : une cassette, un colis ou une capsule peut y apparaître.
- **Mise à jour du jeu :** elle peut casser le mod. `python tools\lp\bp.py --all analysis\bp` puis `python tools\lp\verify_mod.py` revérifient tout le code contre les nouveaux fichiers du jeu.

## Autres fichiers du projet

- `README.md` et `CHANGELOG.md`, à la racine : présentation du projet et liste des versions.
- `decisions-mod.md` : toutes les décisions prises et les options écartées.
- `idees-mod-lockdown-protocol.md` : les notes d'idées d'origine.
- `analysis\NOTES.md` : fonctionnement interne du jeu ; `analysis\bp\` : pseudo-code des 262 Blueprints (hors du dépôt, refait par `tools\lp\bp.py`).
- `mod\LPRoles\` : source du mod ; `tools\` : outils d'analyse, de vérification et d'installation (`python tools\deploy.py --package` réinstalle le mod et reconstruit l'archive ; `--package-only` construit l'archive de la version des sources sans rien installer).
- `tools\FModel-dec2025\FModel.exe` : FModel, déjà configuré pour le jeu (hors du dépôt).
- `tools\dossier-du-jeu.txt` : le dossier du jeu sur cette machine (hors du dépôt), lu par les outils.

Deux éléments ont été créés hors de ce dossier : `%APPDATA%\FModel\AppSettings.json` (configuration de FModel) et `%LOCALAPPDATA%\Temp\lp\` (bibliothèque de décompression et cache de mes outils ; Windows vide parfois ce dossier : la bibliothèque est alors recopiée toute seule depuis FModel).
