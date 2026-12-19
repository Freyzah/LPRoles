# Versions de LPRoles

La section d'une version est reprise telle quelle sur sa page GitHub.

## 0.16.2

- **Un gel du jeu évité au début des parties.** Le terminal d'analyse des plantes du jeu pouvait chercher sans fin une dernière demande impossible à trouver : le jeu se figeait pour de bon quelques secondes après la distribution des rôles. Cela vient du jeu lui-même, avec ou sans le mod, quand la règle « Samples to analysis » vaut 6 (sa valeur par défaut, environ 1 partie sur 100) ou 8 (environ 6 sur 100). Le mod de l'hôte arrête maintenant cette recherche : la partie continue, avec une analyse de moins à faire. Les réglages de la partie ne changent pas.
- Il suffit que l'hôte ait la 0.16.2 : un joueur resté en 0.16.1 joue normalement, avec seulement un message qui signale la différence de version.

## 0.16.1

Tout ce qui s'est accumulé depuis la 0.13.1, la dernière version publiée (le détail de chaque version, de la 0.14.0 à la 0.16.0, est dans CHANGELOG.md).

- **Ton rôle sur l'écran de début de partie :** sous « EMPLOYEE » ou « DISSIDENT », l'écran d'ouverture du jeu affiche le rôle du mod (« TU ES MÉDECIN »).
- **Écran de fin du Bouffon :** quand sa victoire termine la partie, l'écran de fin affiche « LE BOUFFON GAGNE » au lieu de « SESSION STOPPED ».
- **Récapitulatif de la dernière partie,** dans l'onglet LPROLES (menu Échap), pour tous : comment elle s'est terminée, le rôle, le camp et le sort de chaque joueur, puis qui a fait quoi à qui, minute par minute. Il remplace les bandeaux des rôles de fin de partie, que le retour au lobby effaçait avant qu'on puisse les lire ; son réglage s'appelle « Récapitulatif de fin de partie » (groupe GÉNÉRAL).
- **Statistiques** dans l'onglet LPROLES, sous le récapitulatif : victoires, éliminations et survies de chaque joueur présent, ce soir et depuis le début, et victoires par rôle. L'hôte les garde dans `statistiques.txt`, que les mises à jour ne touchent pas. Ne comptent pas : les parties arrêtées, d'entraînement, jouées avec les aides d'essai, à moins de deux joueurs, ou avec le récapitulatif de fin de partie coupé.
- **Encyclopédie des rôles commune à tous,** dans le lobby : les flèches gauche et droite de l'ordinateur des tutoriels changent de rôle, et tout le monde voit la même page sur le grand écran (nom, camp, activé ou non, fonctionnement avec les réglages de l'hôte). Une vidéo en cours s'arrête, et ces flèches n'avancent ni ne reculent plus la vidéo de 10 secondes ; les autres boutons de l'ordinateur relancent les vidéos comme avant. Il faut que l'hôte ait le mod.
- **Douze évènements aléatoires** pendant les parties, **actifs par défaut** (sauf la dernière navette) : l'hôte peut tous les couper d'un coup dans le groupe ÉVÈNEMENTS. Chacun y a aussi son interrupteur, et ses réglages dans son propre groupe (ÉV. RÉUNION, ÉV. CASSETTE…) :
  - **Réunion d'urgence** : tout le monde est appelé en un lieu, chrono et machines arrêtés ; débat sous trêve, vote avec la touche de pouvoir, puis le désigné est fouillé et consigné. Son camp n'est jamais dit.
  - **La cassette du corbeau** : une cassette anonyme donne deux ou trois noms, dont au moins un dissident. Celui qui la ramasse l'écoute seul ; glissée dans une radio, elle parle à tous.
  - **Contrôle des armes** : annoncé 30 s à l'avance, un scan nomme à tous chaque porteur d'arme, main et sac.
  - **Panne générale** : machines bloquées, caméras noires, radios muettes, jusqu'à ce que deux joueurs appuient ensemble sur deux boîtiers d'alarme éloignés, ou 75 s au plus.
  - **Micro ouvert** : celui qui se tient au pupitre des caméras est entendu dans tout le vaisseau.
  - **Colis prioritaire** : un colis à livrer à une balise lointaine ; livré, le chrono gagne 2 min, sinon il en perd 1. Son porteur brille et bipe.
  - **Les morts savent** : seuls les morts voient la capsule de secours, et bipent là où ils flottent pour guider les vivants, ou les égarer. Trouvée : 2 min de plus au chrono.
  - **Patate chaude** : une bombe passe de joueur en joueur au contact et explose au bout d'un temps secret. Elle ne tue pas, sauf réglage.
  - **1, 2, 3, soleil !** : on bouge pendant la musique des radios, on se fige quand elle s'arrête ; qui bouge, frappe ou tire est épuisé.
  - **Fuite de gaz** : une fuite dans un secteur occupé, une explosion 30 s plus tard, puis un air qui épuise.
  - **Aimantés** : pendant 40 s, les joueurs trop proches se repoussent.
  - **Dernière navette** (désactivée par défaut : elle peut finir la partie) : dans les 3 dernières minutes, deux places à bord. Deux employés font gagner les employés, un dissident fait gagner les dissidents, deux dissidents quittent le vaisseau.
