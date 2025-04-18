# Travail de synthèse : Gestion d'épicerie

# Consignes

* Le travail est à réaliser individuellement
* Ce travail compte pour 20 % de la note finale et il fait partie de l'évaluation certificative
* La date de remise est le 26 mai 2025 à 23:13
* Le travail doit être remis par « commit » dans le projet Github Classroom, aucune autre méthode de remise ne sera acceptée
* Vous devez remettre un vidéo en utilisant Teams/Streams en partageant un lien permettant à l'enseignant de télécharger la vidéo.
* Tout retard dans la remise de ce travail entraînera une pénalité de 10% par jour de retard jusqu’à concurrence de 5 jours. Après cette date, la note de zéro sera attribuée au travail.

# Alternative

Vous trouverez ici la description d'un travail alternatif que vous pouvez effectuer comme travail final au lieu de celui décrit ici. Il est possible pour vous de proposer un travail différent pour le cours. Le document suivant indique les règles à suivre si vous désirez prendre cette approche: [Alternative](Alternative.md)

>[!warning] Si vous désirez faire une alternative au TP, vous devez la faire approuver par votre enseignant.

# Concept
Créer une application mobile Flutter de gestion de listes d'épicerie. Celle-ci doit permettre à plusieurs utilisateurs de :
- Gérer une liste globale d'articles d'épicerie.
- Créer des listes d'épicerie individuelles ou partagées (par groupe).
- Gérer les articles achetés ou manquants lors de l'épicerie.

Cette application permet à son utilisateur de créer des listes d'épicerie et de les gérer. Votre application permettra à votre utilisateur de maintenir une liste globale d'articles et de gérer une liste d'épicerie permettant de faire un suivi des articles achetés.

Votre application devra contenir les fonctionnalités spécifiées. Vous aurez la flexibilité de choisir les types d'interfaces et la structure que vous désirez tant que les fonctionnalités décrites soient présentes. L'interface doit être conviviale.
# Données et utilisateurs

Votre application doit supporter plusieurs utilisateurs. Il doit être possible pour un utilisateur n'ayant pas de compte de s'enregistrer sur votre page d'accueil pour créer un compte et ainsi avoir accès aux services de votre application.

Votre application doit permettre de gérer les données suivantes:

## Articles d'épicerie

La collection des articles d'épicerie est une liste globale partagée entre tous les utilisateurs et permet de simplifier la construction de la liste d'épicerie en utilisant les articles créés par tous les utilisateurs pour les mettre dans notre liste d'épicerie.

* Une liste d'articles d'épicerie qui est utilisée comme source pour créer une liste d'épicerie. 
* Tous les utilisateurs doivent pouvoir utiliser la liste globale pour y ajouter des articles ou pour construire une liste d'épicerie à partir de cette liste globale.
* Les articles d'épiceries doivent au minimum présenter les attributs suivants:
    * Nom de l'article
    * Utilisateur ayant ajouté l'article
    * Catégorie 

>[!note] La catégorie d'article permet de filtrer les articles lors de la création d'une liste d'épicerie

## Listes d'épicerie

Les listes d'épiceries ne doivent pas être globales, elles doivent être visibles uniquement pour l'utilisateur qu'il l'a créé, ou pour les utilisateurs faisant parti d'un même groupe que lui. Une épicerie contient une liste d'articles qui doivent être achetés pour l'épicerie. 

Votre structure doit contenir plusieurs listes d'épicerie permettant de maintenir un historique des épiceries passées. 

Une liste d'épicerie devrait contenir les informations suivantes:

