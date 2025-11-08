// installscript.qs
// Ce script est exécuté par le MaintenanceTool du Qt Installer Framework.

function Component()
{
    // Fonction appelée après l'installation/mise à jour, une fois que les fichiers sont copiés
    installer.Component.prototype.cleanup = function()
    {
        // 1. Récupère le répertoire d'installation de l'application (ex: C:/Users/Moi/MonApp)
        var targetDir = installer.targetDir;
        
        // 2. Définit le nom complet du fichier drapeau
        var fileName = targetDir + "/UPDATE_APPLIED.flag";
        
        // 3. Crée le fichier sur le disque
        var file = new TextFile(fileName);
        
        // Optionnel : On peut écrire la version ou une information de statut
        file.write("update_applied_v" + installer.version); 
        file.close();
        
        console.log("Fichier drapeau de mise à jour créé dans : " + fileName);
    };
}