- **Groupe TEST :** « Simuler la victoire du Bouffon » (il faut être le Bouffon, rôle forcé, dans une partie en cours), « Déclencher un évènement » (n'importe lequel, même désactivé) et « ARRÊTER L'ÉVÈNEMENT ».
- **Nouveau réglage personnel** « Sons des évènements », dans MES RÉGLAGES. Ces sons sont provisoires.
- Le bâillon du Bâillonneur ne raccourcit plus un bâillon déjà en cours.
- **Corrections propres à la 0.16.1 :**
  - un joueur dont la mort est déjà en route (poison, Liés, corps nettoyé relevé) ne peut plus lancer de pouvoir en attendant (envol, rêve, cachette…) : le jeu aurait ignoré sa mort ;
  - un corps nettoyé que quelqu'un relève quand même est retué une seconde fois si la première ne prend pas ;
  - un joueur recruté pendant la protection de l'Ange gardien est compté tout de suite : une mort au même moment ne termine plus la partie à tort ;
  - la fin de la protection de l'Ange gardien ne relance plus le test de fin de partie quand la partie est déjà en train de finir ;
  - après un retour au menu ou un changement de carte, le mod ne touche plus aux marques, lumières, sons et sirènes laissés par la partie précédente (risque de plantage) ;
  - un évènement qui cherche un objet sans données ne risque plus de faire planter le jeu ;
  - Aimantés demande moins de calculs ;
  - la préparation des sons, faite la première fois qu'un son est joué, est beaucoup plus rapide.
- **Tous les joueurs doivent passer à la 0.16.1** (le mod se met à jour tout seul au lancement du jeu) : une version d'avant la 0.16.0 ne voit pas les évènements.
- **Si ta version est plus ancienne que la 0.9.0,** elle ne sait pas se mettre à jour : installe la 0.16.1 une dernière fois à la main, jeu fermé, avec l'archive complète que l'hôte t'envoie. Les versions suivantes arriveront toutes seules.

## 0.16.0 (publiée avec la 0.16.1)

- **Douze nouveaux évènements aléatoires** remplacent les cinq de la 0.15.0, qui ne faisaient que copier des pouvoirs de rôles :
  - **Réunion d'urgence** : tout le monde est appelé en un lieu, chrono et machines arrêtés ; débat sous trêve, vote avec la touche de pouvoir, puis le désigné est fouillé et consigné. Son camp n'est jamais dit.
  - **La cassette du corbeau** : une cassette anonyme donne deux ou trois noms, dont au moins un dissident. Celui qui la ramasse l'écoute seul ; glissée dans une radio, elle parle à tous.
  - **Contrôle des armes** : annoncé 30 s à l'avance, un scan nomme à tous chaque porteur d'arme, main et sac.
  - **Panne générale** : machines bloquées, caméras noires, radios muettes, jusqu'à ce que deux joueurs appuient ensemble sur deux boîtiers d'alarme éloignés, ou 75 s au plus.
  - **Micro ouvert** : celui qui se tient au pupitre des caméras est entendu dans tout le vaisseau.
  - **Colis prioritaire** : un colis à livrer à une balise lointaine ; livré, le chrono gagne 2 min, sinon il en perd 1. Son porteur brille et bipe.
  - **Les morts savent** : seuls les morts voient la capsule de secours, et bipent là où ils flottent pour guider les vivants, ou les égarer. Trouvée : 2 min de plus au chrono.
  - **Patate chaude** : une bombe passe de joueur en joueur au contact et explose au bout d'un temps secret. Elle ne tue pas, sauf réglage.
  - **1, 2, 3, soleil !** : on bouge pendant la musique des radios, on se fige quand elle s'arrête ; qui bouge, frappe ou tire est épuisé.
  - **Fuite de gaz** : une fuite dans un secteur occupé, une explosion 30 s plus tard, puis un air qui épuise.
  - **Dernière navette** (désactivée par défaut : elle peut finir la partie) : dans les 3 dernières minutes, deux places à bord. Deux employés font gagner les employés, un dissident fait gagner les dissidents, deux dissidents quittent le vaisseau.
  - **Aimantés** : pendant 40 s, les joueurs trop proches se repoussent.
- Chaque évènement a son interrupteur dans le groupe ÉVÈNEMENTS et ses réglages dans son propre groupe (ÉV. RÉUNION, ÉV. CASSETTE…). La pause entre deux évènements compte depuis la fin du précédent.
- **Groupe TEST :** « Déclencher un évènement » lance n'importe lequel, même désactivé ; « ARRÊTER L'ÉVÈNEMENT » arrête celui qui tourne.
- **Nouveau réglage personnel** « Sons des évènements », dans MES RÉGLAGES. Ces sons sont provisoires.
- **Tous les joueurs doivent passer à la 0.16.0** : une version plus ancienne ne voit pas les évènements.

## 0.15.1 (publiée avec la 0.16.1)

- **Encyclopédie des rôles commune à tous :** les **flèches gauche et droite de l'ordinateur des tutoriels** (ses propres boutons, que chacun peut presser) changent de rôle, et tout le monde voit la même page sur le grand écran : on peut présenter les rôles devant tout le monde. Une vidéo en cours s'arrête (dans le jeu, ces flèches avançaient ou reculaient la vidéo de 10 secondes) ; les autres boutons de l'ordinateur relancent les vidéos comme avant. Les touches du mod ne tournent plus les pages. Il faut que l'hôte ait le mod.
- **Le texte tient sur le grand écran :** la taille de la police s'adapte à chaque page (elle était beaucoup trop grande, et la page coupée).

## 0.15.0 (publiée avec la 0.16.1)

- **Encyclopédie des rôles dans le lobby :** près de l'ordinateur des tutoriels ou de son grand écran, la touche de pouvoir affiche le rôle suivant et la touche « consommer » le précédent : nom, camp, activé ou non par l'hôte, et fonctionnement avec les réglages de l'hôte. Chacun feuillette de son côté ; les vidéos du jeu ne sont pas touchées.
- **Évènements aléatoires** (groupe ÉVÈNEMENTS de l'onglet LPROLES, actifs par défaut) : de temps en temps pendant une partie, une panne de radio (micros coupés), un grand échange (deux joueurs au hasard changent de place), des soins pour tous, les morts qui se montrent, ou une fuite d'informations (le nombre de dissidents en vie). Chacun se coupe ou se règle ; le groupe TEST peut en déclencher un.
- **Statistiques** dans l'onglet LPROLES, sous le récapitulatif : victoires, éliminations et survies de chaque joueur présent, ce soir et depuis le début, et victoires par rôle. L'hôte les garde dans `statistiques.txt`, que les mises à jour ne touchent pas. Ne comptent pas : les parties arrêtées, d'entraînement, jouées avec les aides d'essai, à moins de deux joueurs, ou avec le récapitulatif de fin de partie coupé.
- Le bâillon du Bâillonneur ne raccourcit plus un bâillon déjà en cours.

## 0.14.2 (publiée avec la 0.16.1)

- **Plus de bandeaux avec les rôles à la fin de la partie :** le retour au lobby les effaçait avant qu'on puisse les lire. Le récapitulatif de l'onglet LPROLES les remplace ; son réglage s'appelle maintenant « Récapitulatif de fin de partie » (groupe GÉNÉRAL).
- **Essai de la victoire du Bouffon :** un second clic pendant que la victoire est en cours n'affiche plus « TEST : IL FAUT ÊTRE LE BOUFFON ».

## 0.14.1 (publiée avec la 0.16.1)

- **Essai sans partenaire :** dans l'onglet LPROLES, groupe TEST, « Simuler la victoire du Bouffon » déclenche sa victoire comme si un employé l'avait tué : bandeau, puis écran de fin et récapitulatif. Il faut être le Bouffon (rôle forcé) dans une partie en cours.

## 0.14.0 (publiée avec la 0.16.1)

- **Ton rôle sur l'écran de début de partie :** sous « EMPLOYEE » ou « DISSIDENT », l'écran d'ouverture du jeu affiche le rôle du mod (« TU ES MÉDECIN »). Les bandeaux habituels suivent comme avant.
- **Écran de fin du Bouffon :** quand sa victoire termine la partie, l'écran de fin affiche « LE BOUFFON GAGNE » au lieu de « SESSION STOPPED ».
- **Récapitulatif de la dernière partie,** dans l'onglet LPROLES (menu Échap), pour tous, juste sous « TON RÔLE » : comment elle s'est terminée, le rôle, le camp et le sort de chaque joueur, puis qui a fait quoi à qui, minute par minute (morts et tueurs, recrutements, sauvetages, empoisonnements, vols, soins…). Il reste affiché dans le lobby jusqu'à la partie suivante, et suit le réglage « Révéler les rôles à la fin ».
- **Sous le capot :** le plus gros script est découpé (sons, Traqueur et Shérif, Médecin dans des fichiers à part), pour pouvoir encore ajouter des rôles.

## 0.13.1

- **Hypnose :** le son « Hypnose Proc » est pour l'hypnotisé, au moment où ses yeux se ferment ; le son de l'hypnose s'enchaîne par-dessous. L'Hypnotiseur retrouve le son de démarrage ordinaire.

## 0.13.0 (publiée avec la 0.13.1)

- **Dix nouveaux sons de rôles**, composés par une amie : le Clandestin qui entre dans sa bouche d'aération et en sort, la transformation du Métamorphe, l'hypnose (un son pour l'Hypnotiseur, un autre pour l'hypnotisé tant que ses yeux sont fermés), le nettoyage d'un corps, le recrutement (chez le recruté, au moment où il devient dissident), l'apparition du Revenant, le protégé de l'Ange gardien qui se relève, et la mort du Martyr (chez tous les joueurs, avec l'annonce de son tueur).
- **Entendus aussi par les joueurs proches :** Clandestin, Métamorphe, Nettoyeur, Revenant et protégé de l'Ange gardien, avec la même portée que l'envol de la Fée (jusqu'à 21 m).
- **Sons refaits :** l'envol de la Fée et l'échange de l'Échangeur.
- **Réglage personnel** « Sons des autres rôles », dans MES RÉGLAGES, pour les couper.

## 0.12.0 (publiée avec la 0.13.1)

- **Nouveau rôle, le Médecin** (employé par défaut) : il voit en permanence la vie de chaque joueur au-dessus de sa tête, et peut rendre toute sa vie au joueur qu'il vise (2 soins par partie).

## 0.11.5 (publiée avec la 0.13.1)

- **Bandeaux :** un message n'est plus coupé en laissant un « % » ou un mot seul sur le bandeau suivant. Les bandeaux trop longs sont raccourcis (antidote, bâillon, victoire du Bouffon, mise à jour, Revenant).
- **Voleur :** portée de 6 m par défaut (2,5 m avant).
- **Onglet LPROLES :** nouveau groupe RÔLE FORCÉ, un rôle par rangée : un clic suffit pour changer le rôle forcé de l'hôte.

## 0.11.4

- Vampire : sa vie en plus s'ajoute au nombre affiché sur la barre de vie (115 pour une vie pleine et 15 en réserve).

## 0.11.3 (publiée avec la 0.11.4)

- Empoisonneur : la ligne « Poison : mort dans … s - antidote : … raffiné » de la victime est raccourcie pour tenir sur une rangée de la tablette.

## 0.11.2 (publiée avec la 0.11.4)

- **Empoisonneur :** le poison dure 3 minutes ; la victime est prévenue quand il lui en reste 2 et apprend son antidote, l'échantillon raffiné d'une plante tirée au hasard, à boire. Sa page de rôle affiche le compte à rebours et la plante.

## 0.11.1 (publiée avec la 0.11.4)

- **Onglet LPROLES plus court pour l'hôte :** un seul groupe de réglages à la fois, choisi avec la rangée « Réglages affichés ». Dans l'ordre : MES RÉGLAGES, TEST, GÉNÉRAL, RÔLES ACTIFS, puis les rôles par ordre alphabétique.
- **RÔLES ACTIFS** réunit l'interrupteur OUI/NON de tous les rôles.
- « Rôle forcé pour l'hôte » liste les rôles par ordre alphabétique.

## 0.11.0 (publiée avec la 0.11.4)

Huit nouveaux rôles, chacun avec son groupe de réglages dans l'onglet LPROLES :

- **Empoisonneur** (dissident) : le joueur visé meurt 3 minutes plus tard, sans coup de personne. Prévenu quand il lui reste 2 minutes, il peut se sauver en buvant l'échantillon raffiné d'une plante tirée au hasard (durées réglables).
- **Bâillonneur** (dissident) : coupe le micro du joueur visé pendant 20 s.
- **Voleur** (les deux camps) : prend l'objet que tient un joueur à 2,5 m au plus.
- **Écho** (les deux camps) : revient là où il était 5 s plus tôt.
- **Amnésique** (neutre) : prend le rôle et le camp d'un mort, une fois pour toutes.
- **Bouffon** (neutre) : gagne seul s'il est tué par un employé ; sa victoire termine la partie.
- **Vampire** (dissident) : vampirise le cadavre d'un joueur qu'il a tué et gagne 10 PV de vie maximale, une fois par cadavre.
- **Loup-garou** (employé) : dévore un cadavre ; sa vie et son endurance se régénèrent 10 % plus vite, une fois par cadavre.

Le réglage « Rôle forcé pour l'hôte » propose ces huit rôles pour les essayer.

## 0.9.0

- Le mod **se met à jour tout seul** à chaque lancement du jeu : il télécharge la dernière version publiée ici, la vérifie et l'installe avant de se charger. Réglages, journal et sons personnels sont gardés.
- `mettre-a-jour.bat`, dans le dossier du mod, fait la même chose à la main (jeu fermé) et remet en état une installation abîmée.
- Nouveau réglage dans MES RÉGLAGES : « Mise à jour automatique au lancement » (OUI par défaut).
- Aucun changement dans le jeu lui-même par rapport à la 0.8.15.
- **Dernière installation à la main :** les versions précédentes n'ont pas ce mécanisme.

## Avant le dépôt GitHub

État des versions tel qu'il était tenu dans `docs/LISEZ-MOI-LPRoles.md` ; le détail de chaque choix est dans `docs/decisions-mod.md`.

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