* Date de l'épicerie (peut être nulle lorsque l'épicerie est planifiée, mais pas encore réalisée)
* Liste des articles à acheter pour l'épicerie
    * Cette liste doit avoir les attributs suivants
        * Indicateur d'ordre (permettant d'ordonner les articles de la liste)
        * Articles à acheter (référence sur la liste globale des articles d'épicerie)
        * Statut de l'article tel : En attente d'achat, acheté, pas trouvé. Ce statut permettra de gérer l'affichage de la liste lors de l'épicerie
        * Date/heure de l'achat de chaque article

## Épicerie courante

L'épicerie courante permet de contenir la prochaine épicerie. Elle possède la même structure que la liste d'épicerie indiquée plus haut. 

## Utilisateurs

Information sur vos utilisateurs. Permettant entre autres de définir des groupes ou autres informations.

## Autres

Il est possible d'autres éléments de données selon les besoins de votre application.

# Fonctionnalités

Voici une liste des fonctionnalités à mettre dans votre application. Ici les fonctionnalités peuvent ou non représenter une page dans votre application. Vous devez penser votre application pour permettre ces fonctionnalités avec une interface conviviale pour vos utilisateurs

## Groupe/Famille

* Vous devez avoir un concept de groupe où un utilisateur doit pouvoir créer un groupe et ajouter d'autres utilisateurs dans ce groupe.
    * Pour fin de sécurité, un utilisateur doit connaitre le courriel de l'autre utilisateur pour l'ajouter dans un groupe. 
* Un utilisateur peut faire parti de plusieurs groupe. Il doit pouvoir voir la liste des groupes dont il fait parti.
* Un utilisateur peut se retirer d'un groupe dont il fait parti.

>[!danger] Il ne doit pas être possible de récupérer la liste de tout les courriels des utilisateurs. Votre base de données doit protéger cette information. Par exemple, je ne dois pas être en mesure de voir la liste des utilisateurs existant sur votre application. Cependant, je dois être en mesure de créer un groupe en utilisant le courriel d'un utilisateur existant.

## Page d'accueil

Cette page permet à l'utilisateur de s'identifier. Si l'usager n'a pas de compte avec votre application, vous devez lui permettre de créer un compte à partir de cette page.

## Ajout articles

Il doit être possible pour votre utilisateur d'ajouter des articles dans la liste globale d'article. Ceci permettra à votre application de croitre avec une liste de plus en plus garnie d'article.

## Numérisation d'article

Pour ajouter des articles, vous devez offrir une fonction de numérisation qui permet d'utiliser la caméra pour scanner le code CUP. Le code CUP (UPC en anglais) est un code unique à chaque article d'épicerie en Amérique du nord. Lorsque votre application numérise un code, vous devez utiliser l'API du site  `world.openfoodfacts.org` pour récupérer les informations du produit via ce code, et l'ajouter automatiquement à la liste d'article globale.

**NOTE: Vous devez aussi gérer les scénarios où le code n'est pas trouvé dans la base de données de l'API en permettant à votre usager d'entrer les informations sur le produit**

## Liste d'épicerie

Votre utilisateur doit pouvoir voir les épiceries qui ont été complétées. Il doit entre autres pouvoir revoir ce qui fut acheté ou non durant l'épicerie.

## Planification : articles pour faire l'épiceries

Il doit être possible de structurer une épicerie. Cette fonction doit permettre de facilement ajouter des articles, et elle permet aussi d'ordonner la liste. Ici votre usager peut désirer mettre certains articles au haut pour correspondre à la séquence d'achat en magasin.

## Épicerie

Vous devez avoir une page permettant de faire l'épicerie. Durant cette opération, l'usager doit être en mesure d'indiquer les articles achetés. Si un article est acheté, il doit disparaitre de la liste (Il ne doit pas être retiré de la liste, car il doit être possible dans le futur de revoir la liste d'épicerie avec ce qui fut acheté, mais elle doit disparaitre de cette vue.). 

L'utilisateur doit aussi être en mesure de signaler que l'article ne fut pas trouvé pour ainsi retirer l'article de la vue courante.

## Liste d'articles globale

La liste d'article permet d'afficher tous les articles possibles. Cette liste devrait vous permettre d'offrir à votre utilisateur de faire la création d'une nouvelle épicerie avec une fonction permettant d'ajouter un élément de cette liste dans la liste d'épicerie courante.

Les articles contenant un code CUP/UPC doivent avoir une option pour afficher la vue détaillée sur l'article.

La liste d'article peut devenir très grande, vous devez prévoir une interface permettant de filtrer la liste par catégorie. 

## Vue détaillée d'un article

