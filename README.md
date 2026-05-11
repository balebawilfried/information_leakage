# Recherche de leak d'information dans le code


L'objectif de ce script est de permettre la recherche de fuite de données dans le code. Un leak est une donnée qui a fuité dans le code notamment clé_API, Tokens, Adresse_IP, etc...

## Prérequis
Pour que le script fonctionne de manière optimale, on doit :
* Etre sur une distribution Linux ;
* Télécharger et installer `jsecret`, `curl`, `sort`, `mantra`.


## Exécution 
Après avoir sélectionné nos sous-domaines alive et extrait de ces derniers, des URI pointant vers des fichiers spéciaux (ex : .js). La suite c'est de rechercher dans ces fichiers des éléments que les developpeurs auraient pu laissés fuiter/oublier dans le code par manque d'inattention. 


```bash
def ma_fonction():
    print("Hello")
```
