[ ] /!\ Remplacer flutter_blue par flutter_ble_lib

====== WIDGETS INDEPENDANTS ======

> BluetoothWaitAnim
    [ ] Widget plein écran d'attente/animation quand aucun board n'est détecté

> MenuWidget
    [ ] Barre à gauche, une couleur spécifique par choix, qui ne se cache pas complètement (icônes) ?
    [ ] Items :
        * Nouvelle partie > Partie en cours
        * Si hors ligne : options Stockfish
        * Si en ligne : options Lichess
        * Paramètres (dont Bluetooth)

> ColorPicker
    [x] BottomSheetDialog basique
    [ ] Sélection d'une couleur via un carré (morphing du carré couleur en Dialog)
    [ ] Animation lors de la sélection (remplissage du Dialog, puis morphing en carré couleur type ListTile)

> OpponentTurnWidget
    // Utile pour représenter à l'utilisateur la succession des états lors du tour adverse :
    //    coup envoyé, reflexion (online)/calcul (stockfish), coup joué
    [ ] https://pub.dev/packages/status_change
    [ ]    BottomPage mais sans dim l'écran
    [ ]    Ronds avec icônes à l'intérieur
    [ ]    Animation lors du passage d'un état à l'autre


====== PAGES = UI UTILISATEUR ======

> BluetoothPage     // Sélection de l'échiquier parmis les appareils détectés
    [ ] AlertDialog si BT off
    [ ] Scan avec FlutterBlue

> CustomizePage     // Personnalisation des couleurs/effets?
    [ ] ColorPicker

> StockfishSettingsPage     // Jeu hors ligne
    [ ] Niveau de difficulté

> LichessSettingsPage       // Jeu en ligne
    * Connexion/interaction lichess

> GamePage          // Vue de la partie actuelle
    [x] Vue echiquier
        [x] Pièces sur plateau
        [x] Jeu contre stockfish
        * Etat des cases :
            * IllegalMoves
            * LegalMoves
            * Check + Checkers
        * Fin de la partie
        * Couleurs telles que sur l'échiquier réel (si possible en temps réel)
    [ ] Horloge
    [ ] Joueur : pseudo, ELO, niveau stockfish, etc
    [ ] Options de jeu : abandonner/proposer draw (en ligne uniquement)/nouvelle partie

> SettingsPage      // Paramètres
    [ ] Connecting
        * Connect automatically to first/last board found