Lorsque l'application numérise un article ou bien que votre usager clique sur un article contenant un code CUP, vous devez offrir une page avec une vue détaillée de l'article. Il n'est pas requis de mettre toutes les informations disponibles sur l'API. 

Les éléments suivants devraient être présents (mais vous pouvez en ajouter si le cœur vous en dit) :
* Nom de l'article
* Catégories
* Image de l'article
* Information nutritive

Ce [lien](https://world.openfoodfacts.org/api/v2/search?code=066086092902) permet de récupérer un exemple d'information qui peut être récupérée par l'API d'Openfoodfacts.
# Requis à implémenter

Pour ce travail, vous devrez implémenter l'application demandée. Vous devez aussi :
- Créer un test unitaire, un test de Widget et un test d'intégration
- Utiliser principalement la librairie Providers pour faire la gestion d'état
- Faire le déploiement en mode test internes de votre application dans le Google Play Console, avec les deux enseignants comme testeurs. Courriels des enseignants :
	- tremblaydidier@gmail.com
	- vincentf26@gmail.com

## Test unitaire

Faire un test unitaire validant une méthode d'une de vos classes. Expliquer avec des commentaires dans votre test votre choix.

## Test Widget

Faire un test pour un Widget de votre choix.
## Test d'integration

Faire un test d'intégration, ce test doit faire les étapes suivantes :
- Ouvrir une session pour l'utilisateur "test@acme.com" mot de passe "20254321"
	- (Créez manuellement cet utilisateur d'abord)
- Crée une liste d'épicerie "testepicerie${date}"
- Ajouter un article dans la liste d'épicerie
- Sauvegarder la liste d'épicerie

## Déploiement en tests internes

Vous devez déployer votre application sur Google Play en mode tests internes, et mettre le lien pour installer votre application déployée dans un fichier "rapport.md". Pour cette application, assurez-vous que votre projet soit créer avec votre numéro de matricule tel que "gestionlist25252525" (ou 252525 représente votre matricule étudiant).

>[!hint] Ici pour vous faciliter la vie, créer votre projet dès le début avec le bon nom et ne pas oublier d'utiliser une organisation pour permettre votre déploiement.

>[!warning] Si vous n'avez pas créer de compte Playstore, fournir un courriel "gmail' à votre enseignant pour lui permettre de créer une application vous permettant de faire le déploiement.

# Matériel à remettre

* Code de l'application (en utilisant Github dans le répertoire TP-final)
* Fichier readme.md pour contenir les informations suivantes (à mettre dans le même répertoire):
    * Structure de vos bases de données
    * Règles implémentées pour protéger votre base de données Firestore (Contenu du tab) 
    * Lien d'installation de votre application
* Vidéo de 15 minutes où vous répondrez à l'entrevue de la grille de correction
	* Mettre le lien vers la vidéo dans le fichier readme.md
	* Recommandation : utilisez [Microsoft Stream](https://www.microsoft.com/en-ca/microsoft-365/microsoft-stream) pour facilement créer une vidéo partageable 

## Exemple de règles Firestore

![](reglesdb.png)


# Évaluation:

Le travail pratique sera évalué sur le respect des fonctionnalités, sur la qualité de l'application et sur la qualité de vos réponses à l'entrevue. 

## Entrevue

Vous devez produire un vidéo de 15 minutes dans lequel vous devez répondre à ces questions:

- Démontre la fonctionnalité de l'application où un utilisateur ajoute un élément dans la liste, crée une liste d'épicerie et fait les achats pour une épicerie
- Explique l'approche que tu as utilisée pour le design de l'interface (structure des pages, emplacement des éléments). Et explique pourquoi ces choix sont bons pour une application dans un contexte d'application mobile. Dans le vidéo, montre des exemples en utilisant.
- Explique une section de code où tu as eu une difficulté que tu as réussi à surmonter. Quelle était la difficulté, et comment as-tu trouvé la solution?
- Explique la structure de ton application (code) : quel providers as-tu utilisé, et comment ces données permettent de bien gérer l'état?
- Comment fonctionne le concept de groupe et les règles associées? Explique pourquoi ce concept protège les données.
- Maintenant que tu as complété votre travail, qu'est-ce que tu ferais différemment et pourquoi?

## Grille d'évaluation:

| Pondération | Fonctionnalité/Aspect                                                                                                                                                                                                                                                                                                             |
| ----------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 30          | Réponses au vidéo d'entrevue                                                                                                                                                                                                                                                                                                      |
| 10          | Les tests fonctionnent correctement                                                                                                                                                                                                                                                                                               |
| 10          | Le déploiement est fait et l'application fonctionne avec un icône bien implémenté                                                                                                                                                                                                                                                 |
| 2           | Gestions des utilisateurs : authentification et création d'utilisateurs                                                                                                                                                                                                                                                           |
| 2           | Il y a une liste d'articles qui est globale pour tous les utilisateurs                                                                                                                                                                                                                                                            |
| 2           | Un utilisateur peut voir les épiceries passées                                                                                                                                                                                                                                                                                    |
| 2           | Les utilisateurs faisant partie du même groupe partagent les épiceries ensemble                                                                                                                                                                                                                                                   |
| 2           | Il est possible de gérer une épicerie en y ajoutant des éléments                                                                                                                                                                                                                                                                  |
| 2           | Il est possible de changer l'ordre des articles dans la liste d'épicerie                                                                                                                                                                                                                                                          |
| 2           | Il est possible d'ajouter un article dans les listes manuellement                                                                                                                                                                                                                                                                 |
| 3           | Il est possible d'ajouter un article dans les listes avec une numérisation de code CUP                                                                                                                                                                                                                                            |
| 2           | Il y a une vue permettant de faire l'épicerie                                                                                                                                                                                                                                                                                     |
| 2           | Lors de l'épicerie, l'utilisateur peut marquer un article comme acheté                                                                                                                                                                                                                                                            |
| 2           | Lors de l'épicerie l'utilisateur peur marquer un article comme absent                                                                                                                                                                                                                                                             |
| 2           | L'utilisateur peut voir une vue détaillée d'un article                                                                                                                                                                                                                                                                            |
| 10          | Les bases de données ont des règles permettant de limiter l'accès aux utilisateurs.                                                                                                                                                                                                                                               |
| 2           | L'épicerie courante existe en mémoire et est accessible sans accès à l'internet                                                                                                                                                                                                                                                   |
| 2           | L'utilisateur peut filtrer la liste par catégorie                                                                                                                                                                                                                                                                                 |
| 15          | Qualité de l'interface : <br>- l'interface est bien adaptée pour un utilisateur d'application mobile<br>- l'application est attrayante visuellement<br>- l'application fonctionne en mode portrait et paysage<br>(Il n'est pas possible d'avoir tous les points pour cet élément si des fonctionnalités majeures sont manquantes) |
|             |                                                                                                                                                                                                                                                                                                                                   |

# Libraires

Les librairies suivantes peuvent être utilisées pour vous permettre de réaliser le travail. Bien entendu d'autres librairies pourront et devront être utilisées.

## Bar code scanner


| Librairie                                             | Status                                                     |
| ----------------------------------------------------- | ---------------------------------------------------------- |
| https://pub.dev/packages/barcode_scan2                | Fonctionne avec l'émulateur et aussi avec l'appareil       |
| https://pub.dev/packages/flutter_barcode_scanner_plus | Démarre mais pas de scan<br><br>Fonctionne avec l'appareil |
| https://pub.dev/packages/barcode_scanner              | Pas de code simple de base, scan QR mais pas pour UPCE     |
| https://pub.dev/packages/flutter_barcode_scanner      | Outdated pas compatible avec le nouveau graddle            |
| https://pub.dev/packages/scan                         | Outdated pas compatible avec le nouveau graddle            |
| https://pub.dev/packages/simple_barcode_scanner       | Ne démarre pas                                             |
|                                                       |                                                            |

## Exemple de query

### Récupération d'un nom de produit
https://world.openfoodfacts.org/api/v2/search?code=066086092902&fields=code,product_name

### Récupération de toutes les infos pour un code CUP
https://world.openfoodfacts.org/api/v2/search?code=066086092902

