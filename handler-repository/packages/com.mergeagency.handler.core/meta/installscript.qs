// installscript.qs
// Ce script est exécuté par le MaintenanceTool du Qt Installer Framework.

function Component()
{
    // Définition du comportement de nettoyage DANS la classe Component elle-même.
    // Cela corrige l'erreur "Cannot read property 'prototype' of undefined".
    
    // Fonction appelée après l'installation/mise à jour, une fois que les fichiers sont copiés
    this.cleanup = function() 
    {
        // 1. Récupère le répertoire d'installation de l'application
        var targetDir = installer.targetDir;
        
        // 2. Définit le nom complet du fichier drapeau
        var fileName = targetDir + "/UPDATE_APPLIED.flag";
        
        // 3. Crée le fichier sur le disque
        var file = new TextFile(fileName);
        
        // Écrit l'information de version pour le debug
        file.write("update_applied_v" + installer.version); 
        file.close();
        
        console.log("Fichier drapeau de mise à jour créé dans : " + fileName);
    };
    
    // Vous pouvez aussi utiliser this.installationFinished pour des actions après l'installation complète
}