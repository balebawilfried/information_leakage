# Recherche de leak d'information dans le code javascript


L'objectif de ce script est de permettre la recherche de fuite de données dans le code. Un __leak__ est une donnée qui a fuité dans le code notamment clé_API, Tokens, Adresse_IP, etc...

## Prérequis
Pour que le script fonctionne de manière optimale, on doit :
* Etre sur une distribution Linux ;
* Télécharger et installer `jsecret`, `curl`, `sort`, `mantra`.


## Exécution 
Après avoir sélectionné nos sous-domaines alive et extrait de ces derniers, des URI pointant vers des fichiers spéciaux (__.js__). La suite c'est de rechercher dans ces fichiers des éléments que les developpeurs auraient pu laisser fuiter/oublier dans le code par manque d'inattention. C'est justement l'objectif de ce script. Pour l'exécuter on pourra procéder de  plusieurs manière.   

1. Pour un Dossier
Si nous voulons faire cette recherche de leak sur tous les fichiers __.js__ se trouvant dans un repertoire/folder. Dans ce cas cas, nous allons procédé de la manière suivante :
```bash
    ./information_leakage.sh ./folder_js
```
2. Pour un fichier
Si nous voulons faire cette recherche de leak sur pour un fichier __.js__ spécifique. Dans ce cas cas, nous allons procédé de la manière suivante :

```bash
    ./information_leakage.sh ./file.js
```  

  
__NB :__ A la place du chemin *relatif*, nous pouvons aussi utiliser le chemin *absolu*.
