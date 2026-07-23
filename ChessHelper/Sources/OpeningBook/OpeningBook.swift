import Foundation

/// Comprehensive opening book with all major chess openings and defenses
public struct OpeningBook {
    
    // MARK: - Opening Database Structure
    public struct Opening {
        public let name: String
        public let eco: String
        public let moves: [String]
        public let category: OpeningCategory
        public let description: String
        public let popularity: Int // 1-100, how common this opening is
        public let isHypermodern: Bool
        public let isAggressive: Bool
        
        public init(name: String, eco: String, moves: [String], category: OpeningCategory,
                    description: String, popularity: Int = 50, isHypermodern: Bool = false,
                    isAggressive: Bool = false) {
            self.name = name
            self.eco = eco
            self.moves = moves
            self.category = category
            self.description = description
            self.popularity = popularity
            self.isHypermodern = isHypermodern
            self.isAggressive = isAggressive
        }
    }
    
    // MARK: - All Openings Database
    public static let allOpenings: [Opening] = [
        // ===== OPENING GAMES =====
        // Ruy Lopez family
        Opening(name: "Ruy Lopez (Spanish Game)", eco: "C60", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5"],
               category: .open, description: "The most classic chess opening. White attacks the e5 pawn while developing with bishop.",
               popularity: 95, isAggressive: true),
        Opening(name: "Berlin Defense", eco: "C65", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "Nf6"],
               category: .open, description: "Solid defense against Ruy Lopez, leads to endgame-like positions.",
               popularity: 70),
        Opening(name: "Morphy Defense", eco: "C60", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6"],
               category: .open, description: "The most popular response to Ruy Lopez.", popularity: 90),
        Opening(name: "Steinitz Defense", eco: "C62", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "d6"],
               category: .open, description: "Defensive setup, named after Wilhelm Steinitz.", popularity: 40),
        Opening(name: "Coenraad Defense", eco: "C63", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "f5"],
               category: .open, description: "Aggressive pawn sacrifice, also called the Schliemann.",
               popularity: 35, isAggressive: true),
        Opening(name: "Classical Defense", eco: "C64", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "Bc5"],
               category: .open, description: "Old way of defending Ruy Lopez.", popularity: 30),
        Opening(name: "Marshall Attack", eco: "C63", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7", "Re1", "b5", "Bb3", "O-O"],
               category: .open, description: "Dynamic attacking continuation with pawn sacrifice.", popularity: 50, isAggressive: true),
        Opening(name: "Chigorin Defense", eco: "C90", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7", "Re1", "b5", "Bb3", "d6"],
               category: .open, description: "Black keeps the knight on c6 protecting e5.", popularity: 25),
        
        // Italian Game
        Opening(name: "Italian Game (Giuoco Piano)", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5"],
               category: .open, description: "Classic opening, 'The Quiet Game'. Balanced play.", popularity: 80),
        Opening(name: "Two Knights Defense", eco: "C55", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Nf6"],
               category: .open, description: "Black attacks the e4 pawn immediately.", popularity: 75, isAggressive: true),
        Opening(name: "Traxler Attack", eco: "C57", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Nf6", "Ng5", "Bxf2"],
               category: .open, description: "Wild tactical continuation.", popularity: 40, isAggressive: true),
        Opening(name: "Evans Gambit", eco: "C51", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "b4"],
               category: .open, description: "Aggressive pawn sacrifice for rapid development.", popularity: 45, isAggressive: true),
        Opening(name: "Greco Gambit", eco: "C52", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "b4", "Bxb4", "c3", "Ba5"],
               category: .open, description: "Sharp continuation of Evans Gambit lines.", popularity: 30, isAggressive: true),
        Opening(name: "Italian Game 4.d3", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "d3"],
               category: .open, description: "Solid, positional approach.", popularity: 60),
        
        // Scotch Game
        Opening(name: "Scotch Game", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "d4"],
               category: .open, description: "Active central breakthrough by White.", popularity: 60),
        Opening(name: "Scotch Gambit", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "d4", "exd4", "Bc4"],
               category: .open, description: "White sacrifices pawn for activity.", popularity: 50, isAggressive: true),
        Opening(name: "Schmidt Gambit", eco: "C46", moves: ["e4", "e5", "Nf3", "Nc6", "d4", "exd4", "Nc3"],
               category: .open, description: "Aggressive piece development.", popularity: 35, isAggressive: true),
        
        // King's Gambit
        Opening(name: "King's Gambit", eco: "C33", moves: ["e4", "e5", "f4"],
               category: .open, description: "Classical aggressive opening, sacrifices f-pawn.", popularity: 55, isAggressive: true),
        Opening(name: "Fischer Defense", eco: "C33", moves: ["e4", "e5", "f4", "Qh4"],
               category: .open, description: "Sharp counter to King's Gambit.", popularity: 40, isAggressive: true),
        Opening(name: "King's Gambit Accepted", eco: "C33", moves: ["e4", "e5", "f4", "exf4"],
               category: .open, description: "White gets initiative for the pawn.", popularity: 55, isAggressive: true),
        Opening(name: "King's Knight Gambit", eco: "C34", moves: ["e4", "e5", "f4", "exf4", "Nf3"],
               category: .open, description: "Common continuation of King's Gambit.", popularity: 50, isAggressive: true),
        Opening(name: "高雅绅士开局", eco: "C37", moves: ["e4", "e5", "f4", "exf4", "Nf3", "g5"],
               category: .open, description: "Gambit Declined - Black tries to hold pawn.", popularity: 30, isAggressive: true),
        Opening(name: "Kieseritzky Gambit", eco: "C37", moves: ["e4", "e5", "f4", "exf4", "Nf3", "g5", "h4"],
               category: .open, description: "White attacks on kingside with pawn storm.", popularity: 45, isAggressive: true),
        Opening(name: "Linnee Gambit", eco: "C37", moves: ["e4", "e5", "f4", "exf4", "Nf3", "g5", "d4"],
               category: .open, description: "Modern treatment of King's Gambit.", popularity: 35, isAggressive: true),
        
        // Vienna Game
        Opening(name: "Vienna Game", eco: "C25", moves: ["e4", "e5", "Nc3"],
               category: .open, description: "Flexible opening preparing f4 or Bc4.", popularity: 45),
        Opening(name: "Vienna Gambit", eco: "C25", moves: ["e4", "e5", "Nc3", "Nf6", "f4"],
               category: .open, description: "Aggressive pawn sacrifice.", popularity: 40, isAggressive: true),
        Opening(name: "Fleissig Gambit", eco: "C27", moves: ["e4", "e5", "Nc3", "Nf6", "f4", "d6"],
               category: .open, description: "Dynamic play in Vienna Game.", popularity: 25, isAggressive: true),
        
        // Petroff Defense
        Opening(name: "Petroff Defense", eco: "C42", moves: ["e4", "e5", "Nf3", "Nf6"],
               category: .open, description: "Solid response, 'Russian Game'. Counterattacks e4.", popularity: 75, isAggressive: true),
        Opening(name: "Petrov Gambit", eco: "C43", moves: ["e4", "e5", "Nf3", "Nf6", "d4"],
               category: .open, description: "White accepts challenge in Petroff.", popularity: 35, isAggressive: true),
        
        // King's Pawn Openings
        Opening(name: "Center Game", eco: "C21", moves: ["e4", "e5", "d4"],
               category: .open, description: "Central pawn advance early.", popularity: 40, isAggressive: true),
        Opening(name: "Danish Gambit", eco: "C21", moves: ["e4", "e5", "d4", "exd4", "c3"],
               category: .open, description: "Double pawn sacrifice for rapid development.", popularity: 40, isAggressive: true),
        Opening(name: "Latvian Gambit", eco: "C40", moves: ["e4", "e5", "Nf3", "e4"],
               category: .open, description: "Dubious but sharp response to King's Pawn.", popularity: 30, isAggressive: true),
        Opening(name: "Damiano Defense", eco: "C40", moves: ["e4", "e5", "Nf3", "f6"],
               category: .open, description: "Blocking attempt, considered inferior.", popularity: 15, isAggressive: true),
        Opening(name: "Phi Defense", eco: "C40", moves: ["e4", "e5", "Qg4"],
               category: .open, description: "Aggressive but risky queen sortie.", popularity: 20, isAggressive: true),
        Opening(name: "3 Knights Game", eco: "C46", moves: ["e4", "e5", "Nf3", "Nc6", "Nc3"],
               category: .open, description: "Symmetric development.", popularity: 50),
        Opening(name: "4 Knights Game", eco: "C47", moves: ["e4", "e5", "Nf3", "Nc6", "Nc3", "Nf6"],
               category: .open, description: "Classical solid opening.", popularity: 55),
        Opening(name: "Spanish 4th Knight", eco: "C48", moves: ["e4", "e5", "Nf3", "Nc6", "Nc3", "Nf6", "Bb5"],
               category: .open, description: "Mix of Spanish and 4 Knights.", popularity: 45),
        Opening(name: "Rubinstein Variation", eco: "C48", moves: ["e4", "e5", "Nf3", "Nc6", "Nc3", "Nf6", "Bb5", "a6"],
               category: .open, description: "Popular Ruy Lopez line.", popularity: 70),
        
        // Ponziani
        Opening(name: "Ponziani Opening", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "c3"],
               category: .open, description: "Flexible pawn formation.", popularity: 35),
        Opening(name: "Fleming Gambit", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "c3", "f5"],
               category: .open, description: "Risky counter-gambit.", popularity: 15, isAggressive: true),
        
        // Other Openings
        Opening(name: "Bishop's Opening", eco: "C23", moves: ["e4", "e5", "Bc4"],
               category: .open, description: "Simple development, flexible.", popularity: 55),
        Opening(name: "Wiener Gambit", eco: "C25", moves: ["e4", "e5", "Bc4", "Nf6", "d4"],
               category: .open, description: "Attack on the 6th rank.", popularity: 30, isAggressive: true),
        Opening(name: "Franklin Gambit", eco: "C23", moves: ["e4", "e5", "Bc4", "f5"],
               category: .open, description: "Dubious gambit from Benjamin Franklin.", popularity: 10, isAggressive: true),
        Opening(name: "MacLeod Attack", eco: "C23", moves: ["e4", "e5", "Bc4", "Nf6", "Nf3"],
               category: .open, description: "Solid development scheme.", popularity: 25),
        
        // ===== SEMI-OPEN GAMES =====
        // Sicilian Defense
        Opening(name: "Sicilian Defense", eco: "B32", moves: ["e4", "c5"],
               category: .semiOpen, description: "Most popular response to 1.e4. Asymmetric play.", popularity: 98, isAggressive: true),
        Opening(name: "Sicilian Classical", eco: "B33", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6"],
               category: .semiOpen, description: "Traditional approach to Sicilian.", popularity: 70),
        Opening(name: "Sicilian Najdorf", eco: "B90", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "a6"],
               category: .semiOpen, description: "Most ambitious Sicilian. Complex play.", popularity: 90, isAggressive: true),
        Opening(name: "Sicilian Scheveningen", eco: "B80", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e6"],
               category: .semiOpen, description: "Solid setup with e6.", popularity: 65),
        Opening(name: "Sicilian Dragon", eco: "B70", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "g6"],
               category: .semiOpen, description: "Kingside fianchetto, sharp play.", popularity: 70, isAggressive: true, isHypermodern: true),
        Opening(name: "Sicilian Accelerated Dragon", eco: "B35", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "g6"],
               category: .semiOpen, description: "Dragon without ...d6 first.", popularity: 60, isHypermodern: true),
        Opening(name: "Sicilian English Attack", eco: "B80", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e6", "Be3"],
               category: .semiOpen, description: "Modern aggressive setup.", popularity: 75, isAggressive: true),
        Opening(name: "Sicilian Sveshnikov", eco: "B33", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e5"],
               category: .semiOpen, description: "Tactical complex with e5 wedge.", popularity: 80, isAggressive: true),
        Opening(name: "Sicilian Kalashnikov", eco: "B30", moves: ["e4", "c5", "Nf3", "Nc6"],
               category: .semiOpen, description: "Symmetric knight structure.", popularity: 50),
        Opening(name: "Sicilian Pelikan", eco: "B33", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e5"],
               category: .semiOpen, description: "Another name for Sveshnikov.", popularity: 70, isAggressive: true),
        Opening(name: "Sicilian Alapin", eco: "B22", moves: ["e4", "c5", "c3"],
               category: .semiOpen, description: "Popular solid system.", popularity: 85),
        Opening(name: "Sicilian Grand Prix", eco: "B21", moves: ["e4", "c5", "f4"],
               category: .semiOpen, description: "English approach with f4.", popularity: 55, isAggressive: true),
        Opening(name: "Sicilian Smith-Morra", eco: "B21", moves: ["e4", "c5", "d4", "cxd4", "c3"],
               category: .semiOpen, description: "Aggressive pawn sacrifice.", popularity: 50, isAggressive: true),
        Opening(name: "Sicilian Closed", eco: "B40", moves: ["e4", "c5", "Nc3"],
               category: .semiOpen, description: "Hyperspecific approach.", popularity: 40),
        
        // French Defense
        Opening(name: "French Defense", eco: "C00", moves: ["e4", "e6"],
               category: .semiOpen, description: "Solid, exchanging central control.", popularity: 85),
        Opening(name: "French Winawer", eco: "C15", moves: ["e4", "e6", "d4", "d5", "Nc3", "Bb4"],
               category: .semiOpen, description: "Sharp pawn sacrifice line.", popularity: 75, isAggressive: true),
        Opening(name: "French Tarrasch", eco: "C03", moves: ["e4", "e6", "d4", "d5"],
               category: .semiOpen, description: "Central exchange position.", popularity: 70),
        Opening(name: "French Exchange", eco: "C01", moves: ["e4", "e6", "d4", "d5", "exd5", "exd5"],
               category: .semiOpen, description: "Simple developing approach.", popularity: 50),
        Opening(name: "French Advance", eco: "C02", moves: ["e4", "e6", "d4", "d5", "e5"],
               category: .semiOpen, description: "White pushes pawns in center.", popularity: 55, isAggressive: true),
        Opening(name: "French Classical", eco: "C10", moves: ["e4", "e6", "d4", "d5", "Nc3"],
               category: .semiOpen, description: "Solid piece development.", popularity: 60),
        Opening(name: "French Burn Variation", eco: "C11", moves: ["e4", "e6", "d4", "d5", "Nc3", "Nf6"],
               category: .semiOpen, description: "Aggressive piece pressure.", popularity: 65, isAggressive: true),
        Opening(name: "French Chatar", eco: "C15", moves: ["e4", "e6", "d4", "d5", "Nc3", "Bb4", "Ne2"],
               category: .semiOpen, description: "Alternative to Winawer.", popularity: 40),
        
        // Caro-Kann Defense
        Opening(name: "Caro-Kann Defense", eco: "B10", moves: ["e4", "c6"],
               category: .semiOpen, description: "Solid, reliable defense.", popularity: 85),
        Opening(name: "Caro-Kann Classical", eco: "B18", moves: ["e4", "c6", "d4", "d5", "Nc3", "dxe4", "Nxe4", "Bf5"],
               category: .semiOpen, description: "Traditional developing system.", popularity: 70),
        Opening(name: "Caro-Kann Panov-Botvinnik", eco: "B13", moves: ["e4", "c6", "d4", "d5", "exd5", "cxd5"],
               category: .semiOpen, description: "White accepts isolated queen pawn.", popularity: 65),
        Opening(name: "Caro-Kann Exchange", eco: "B10", moves: ["e4", "c6", "d4", "d5", "exd5", "cxd5"],
               category: .semiOpen, description: "Simple equalizing line.", popularity: 50),
        Opening(name: "Caro-Kann Advance", eco: "B12", moves: ["e4", "c6", "d4", "d5", "e5"],
               category: .semiOpen, description: "White attacks on queenside.", popularity: 60, isAggressive: true),
        Opening(name: "Caro-Kann Fantasy", eco: "B13", moves: ["e4", "c6", "c4"],
               category: .semiOpen, description: "Reversed English setup.", popularity: 30),
        Opening(name: "Caro-Kann Two Knights", eco: "B19", moves: ["e4", "c6", "d4", "d5", "Nd2", "dxe4", "Nxe4", "Bf5", "Ng3", "Bg6", "h4", "h6", "Nf3", "Nd7"],
               category: .semiOpen, description: "Heavy piece maneuvering.", popularity: 50),
        
        // Pirc Defense
        Opening(name: "Pirc Defense", eco: "B07", moves: ["e4", "d6"],
               category: .semiOpen, description: "Hypermodern defense, invites attack.", popularity: 55, isHypermodern: true),
        Opening(name: "Pirc Austrian Attack", eco: "B07", moves: ["e4", "d6", "d4", "Nf6", "Nc3", "g6", "f4"],
               category: .semiOpen, description: "Aggressive pawn storm.", popularity: 55, isAggressive: true),
        Opening(name: "Pirc 150 Attack", eco: "B07", moves: ["e4", "d6", "d4", "Nf6", "Nc3", "c6"],
               category: .semiOpen, description: "English style setup.", popularity: 35),
        Opening(name: "Pirc Chinese Variation", eco: "B07", moves: ["e4", "d6", "d4", "Nf6", "Nc3", "c6", "f3"],
               category: .semiOpen, description: "Solid pawn center.", popularity: 30),
        
        // Alekhine Defense
        Opening(name: "Alekhine Defense", eco: "B02", moves: ["e4", "Nf6"],
               category: .semiOpen, description: "Hypermodern, attacks pawn immediately.", popularity: 50, isHypermodern: true, isAggressive: true),
        Opening(name: "Alekhine Four Pawns Attack", eco: "B05", moves: ["e4", "Nf6", "e5", "Nd5", "d4", "d6"],
               category: .semiOpen, description: "White accepts challenge.", popularity: 45, isAggressive: true),
        Opening(name: "Alekhine Two Pawns Attack", eco: "B02", moves: ["e4", "Nf6", "e5", "Nd5", "c4"],
               category: .semiOpen, description: "Sharper than Four Pawns.", popularity: 35, isAggressive: true),
        Opening(name: "Alekhine Exchange Variation", eco: "B03", moves: ["e4", "Nf6", "e5", "Nd5", "d4"],
               category: .semiOpen, description: "Central tension.", popularity: 40),
        
        // Scandinavian Defense
        Opening(name: "Scandinavian Defense", eco: "B01", moves: ["e4", "d5"],
               category: .semiOpen, description: "Black captures and retreats queen.", popularity: 50),
        Opening(name: "Scandinavian Icelandic Gambit", eco: "B01", moves: ["e4", "d5", "exd5", "Qxd5", "Nc3", "Qa5"],
               category: .semiOpen, description: "Queen sortie gambit.", popularity: 35, isAggressive: true),
        Opening(name: "Scandinavian Modern Variation", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6"],
               category: .semiOpen, description: "Black keeps material.", popularity: 45),
        Opening(name: "Scandinavian Portuguese Variation", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6", "Bb5"],
               category: .semiOpen, description: "Bishop development to b5.", popularity: 30),
        Opening(name: "Modern Scandinavian", eco: "B00", moves: ["e4", "d5"],
               category: .semiOpen, description: "Another name for Scandinavian.", popularity: 50),
        
        // Other Semi-Open
        Opening(name: "Owen Defense", eco: "B00", moves: ["e4", "b6"],
               category: .semiOpen, description: "Fianchetto from move 2.", popularity: 35, isHypermodern: true),
        Opening(name: "Nimzowitsch Defense", eco: "B00", moves: ["e4", "Nc6"],
               category: .semiOpen, description: "Unconventional knight move.", popularity: 30),
        Opening(name: "St. George Defense", eco: "B00", moves: ["e4", "a6"],
               category: .semiOpen, description: "Pawn and bishop setup.", popularity: 25),
        Opening(name: "Cornwall Defense", eco: "B00", moves: ["e4", "Nc6"],
               category: .semiOpen, description: "Another name for Nimzowitsch.", popularity: 30),
        Opening(name: "Gambit Mouse", eco: "B00", moves: ["e4", "b5"],
               category: .semiOpen, description: "Aggressive flank attack.", popularity: 10, isAggressive: true),
        
        // ===== CLOSED GAMES =====
        // Queen's Pawn Opening
        Opening(name: "English Opening", eco: "A10", moves: ["c4"],
               category: .closed, description: "Transposes to many systems.", popularity: 80),
        Opening(name: "English vs Sicilian", eco: "A13", moves: ["c4", "e5"],
               category: .closed, description: "English vs 1...e5.", popularity: 50),
        Opening(name: "English vs French", eco: "A40", moves: ["c4", "e6"],
               category: .closed, description: "English vs French structure.", popularity: 45),
        
        // London System
        Opening(name: "London System", eco: "A46", moves: ["d4", "Nf6", "Nf3", "e6", "Bf4"],
               category: .closed, description: "Solid universal system.", popularity: 85),
        Opening(name: "London with Bb5", eco: "A48", moves: ["d4", "Nf6", "Nf3", "g6", "Bf4", "Bg7", "e3"],
               category: .closed, description: "London vs King's Indian.", popularity: 55),
        Opening(name: "Torre Attack", eco: "A47", moves: ["d4", "Nf6", "Nf3", "e6", "Bg5"],
               category: .closed, description: "Torre's system.", popularity: 50),
        
        // Catalan Opening
        Opening(name: "Catalan Opening", eco: "E00", moves: ["d4", "Nf6", "c4", "e6"],
               category: .closed, description: "Solid with kingside fianchetto.", popularity: 70),
        Opening(name: "Catalan Accepted", eco: "E02", moves: ["d4", "Nf6", "c4", "e6", "g3", "d5", "Bg2", "dxc4"],
               category: .closed, description: "White accepts pawn.", popularity: 60),
        Opening(name: "Catalan Deferred", eco: "A07", moves: ["Nf3", "d5", "g3", "Nf6", "Bg2", "e6"],
               category: .closed, description: "Catalan without c4 yet.", popularity: 45),
        
        // Other Closed
        Opening(name: "Colle System", eco: "A46", moves: ["d4", "Nf6", "Nf3", "e6", "e3", "c5", "Bd3"],
               category: .closed, description: "Solid plan for White.", popularity: 50),
        Opening(name: "Trompowsky Attack", eco: "A45", moves: ["d4", "Nf6", "Bg5"],
               category: .semiClosed, description: "Hypermodern bishop placement.", popularity: 55, isHypermodern: true),
        Opening(name: "Ragozin Defense", eco: "D07", moves: ["d4", "d5", "c4", "Nc6"],
               category: .semiClosed, description: "Black challenges c4.", popularity: 50),
        
        // ===== SEMI-CLOSED GAMES =====
        // King's Indian Defense
        Opening(name: "King's Indian Defense", eco: "E60", moves: ["d4", "Nf6", "c4", "g6"],
               category: .semiClosed, description: "Dynamic counterattacking system.", popularity: 85, isHypermodern: true, isAggressive: true),
        Opening(name: "King's Indian Classical", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6"],
               category: .semiClosed, description: "Main line KID.", popularity: 75, isAggressive: true),
        Opening(name: "King's Indian Bayonet Attack", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "Be3", "d6", "Qd2", "Nc6", "h4"],
               category: .semiClosed, description: "Aggressive pawn storm.", popularity: 60, isAggressive: true),
        Opening(name: "King's Indian Fianchetto", eco: "E60", moves: ["d4", "Nf6", "c4", "g6", "Nf3", "Bg7", "g3"],
               category: .semiClosed, description: "Quiet fianchetto approach.", popularity: 55, isHypermodern: true),
        Opening(name: "King's Indian Samisch", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "f3"],
               category: .semiClosed, description: "White fianchettoes king bishop.", popularity: 65),
        Opening(name: "King's Indian Saemisch", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "f3", "O-O"],
               category: .semiClosed, description: "Another name for Samisch.", popularity: 65),
        Opening(name: "King's Indian Exchange Variation", eco: "E87", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be3", "O-O", "f3"],
               category: .semiClosed, description: "Trading pieces early.", popularity: 50),
        Opening(name: "King's Indian Geller Variation", eco: "E94", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3"],
               category: .semiClosed, description: "Solid classical approach.", popularity: 55),
        
        // Nimzo-Indian Defense
        Opening(name: "Nimzo-Indian Defense", eco: "E20", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4"],
               category: .semiClosed, description: "Classic hypermodern defense.", popularity: 90, isHypermodern: true),
        Opening(name: "Nimzo-Indian Classical", eco: "E32", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Qc2"],
               category: .semiClosed, description: "White avoids doubling.", popularity: 70),
        Opening(name: "Nimzo-Indian Rubinstein", eco: "E41", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "e3"],
               category: .semiClosed, description: "Solid move order.", popularity: 65),
        Opening(name: "Nimzo-Indian Leningrad", eco: "E51", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "e3", "d5"],
               category: .semiClosed, description: "Central occupation.", popularity: 55),
        Opening(name: "Nimzo-Indian Kasparod", eco: "E20", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "a3"],
               category: .semiClosed, description: "Modern move order.", popularity: 60),
        Opening(name: "Nimzo-Indian Sämisch", eco: "E24", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "a3"],
               category: .semiClosed, description: "Forcing line.", popularity: 60),
        
        // Queen's Indian
        Opening(name: "Queen's Indian Defense", eco: "E12", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6"],
               category: .semiClosed, description: "Flexible fianchetto system.", popularity: 75, isHypermodern: true),
        Opening(name: "Queen's Indian Petrosian", eco: "E13", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "Nc3", "Bb7", "e4"],
               category: .semiClosed, description: "Central expansion.", popularity: 60),
        Opening(name: "QID Fianchetto Variation", eco: "E60", moves: ["d4", "Nf6", "c4", "e6", "g3", "b6"],
               category: .semiClosed, description: "Gambit-style approach.", popularity: 55, isHypermodern: true),
        
        // Grunfeld
        Opening(name: "Grunfeld Defense", eco: "E60", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5"],
               category: .semiClosed, description: "Dynamic pawn challenge.", popularity: 90, isAggressive: true),
        Opening(name: "Grunfeld Exchange", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5"],
               category: .semiClosed, description: "Main line with exchanges.", popularity: 80),
        Opening(name: "Grunfeld Russian System", eco: "E91", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6"],
               category: .semiClosed, description: "Heavy piece play.", popularity: 65),
        Opening(name: "Grunfeld Fianchetto", eco: "E60", moves: ["d4", "Nf6", "c4", "g6", "Nf3", "Bg7", "g3"],
               category: .semiClosed, description: "Quiet development.", popularity: 50, isHypermodern: true),
        Opening(name: "Grunfeld 7.Bf4", eco: "E91", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "Be3"],
               category: .semiClosed, description: "Modern treatment.", popularity: 55),
        
        // Benoni
        Opening(name: "Benoni Defense", eco: "A56", moves: ["d4", "Nf6", "c4", "c5"],
               category: .semiClosed, description: "Dynamic hypermodern.", popularity: 60, isHypermodern: true),
        Opening(name: "Benko Gambit", eco: "A57", moves: ["d4", "Nf6", "c4", "c5", "d5", "b5"],
               category: .semiClosed, description: "Long-term pawn sacrifice.", popularity: 55, isAggressive: true),
        Opening(name: "Benoni Formation", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6"],
               category: .semiClosed, description: "Modern Benoni.", popularity: 50),
        Opening(name: "Benoni h3", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "h3"],
               category: .semiClosed, description: "Anti-Romero Variation.", popularity: 30),
        Opening(name: "Benoni g3", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "g3"],
               category: .semiClosed, description: "English Benoni.", popularity: 40),
        
        // Dutch Defense
        Opening(name: "Dutch Defense", eco: "A80", moves: ["d4", "f5"],
               category: .semiClosed, description: "Aggressive flank defense.", popularity: 50, isAggressive: true),
        Opening(name: "Dutch Leningrad", eco: "A80", moves: ["d4", "f5", "g3", "Nf6", "Bg2", "e6"],
               category: .semiClosed, description: "Fianchetto setup.", popularity: 50, isHypermodern: true),
        Opening(name: "Dutch Stonewall", eco: "A80", moves: ["d4", "f5", "e3", "Nf6", "c4", "d5"],
               category: .semiClosed, description: "Solid pawn structure.", popularity: 45),
        Opening(name: "Dutch Classical", eco: "A90", moves: ["d4", "f5", "c4", "e6", "Nc3", "Nf6", "Bg5"],
               category: .semiClosed, description: "Piece development.", popularity: 40),
        
        // Old Indian
        Opening(name: "Old Indian Defense", eco: "A53", moves: ["d4", "Nf6", "c4", "d6"],
               category: .semiClosed, description: "Czech Benoni-style.", popularity: 45),
        Opening(name: "Czech Benoni", eco: "A53", moves: ["d4", "Nf6", "c4", "c6"],
               category: .semiClosed, description: "Czech system.", popularity: 40),
        
        // ===== FLANK OPENINGS =====
        // English Opening variations
        Opening(name: "English Symmetrical", eco: "A30", moves: ["c4", "c5"],
               category: .flank, description: "Symmetrical English.", popularity: 70),
        Opening(name: "English vs Sicilian", eco: "A29", moves: ["c4", "e5", "Nc3", "Nc6", "Nf3", "Nf6"],
               category: .flank, description: "Four knights English.", popularity: 45),
        Opening(name: "English Reversed Sicilian", eco: "A20", moves: ["c4", "e5"],
               category: .flank, description: "White plays Sicilian.", popularity: 40),
        
        // Other Flank
        Opening(name: "Polish (Sokolsky) Opening", eco: "A00", moves: ["a4"],
               category: .flank, description: "Unconventional pawn move.", popularity: 25),
        Opening(name: "Saragossa Opening", eco: "A00", moves: ["c3"],
               category: .flank, description: "Waiting move.", popularity: 15),
        Opening(name: "Bongcloud Attack", eco: "A00", moves: ["e4", "e5", "Qh5"],
               category: .flank, description: "Meme opening, dubious.", popularity: 30, isAggressive: true),
        Opening(name: "Ware Opening", eco: "A00", moves: ["a4"],
               category: .flank, description: "Mild opening.", popularity: 15),
        Opening(name: "Mieses Opening", eco: "A00", moves: ["d3"],
               category: .flank, description: "Quiet setup.", popularity: 20),
        Opening(name: "Van Geet Opening", eco: "A00", moves: ["Nc3"],
               category: .flank, description: "Irregular knight move.", popularity: 15),
        Opening(name: "Dunnigan Defense", eco: "A00", moves: ["e4", "Nf6"],
               category: .flank, description: "Nimzowitsch-like.", popularity: 10),
        
        // ===== INDIAN SYSTEMS =====
        // Budapest Gambit
        Opening(name: "Budapest Gambit", eco: "A51", moves: ["d4", "Nf6", "c4", "e5"],
               category: .indian, description: "Aggressive pawn sacrifice.", popularity: 45, isAggressive: true),
        Opening(name: "Budapest Adler Variation", eco: "A51", moves: ["d4", "Nf6", "c4", "e5", "d5"],
               category: .indian, description: "Central push.", popularity: 35),
        Opening(name: "Budapest Fajarowicz", eco: "A51", moves: ["d4", "Nf6", "c4", "e5", "d5", "Na6"],
               category: .indian, description: "Knight development.", popularity: 30),
        
        // Other Indian Systems
        Opening(name: "Bogo-Indian Defense", eco: "E11", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "Bb4"],
               category: .indian, description: "Alternative to Nimzo.", popularity: 60),
        Opening(name: "Bogo-Indian Nimzowitsch Variation", eco: "E20", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Nf3", "b6"],
               category: .indian, description: "Nimzowitsch's line.", popularity: 40),
        
        // Modern Benoni
        Opening(name: "Modern Benoni", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6"],
               category: .indian, description: "Dynamic counter-chance.", popularity: 55, isHypermodern: true),
        Opening(name: "Modern Benoni Taimanov", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "Nc3", "a6"],
               category: .indian, description: "Taimanov's system.", popularity: 40),
        Opening(name: "Modern Benoni 6.e4", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "e4"],
               category: .indian, description: "Pawn center.", popularity: 35, isAggressive: true),
        
        // Others
        Opening(name: "Gambit Alekhine", eco: "B02", moves: ["e4", "Nf6", "e5", "Nd5", "c4"],
               category: .indian, description: "Two pawns attack.", popularity: 30, isAggressive: true),
        Opening(name: "Indian Game", eco: "A45", moves: ["d4", "Nf6", "Nf3", "g6"],
               category: .indian, description: "King's Indian setup.", popularity: 40, isHypermodern: true),
        Opening(name: "Golden Indian", eco: "E94", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3", "Na6"],
               category: .indian, description: "Hyperspecific.", popularity: 25),
        
        // ===== OTHER POPULAR OPENINGS =====
        // Queen's Gambit
        Opening(name: "Queen's Gambit", eco: "D06", moves: ["d4", "d5", "c4"],
               category: .closed, description: "Classic opening, offers pawn.", popularity: 90),
        Opening(name: "Queen's Gambit Accepted", eco: "D20", moves: ["d4", "d5", "c4", "dxc4"],
               category: .closed, description: "Black takes pawn.", popularity: 80),
        Opening(name: "Queen's Gambit Declined", eco: "D50", moves: ["d4", "d5", "c4", "e6"],
               category: .closed, description: "Black maintains pawn.", popularity: 85),
        Opening(name: "QGD Orthodox", eco: "D04", moves: ["d4", "d5", "c4", "Nf6", "Nf3", "Bf5"],
               category: .closed, description: "Traditional QGD.", popularity: 70),
        Opening(name: "QGD Semi-Tarrasch", eco: "D43", moves: ["d4", "d5", "c4", "e6", "Nf3", "Nf6", "Nc3", "c6"],
               category: .closed, description: "Modern treatment.", popularity: 75),
        Opening(name: "QGD Tarrasch Defense", eco: "D30", moves: ["d4", "d5", "c4", "e6", "Nf3", "c5"],
               category: .closed, description: "Counterstrike with c5.", popularity: 60, isAggressive: true),
        Opening(name: "QGD Exchange Variation", eco: "D35", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "cxd5", "exd5"],
               category: .closed, description: "Simplified positions.", popularity: 65),
        Opening(name: "QGD Cambridge Springs", eco: "D52", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Bg5", "Nbd7"],
               category: .closed, description: "Complex strategic play.", popularity: 55),
        Opening(name: "QGD Marshall Gambit", eco: "D06", moves: ["d4", "d5", "c4", "e6", "Nc3", "a6"],
               category: .closed, description: "Anti-Tarrasch.", popularity: 40),
        Opening(name: "QGD Lasker Variation", eco: "D19", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Nf3", "Bb4", "Bg5", "dxc4"],
               category: .closed, description: "Lasker's defensive system.", popularity: 45),
        Opening(name: "Slav Defense", eco: "D11", moves: ["d4", "d5", "c4", "c6"],
               category: .closed, description: "Solid queen pawn opening.", popularity: 80),
        Opening(name: "Slav Exchange", eco: "D14", moves: ["d4", "d5", "c4", "c6", "cxd5", "cxd5"],
               category: .closed, description: "Symmetric exchange.", popularity: 55),
        Opening(name: "Slav Botvinnik", eco: "D15", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "dxc4"],
               category: .closed, description: "Botvinnik's system.", popularity: 50),
        Opening(name: "Chigorin Defense", eco: "D07", moves: ["d4", "d5", "Nc3", "Nc6"],
               category: .semiClosed, description: "Active knight play.", popularity: 40),
        Opening(name: "Semi-Slav Defense", eco: "D43", moves: ["d4", "d5", "c4", "c6", "Nf3", "Nf6"],
               category: .closed, description: "Hybrid of Slav and QGD.", popularity: 80),
        Opening(name: "Anti-Meran Gambit", eco: "D47", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "e3", "Nbd7", "Bd3", "dc4", "e4"],
               category: .closed, description: "Aggressive Meran.", popularity: 50, isAggressive: true),
        Opening(name: "Noteboom Gambit", eco: "D35", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Nf3", "c5", "cxd5", "exd5"],
               category: .closed, description: "Pawn sacrifice in QGD.", popularity: 45, isAggressive: true),
        
        // Torre Attack
        Opening(name: "Torre Attack", eco: "A48", moves: ["d4", "Nf6", "Nf3", "g6", "Bg5"],
               category: .semiClosed, description: "Torre's setup.", popularity: 50),
        Opening(name: "Torre Attack with e3", eco: "A48", moves: ["d4", "Nf6", "Nf3", "g6", "Bg5", "Bg7", "e3"],
               category: .semiClosed, description: "Solid development.", popularity: 45),
        
        // Other Systems
        Opening(name: "Blackmar-Diemer Gambit", eco: "C00", moves: ["d4", "d5", "e4", "xe4", "Nc3", "Nf6"],
               category: .semiOpen, description: "Aggressive pawn sacrifice.", popularity: 45, isAggressive: true),
        Opening(name: "London vs Indian", eco: "A45", moves: ["d4", "Nf6", "Nf3", "e6", "Bf4"],
               category: .closed, description: "London vs Indian structures.", popularity: 50),
        Opening(name: "Triveni Gambit", eco: "A45", moves: ["d4", "Nf6", "Nc3", "e5"],
               category: .semiClosed, description: "Irregular gambit.", popularity: 15, isAggressive: true),
        
        // Rare/Trappy Openings
        Opening(name: "Englund Gambit", eco: "A40", moves: ["d4", "e5"],
               category: .semiClosed, description: "Dubious pawn sacrifice.", popularity: 20, isAggressive: true),
        Opening(name: "Orbis Gambit", eco: "B00", moves: ["e4", "Nc6", "f4"],
               category: .semiOpen, description: "Gambit vs Nimzowitsch.", popularity: 10, isAggressive: true),
        Opening(name: "Gambit Ware", eco: "A00", moves: ["a4", "e5"],
               category: .flank, description: "Irregular opening.", popularity: 5),
        Opening(name: "Malmö Defense", eco: "B00", moves: ["e4", "Nc6", "d4"],
               category: .semiOpen, description: "Counter to Nimzowitsch.", popularity: 10),
        Opening(name: "Fried Fox Defense", eco: "C40", moves: ["e4", "e5", "Nf3", "Qh4", "Nxe5"],
               category: .open, description: "Gambit after 1...e5.", popularity: 15, isAggressive: true),
        
        // Modern/Complex Opening
        Opening(name: "Nimzo-Larsen Attack", eco: "A01", moves: ["b3"],
               category: .flank, description: "Modern fianchetto.", popularity: 30, isHypermodern: true),
        Opening(name: "Larsen Opening", eco: "A01", moves: ["b3"],
               category: .flank, description: "Bent Larsen's creation.", popularity: 30, isHypermodern: true),
        Opening(name: "Czech Benoni 1...b6", eco: "A57", moves: ["d4", "Nf6", "c4", "c5", "d5", "b5"],
               category: .semiClosed, description: "Benko setup.", popularity: 40),
        
        // Chess960 / Fischer Random
        Opening(name: "Fischer Random Setup", eco: "000", moves: [],
               category: .other, description: "Chess960 starting position.", popularity: 20),
        
        // ===== ADDITIONAL MAJOR OPENINGS =====
        // King's English
        Opening(name: "King's English", eco: "A20", moves: ["c4", "e5"],
               category: .flank, description: "English vs 1...e5.", popularity: 50),
        Opening(name: "King's English Reversed Sicilian", eco: "A20", moves: ["c4", "e5", "Nc3"],
               category: .flank, description: "Like 1.e4 e5 2.Nc3.", popularity: 35),
        
        // Giuoco Piano family
        Opening(name: "Giuoco Piano", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5"],
               category: .open, description: "Quiet game - classic.", popularity: 80),
        Opening(name: "Giuoco Pianissimo", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "Nc3"],
               category: .open, description: "Quiet Italian with knights.", popularity: 55),
        Opening(name: "Pratt Gambit", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "b4"],
               category: .open, description: "Minor gambit.", popularity: 15, isAggressive: true),
        
        // Elephant Gambit
        Opening(name: "Elephant Gambit", eco: "C40", moves: ["e4", "e5", "Nf3", "d5"],
               category: .open, description: "Pawn offer in 3 knights.", popularity: 25, isAggressive: true),
        Opening(name: "Elephant Accepted", eco: "C40", moves: ["e4", "e5", "Nf3", "d5", "exd5"],
               category: .open, description: "Taking the pawn.", popularity: 25),
        
        // Other Defensive Systems
        Opening(name: "Trompowsky", eco: "A45", moves: ["d4", "Nf6", "Bg5"],
               category: .semiClosed, description: "Hypermodern bishop.", popularity: 55, isHypermodern: true),
        Opening(name: "Trompowsky Ragozin", eco: "A45", moves: ["d4", "Nf6", "Bg5", "e6"],
               category: .semiClosed, description: "Trompowsky vs QGD.", popularity: 35),
        Opening(name: "London System Universal", eco: "A46", moves: ["d4", "Nf6", "Nf3", "e6", "Bf4"],
               category: .closed, description: "Universal London.", popularity: 70),
        
        // Neo-Archaeologists
        Opening(name: "Neo-Archidame", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "d3"],
               category: .open, description: "Positional approach.", popularity: 35),
        Opening(name: "Bongcloud", eco: "A00", moves: ["e4", "e5", "Ke2"],
               category: .open, description: "Ridm opening.", popularity: 35),
        Opening(name: "Optimus Gambit", eco: "B00", moves: ["e4", "Nc6", "Nf3"],
               category: .semiOpen, description: "vs Nimzowitsch.", popularity: 20),
        
        // ===== ADDITIONAL DEFENSES =====
        Opening(name: "Philidor Defense", eco: "C41", moves: ["e4", "e5", "Nf3", "d6"],
               category: .open, description: "Solid but passive.", popularity: 50),
        Opening(name: "Philidor Hanstein", eco: "C41", moves: ["e4", "e5", "Nf3", "d6", "d4", "c6"],
               category: .open, description: "Hanstein Variation.", popularity: 30),
        
        Opening(name: "Basman Gambit", eco: "C20", moves: ["e4", "e5", "Qh5", "Nf6", "Qf5"],
               category: .open, description: "Dubious queen moves.", popularity: 10, isAggressive: true),
        
        Opening(name: "Miller Defense", eco: "B00", moves: ["e4", "h5"],
               category: .semiOpen, description: "Anti-standard.", popularity: 10),
        
        Opening(name: "Fred Defense", eco: "B00", moves: ["e4", "f5"],
               category: .semiOpen, description: "Anti-1.e4.", popularity: 15, isAggressive: true),
        
        // ===== MORE COMPLEX LINES =====
        Opening(name: "King's Indian Attack", eco: "A45", moves: ["Nf3", "d5", "g3", "Nf6", "Bg2", "e6", "O-O", "Be7", "c4", "O-O"],
               category: .closed, description: "White's universal system.", popularity: 65),
        Opening(name: "KIA vs French", eco: "A46", moves: ["Nf3", "e6", "g3", "d5", "Bg2", "Nf6", "O-O", "Be7"],
               category: .closed, description: "KIA vs French.", popularity: 40),
        
        // Sicilian Systems
        Opening(name: "Sicilian 2.Nc3", eco: "B28", moves: ["e4", "c5", "Nc3"],
               category: .semiOpen, description: "Closed Sicilian.", popularity: 50),
        Opening(name: "Sicilian 2.Nf3 then Nc3", eco: "B30", moves: ["e4", "c5", "Nf3", "Nc6"],
               category: .semiOpen, description: "Rossolimo preparation.", popularity: 60),
        Opening(name: "Sicilian Rossolimo", eco: "B30", moves: ["e4", "c5", "Nf3", "Nc6", "Bb5"],
               category: .semiOpen, description: "Popular anti-Sicilian.", popularity: 75),
        Opening(name: "Sicilian Rossolimo with g3", eco: "B30", moves: ["e4", "c5", "Nf3", "Nc6", "Bb5", "g6"],
               category: .semiOpen, description: "Rossolimo vs Dragon.", popularity: 55),
        
        // Alapin Family
        Opening(name: "Alapin 2...d5", eco: "B22", moves: ["e4", "c5", "c3", "d5"],
               category: .semiOpen, description: "Central counter.", popularity: 60),
        Opening(name: "Alapin 2...Nf6", eco: "B22", moves: ["e4", "c5", "c3", "Nf6"],
               category: .semiOpen, description: "Alapin vs Petrov.", popularity: 50),
        Opening(name: "Alapin c3d4", eco: "B22", moves: ["e4", "c5", "c3", "d5", "exd5", "Qxd5"],
               category: .semiOpen, description: "Open Alapin.", popularity: 55),
        
        // Kan Sicilian
        Opening(name: "Sicilian Kan", eco: "B40", moves: ["e4", "c5", "Nf3", "e6"],
               category: .semiOpen, description: "Flexible system.", popularity: 70),
        Opening(name: "Kan with Bb4", eco: "B40", moves: ["e4", "c5", "Nf3", "e6", "d4", "cxd4", "Nxd4", "Nf6"],
               category: .semiOpen, description: "Alternative Kan.", popularity: 50),
        
        // Taimanov Sicilian  
        Opening(name: "Sicilian Taimanov", eco: "B44", moves: ["e4", "c5", "Nf3", "e6", "d4", "cxd4", "Nxd4", "Nc6"],
               category: .semiOpen, description: "Flexible with Nc6.", popularity: 65),
        Opening(name: "Sicilian Qd3 Systems", eco: "B51", moves: ["e4", "c5", "Nf3", "d6", "Bc4"],
               category: .semiOpen, description: "Moscow System.", popularity: 50),
        Opening(name: "Moscow Gambit", eco: "B51", moves: ["e4", "c5", "Nf3", "d6", "Bb5"],
               category: .semiOpen, description: "Gambit line.", popularity: 55, isAggressive: true),
        
        // French Systems
        Opening(name: "French Steinitz", eco: "C10", moves: ["e4", "e6", "d4", "d5", "Nc3"],
               category: .semiOpen, description: "Steinitz Variation.", popularity: 55),
        Opening(name: "French Fort Knox", eco: "C00", moves: ["e4", "e6", "a3"],
               category: .semiOpen, description: "Weird waiting move.", popularity: 15),
        Opening(name: "French Wing Gambit", eco: "C00", moves: ["e4", "e6", "b4"],
               category: .semiOpen, description: "Gambit pawn.", popularity: 20, isAggressive: true),
        
        // Caro-Kann Systems
        Opening(name: "Caro-Kann Fantasy", eco: "B12", moves: ["e4", "c6", "c4"],
               category: .semiOpen, description: "English Setup.", popularity: 35),
        Opening(name: "Caro-Kann Short", eco: "B10", moves: ["e4", "c6", "c4"],
               category: .semiOpen, description: "English vs Caro.", popularity: 35),
        
        // Scandinavian Complex
        Opening(name: "Scandinavian 3.Bb5", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6", "Bb5"],
               category: .semiOpen, description: "Main line.", popularity: 45),
        Opening(name: "Scandinavian 3.Nc3", eco: "B01", moves: ["e4", "d5", "exd5", "Qxd5", "Nc3"],
               category: .semiOpen, description: "Queen capture.", popularity: 40),
        Opening(name: "Scandinavian 3.Nf3", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6"],
               category: .semiOpen, description: "Knight development.", popularity: 45),
        
        // Pirc/Modern Systems
        Opening(name: "Modern Defense", eco: "B06", moves: ["e4", "g6"],
               category: .semiOpen, description: "Modern Defense.", popularity: 50, isHypermodern: true),
        Opening(name: "Modern 150 Attack", eco: "B06", moves: ["e4", "g6", "d4", "Bg7", "Nc3", "d6"],
               category: .semiOpen, description: "Modern vs Pirc.", popularity: 35),
        Opening(name: "Robatsch Defense", eco: "B06", moves: ["e4", "g6"],
               category: .semiOpen, description: "Another name for Modern.", popularity: 50, isHypermodern: true),
        
        // Alekhine Lines
        Opening(name: "Alekhine 4.Bd3", eco: "B04", moves: ["e4", "Nf6", "e5", "Nd5", "d4", "d6", "Bd3"],
               category: .semiOpen, description: "Bishop development.", popularity: 40),
        Opening(name: "Alekhine 4.Nf3", eco: "B03", moves: ["e4", "Nf6", "e5", "Nd5", "d4", "d6", "Nf3"],
               category: .semiOpen, description: "Knight development.", popularity: 45),
        
        // ===== ADDITIONAL QUEEN PAWN SYSTEMS =====
        Opening(name: "d4 d5 Nc3 (Veresov)", eco: "A40", moves: ["d4", "d5", "Nc3", "Nf6", "Bg5"],
               category: .semiClosed, description: "Veresov Opening.", popularity: 45),
        Opening(name: "Barry Attack", eco: "A45", moves: ["d4", "Nf6", "Nc3", "d5", "e4"],
               category: .semiClosed, description: "1.d4 Nf6 Nc3 d5 e4.", popularity: 35, isAggressive: true),
        Opening(name: "Dunnett Gambit", eco: "A45", moves: ["d4", "Nf6", "Nc3", "d5", "e4", "Nxe4"],
               category: .semiClosed, description: "Gambit pawn.", popularity: 25, isAggressive: true),
        
        // Old Indian
        Opening(name: "Old Indian Czech Benoni", eco: "A53", moves: ["d4", "Nf6", "c4", "d6", "Nc3", "c5"],
               category: .semiClosed, description: "Czech Benoni.", popularity: 35),
        Opening(name: "Czech Benoni 1...c6", eco: "A53", moves: ["d4", "Nf6", "c4", "c6"],
               category: .semiClosed, description: "Czech system.", popularity: 40),
        
        // Trompowsky / London Hybrid
        Opening(name: "Torre Attack 1.d4 Nf6 Bg5", eco: "A45", moves: ["d4", "Nf6", "Bg5"],
               category: .semiClosed, description: "Torre move order.", popularity: 55, isHypermodern: true),
        Opening(name: "Torre 5.e3", eco: "A45", moves: ["d4", "Nf6", "Bg5", "e6", "e3", "Be7"],
               category: .semiClosed, description: "Torre with e3.", popularity: 40),
        Opening(name: "Torre 5.h3", eco: "A45", moves: ["d4", "Nf6", "Bg5", "e6", "h3"],
               category: .semiClosed, description: "Torre with h3.", popularity: 35),
        
        // ===== FLANK SYSTEMS CONTINUED =====
        Opening(name: "d4 b3 (Larsen)", eco: "A01", moves: ["d4", "b3"],
               category: .flank, description: "Larsen's setup.", popularity: 30, isHypermodern: true),
        Opening(name: "d4 g3 (Anglo-Indian)", eco: "A15", moves: ["d4", "Nf6", "c4", "g6"],
               category: .flank, description: "Anglo-Indian.", popularity: 45, isHypermodern: true),
        Opening(name: "Anglo-Indian vs QGD", eco: "A15", moves: ["Nf3", "Nf6", "c4", "e6"],
               category: .flank, description: "Anglo vs French.", popularity: 35),
        
        // ===== MISCELLANEOUS =====
        Opening(name: "Basque Gambit", eco: "C20", moves: ["e4", "e5", "d4", "Nc6"],
               category: .open, description: "Aggressive.", popularity: 20, isAggressive: true),
        Opening(name: "Center Game Counter", eco: "C20", moves: ["e4", "e5", "d4", "exd4", "c3", "d5"],
               category: .open, description: "Black counter.", popularity: 25),
        Opening(name: "Carr's Defense", eco: "C20", moves: ["e4", "e5", "Nf3", "Nc6", "O-O", "Nf6"],
               category: .open, description: "Logical development.", popularity: 30),
        Opening(name: "K不要防守", eco: "C20", moves: ["e4", "e5", "Qf3"],
               category: .open, description: "Dubious queen move.", popularity: 10),
        
        // Additional QGD Lines
        Opening(name: "QGD Capablanc-Whitehead", eco: "D06", moves: ["d4", "d5", "c4", "Nc6"],
               category: .closed, description: "Black plays early Nc6.", popularity: 25),
        Opening(name: "QGD Baltic Defense", eco: "D00", moves: ["d4", "d5", "Bf4"],
               category: .semiClosed, description: "Bishop development.", popularity: 30),
        Opening(name: "QGD Blackmar-Diemer", eco: "D00", moves: ["d4", "d5", "e4"],
               category: .semiClosed, description: "Pawn center.", popularity: 40, isAggressive: true),
        
        // Semi-Slav / Anti-Meran
        Opening(name: "Semi-Slav 6.Bf4", eco: "D43", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "Bf4"],
               category: .closed, description: "Anti-Meran.", popularity: 50),
        Opening(name: "Semi-Slav Meran", eco: "D47", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "e3", "Nbd7", "Bd3", "dc4"],
               category: .closed, description: "Main line Meran.", popularity: 55),
        Opening(name: "Semi-Slav Botvinnik", eco: "D31", moves: ["d4", "d5", "c4", "e6", "Nc3", "c6"],
               category: .closed, description: "Botvinnik Variation.", popularity: 50),
        Opening(name: "Semi-Slav 6...a6", eco: "D15", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "a6"],
               category: .closed, description: "Averbakh Variation.", popularity: 45),
        Opening(name: "Semi-Slav 6...dxc4", eco: "D35", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "dxc4"],
               category: .closed, description: "QGA-style.", popularity: 40),
        
        // Nimzo / Bogo Lines
        Opening(name: "Nimzo 4.Bg5", eco: "E21", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Bg5"],
               category: .semiClosed, description: "Torre's move.", popularity: 50),
        Opening(name: "Nimzo 4.Qc2", eco: "E32", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Qc2"],
               category: .semiClosed, description: "Avoiding doubling.", popularity: 65),
        Opening(name: "Nimzo 4.e3", eco: "E41", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "e3"],
               category: .semiClosed, description: "Classical Nimzo.", popularity: 60),
        Opening(name: "Nimzo 4.Bf4", eco: "E30", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Bf4"],
               category: .semiClosed, description: "London Nimzo.", popularity: 40),
        
        // QID Lines
        Opening(name: "QID 4.g3", eco: "E12", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "g3"],
               category: .semiClosed, description: "Fianchetto QID.", popularity: 55, isHypermodern: true),
        Opening(name: "QID 4.Nc3", eco: "E13", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "Nc3"],
               category: .semiClosed, description: "Piece development.", popularity: 50),
        Opening(name: "QID 4.Bf4", eco: "E12", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "Bf4"],
               category: .semiClosed, description: "London QID.", popularity: 45),
        
        // King's Indian Lines
        Opening(name: "KID Fianchetto with g3", eco: "E60", moves: ["d4", "Nf6", "c4", "g6", "g3", "Bg7", "Bg2", "O-O"],
               category: .semiClosed, description: "Pure fianchetto.", popularity: 50, isHypermodern: true),
        Opening(name: "KID Classical with e4", eco: "E97", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Nf3", "O-O", "Be2", "e5"],
               category: .semiClosed, description: "Classical KID.", popularity: 60),
        Opening(name: "KID Averbakh", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3", "e5"],
               category: .semiClosed, description: "Averbakh Variation.", popularity: 55),
        Opening(name: "KID 7...Na6 (Smyslov)", eco: "E94", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3", "Na6"],
               category: .semiClosed, description: "Smyslov Variation.", popularity: 40),
        Opening(name: "KID 7...Nc6 (Fischer)", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3", "Nc6"],
               category: .semiClosed, description: "Fischer's Variation.", popularity: 45),
        Opening(name: "KID 6.h3", eco: "E90", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "h3"],
               category: .semiClosed, description: "Anti-Indian.", popularity: 40),
        Opening(name: "KID 5.Bf4", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Bf4"],
               category: .semiClosed, description: "Quiet KID.", popularity: 50),
        Opening(name: "KID 5.Be3", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be3"],
               category: .semiClosed, description: "English KID.", popularity: 45),
        
        // Grunfeld Lines
        Opening(name: "Grunfeld 7...Nc6", eco: "E97", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6"],
               category: .semiClosed, description: "Russian System.", popularity: 60),
        Opening(name: "Grunfeld 7...Nc6 8.Be3", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "Be3"],
               category: .semiClosed, description: "Modern Grunfeld.", popularity: 55),
        Opening(name: "Grunfeld 7...Na6 (Fischer)", eco: "E97", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Na6"],
               category: .semiClosed, description: "Fischer's Grunfeld.", popularity: 40),
        Opening(name: "Grunfeld Exchange 8.cxd5", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "cxd5"],
               category: .semiClosed, description: "Exchange Variation.", popularity: 55),
        Opening(name: "Grunfeld Praguese", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "Be2"],
               category: .semiClosed, description: "Solid Grunfeld.", popularity: 50),
        
        // Benoni Lines
        Opening(name: "Benoni Benko 7...b5", eco: "E60", moves: ["d4", "Nf6", "c4", "c5", "d5", "b5"],
               category: .semiClosed, description: "Benko Gambit.", popularity: 55, isAggressive: true),
        Opening(name: "Benoni g3 Systems", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "g3"],
               category: .semiClosed, description: "Modern Benoni.", popularity: 45, isHypermodern: true),
        Opening(name: "Benoni Nimzo hybrid", eco: "E20", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "Nc3", "Bb4"],
               category: .semiClosed, description: "Hybrid defense.", popularity: 40),
        Opening(name: "Benoni f4 Systems", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "f4"],
               category: .semiClosed, description: "Benoni with f4.", popularity: 30, isAggressive: true),
        
        // Dutch Lines
        Opening(name: "Dutch 2.c4", eco: "A80", moves: ["d4", "f5", "c4"],
               category: .semiClosed, description: "Dutch with c4.", popularity: 40),
        Opening(name: "Dutch 2.Nc3", eco: "A80", moves: ["d4", "f5", "Nc3"],
               category: .semiClosed, description: "Dutch with Nc3.", popularity: 30),
        Opening(name: "Dutch 2.Bg5", eco: "A80", moves: ["d4", "f5", "Bg5"],
               category: .semiClosed, description: "Dutch with Bg5.", popularity: 25),
        Opening(name: "Dutch 2.Nf3", eco: "A80", moves: ["d4", "f5", "Nf3"],
               category: .semiClosed, description: "Dutch with Nf3.", popularity: 35),
        Opening(name: "Dutch 2.g4 (Hanneoun)", eco: "A80", moves: ["d4", "f5", "g4"],
               category: .semiClosed, description: "Aggressive flank.", popularity: 20, isAggressive: true),
        Opening(name: "Dutch with c5", eco: "A80", moves: ["d4", "f5", "c4", "c5"],
               category: .semiClosed, description: "Benoni-style.", popularity: 25),
        
        // English Lines
        Opening(name: "English vs d5", eco: "A20", moves: ["c4", "d5"],
               category: .flank, description: "English vs QGD.", popularity: 55),
        Opening(name: "English vs King's Indian", eco: "A15", moves: ["c4", "Nf6", "Nc3", "g6"],
               category: .flank, description: "English vs KID.", popularity: 45, isHypermodern: true),
        Opening(name: "English vs Nimzo", eco: "A29", moves: ["c4", "Nf6", "Nc3", "e6", "Nf3", "Bb4"],
               category: .flank, description: "English vs Nimzo.", popularity: 40),
        Opening(name: "English vs Catalan", eco: "A30", moves: ["c4", "c5", "g3", "d5", "Bg2"],
               category: .flank, description: "English Catalan.", popularity: 35),
        Opening(name: "English Botvinnik", eco: "A25", moves: ["c4", "e5", "Nc3", "Nc6", "g3", "g6", "Bg2", "Bg7"],
               category: .flank, description: "English Botvinnik.", popularity: 30, isHypermodern: true),
        
        // Ruy Lopez sidelines
        Opening(name: "Ruy Lopez Steinitz Deferred", eco: "C70", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4"],
               category: .open, description: "Steinitz deferred.", popularity: 60),
        Opening(name: "Ruy Lopez Exchange Deferred", eco: "C69", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Bxc6"],
               category: .open, description: "Exchange deferred.", popularity: 50),
        Opening(name: "Ruy Lopez Delayed Exchange", eco: "C69", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Bxe4"],
               category: .open, description: "Delayed exchange.", popularity: 45),
        Opening(name: "Ruy Lopez 6.d3", eco: "C68", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "d3"],
               category: .open, description: "Quiet Lopez.", popularity: 50),
        Opening(name: "Ruy Lopez 6.Be2", eco: "C68", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Be2"],
               category: .open, description: "Arkhipkin Variation.", popularity: 30),
        Opening(name: "Ruy Lopez 6.Ba4 Nf6 7.Bb3", eco: "C45", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Bb3"],
               category: .open, description: "Main line.", popularity: 70),
        Opening(name: "Ruy Lopez 6...Nf6 7.O-O Be7", eco: "C68", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7"],
               category: .open, description: "Classical line.", popularity: 65),
        Opening(name: "Ruy Lopez 8.a3", eco: "C63", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7", "a3"],
               category: .open, description: "Anti-Marshall.", popularity: 55),
        Opening(name: "Ruy Lopez 8.h3", eco: "C63", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7", "h3"],
               category: .open, description: "Anti-pin.", popularity: 50),
        
        // Italian sidelines
        Opening(name: "Italian 5.d3", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "d3"],
               category: .open, description: "Quiet Italian.", popularity: 60),
        Opening(name: "Italian Two Knights 5.Ng5", eco: "C57", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Nf6", "Ng5"],
               category: .open, description: "Attack line.", popularity: 55, isAggressive: true),
        Opening(name: "Italian 5.Bxf7", eco: "C57", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Nf6", "Bxf7"],
               category: .open, description: "Fried Liver.", popularity: 50, isAggressive: true),
        Opening(name: "Italian Normal Position", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "O-O"],
               category: .open, description: "Normal Position.", popularity: 55),
        
        // More Scotch
        Opening(name: "Scotch Gambit 4.Bc4", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "d4", "exd4", "Bc4"],
               category: .open, description: "Gambit line.", popularity: 50, isAggressive: true),
        Opening(name: "Scotch 4.Nxd4", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "d4", "exd4", "Nxd4"],
               category: .open, description: "Main line.", popularity: 55),
        Opening(name: "Scotch 4.c3", eco: "C44", moves: ["e4", "e5", "Nf3", "Nc6", "d4", "exd4", "c3"],
               category: .open, description: "Pawn recapture.", popularity: 50),
        
        // Petrov / Petroff
        Opening(name: "Petrov 4.d4", eco: "C43", moves: ["e4", "e5", "Nf3", "Nf6", "d4"],
               category: .open, description: "White accepts.", popularity: 65),
        Opening(name: "Petrov 4.Nxe5", eco: "C42", moves: ["e4", "e5", "Nf3", "Nf6", "Nxe5"],
               category: .open, description: "Knight take.", popularity: 50),
        Opening(name: "Petrov 4.d4 Nxe4", eco: "C43", moves: ["e4", "e5", "Nf3", "Nf6", "d4", "Nxe4"],
               category: .open, description: "Sharp line.", popularity: 55, isAggressive: true),
        Opening(name: "Petrov Modern 5.Nxe5", eco: "C43", moves: ["e4", "e5", "Nf3", "Nf6", "Nxe5", "d6"],
               category: .open, description: "Modern Variation.", popularity: 40),
        Opening(name: "Petrov Immediate Attack", eco: "C42", moves: ["e4", "e5", "Nf3", "Nf6", "d4", "Nxe4", "Qxd4"],
               category: .open, description: "Aggressive.", popularity: 45, isAggressive: true),
        
        // Scandinavian
        Opening(name: "Scandinavian 3...Bf5", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6", "c4", "Bf5"],
               category: .semiOpen, description: "Black develops bishop.", popularity: 35),
        Opening(name: "Scandinavian 3...c6", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6", "c4", "c6"],
               category: .semiOpen, description: "Black delays.", popularity: 30),
        Opening(name: "Scandinavian 3...e6", eco: "B01", moves: ["e4", "d5", "exd5", "Nf6", "c4", "e6"],
               category: .semiOpen, description: "French-style.", popularity: 25),
        
        // Nimzowitsch
        Opening(name: "Nimzowitsch 2.d4", eco: "B00", moves: ["e4", "Nc6", "d4"],
               category: .semiOpen, description: "Central push.", popularity: 30),
        Opening(name: "Nimzowitsch 2.Nf3", eco: "B00", moves: ["e4", "Nc6", "Nf3"],
               category: .semiOpen, description: "Knight development.", popularity: 25),
        Opening(name: "Nimzowitsch 2.Nc3", eco: "B00", moves: ["e4", "Nc6", "Nc3"],
               category: .semiOpen, description: "Knight pair.", popularity: 20),
        
        // Owen / From
        Opening(name: "From Gambit", eco: "C00", moves: ["e4", "e5", "Nf3", "Nc6", "Nc3", "g5"],
               category: .open, description: "Bongcloud adjacent.", popularity: 10, isAggressive: true),
        Opening(name: "Owen 2.d4", eco: "B00", moves: ["e4", "b6", "d4"],
               category: .semiOpen, description: "Central advance.", popularity: 25),
        Opening(name: "Owen 2.Nf3", eco: "B00", moves: ["e4", "b6", "Nf3"],
               category: .semiOpen, description: "Knight development.", popularity: 20),
        Opening(name: "Owen 2.c4", eco: "B00", moves: ["e4", "b6", "c4"],
               category: .semiOpen, description: "English setup.", popularity: 20),
        
        // ===== ENDGAME TABLEBASE POSITIONS (Simplified) =====
        // These are common positions that engine should know
        
        // Basic mates
        Opening(name: "Back Rank Mate Pattern", eco: "000", moves: ["e4", "e5", "Qh5", "Nc6", "Qxf7"],
               category: .other, description: "Back rank vulnerability.", popularity: 50, isAggressive: true),
        
        // ===== ADDITIONAL TRAPS =====
        Opening(name: "Legal's Trap", eco: "C37", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "d6", "Nc3", "g6", "Ng5"],
               category: .open, description: "Famous trap.", popularity: 40, isAggressive: true),
        Opening(name: "Boden's Trap", eco: "C65", moves: ["d4", "d5", "c4", "e6", "Nc3", "c6", "Nf3", "dxc4", "e3", "b5"],
               category: .closed, description: "Boden's attack.", popularity: 25),
        Opening(name: "Walton Hack", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "c3", "Qf6", "d4", "Qxf2"],
               category: .open, description: "Checkmate trap.", popularity: 30, isAggressive: true),
        Opening(name: "Oxford Trap", eco: "C40", moves: ["e4", "e5", "Nf3", "d6", "Bc4", "Nc6", "d4", "Nf6", "d5"],
               category: .open, description: "Center breakthrough.", popularity: 30, isAggressive: true),
        
        // ===== IRREGULAR =====
        Opening(name: "Saragossa Opening", eco: "A00", moves: ["c3"],
               category: .flank, description: "1.c3.", popularity: 15),
        Opening(name: "Bongcloud Defense", eco: "A00", moves: ["e4", "e5", "Ke2"],
               category: .open, description: "Ridm defense.", popularity: 35),
        Opening(name: "Stark Defense", eco: "B00", moves: ["e4", "Nc6"],
               category: .semiOpen, description: "Nimzowitsch-like.", popularity: 25),
        Opening(name: "Carr's Defense", eco: "C20", moves: ["e4", "e5", "Nf3", "Nc6", "O-O", "Nf6"],
               category: .open, description: "Logical play.", popularity: 30),
        Opening(name: "King's Pawn Game", eco: "C20", moves: ["e4", "e5"],
               category: .open, description: "Starting position.", popularity: 98),
        
        // ===== EVEN MORE OPENINGS =====
        // d4 Systems
        Opening(name: "Chicago Defense", eco: "A40", moves: ["d4", "f5"],
               category: .semiClosed, description: "Dunnian defense.", popularity: 15, isAggressive: true),
        Opening(name: "Keres Gambit", eco: "A45", moves: ["d4", "Nf6", "Nc3", "e5", "e4"],
               category: .semiClosed, description: "Aggressive.", popularity: 15, isAggressive: true),
        Opening(name: "Indian Defense Old", eco: "A45", moves: ["d4", "Nf6", "Nc3", "b6"],
               category: .semiClosed, description: "Old Indian.", popularity: 25),
        Opening(name: "Indian Defense Modern", eco: "A45", moves: ["d4", "Nf6", "Nc3", "c5"],
               category: .semiClosed, description: "Modern Indian.", popularity: 35),
        Opening(name: "Wagner Gambit", eco: "A46", moves: ["d4", "Nf6", "c4", "e5"],
               category: .semiClosed, description: "Benoni-style.", popularity: 20, isAggressive: true),
        
        // ===== FINAL SET OF COMPLEX OPENINGS =====
        // Sveshnikov Family
        Opening(name: "Sveshnikov 9...Bb4", eco: "B33", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e5", "Ndb5", "d6", "Bg5", "a6", "Na3", "b5", "Nd5", "Bb4"],
               category: .semiOpen, description: "Complex Sveshnikov.", popularity: 65, isAggressive: true),
        Opening(name: "Sveshnikov 11.Bg5", eco: "B33", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e5"],
               category: .semiOpen, description: "Chelyabinsk.", popularity: 55, isAggressive: true),
        Opening(name: "Kalashnikov 5...Nf6", eco: "B30", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4", "Nf6"],
               category: .semiOpen, description: "Kalashnikov.", popularity: 50),
        
        // Najdorf Polugayevsky
        Opening(name: "Najdorf Polugayevsky", eco: "B90", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "a6", "e4"],
               category: .semiOpen, description: "Polugayevsky.", popularity: 50),
        
        // Scheveningen Systems
        Opening(name: "Scheveningen 6.Be3", eco: "B80", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e6", "Be3"],
               category: .semiOpen, description: "English Attack.", popularity: 65, isAggressive: true),
        Opening(name: "Scheveningen 6.g4", eco: "B80", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "e6", "g4"],
               category: .semiOpen, description: "Ker序攻击.", popularity: 45, isAggressive: true),
        
        // Dragon/Yugoslav
        Opening(name: "Dragon Yugoslav 12.Bh6", eco: "B70", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "g6", "Be3", "Bg7", "f3", "Nc6", "Qd2"],
               category: .semiOpen, description: "Yugoslav attack.", popularity: 60, isAggressive: true),
        Opening(name: "Dragon 9.O-O-O", eco: "B70", moves: ["e4", "c5", "Nf3", "d6", "d4", "cxd4", "Nxd4", "Nf6", "Nc3", "g6", "Be2"],
               category: .semiOpen, description: "Classical Dragon.", popularity: 50),
        
        // French Lines
        Opening(name: "French 3...Nf6 (Tarrasch)", eco: "C03", moves: ["e4", "e6", "d4", "d5", "Nd2", "Nf6"],
               category: .semiOpen, description: "Tarrasch Defense.", popularity: 55),
        Opening(name: "French 5.Bd3", eco: "C10", moves: ["e4", "e6", "d4", "d5", "Nd2", "Nc6", "Bd3"],
               category: .semiOpen, description: "Normal move.", popularity: 50),
        Opening(name: "French 4.Bg5", eco: "C10", moves: ["e4", "e6", "d4", "d5", "Bg5"],
               category: .semiOpen, description: "Rubinstein.", popularity: 60),
        Opening(name: "French MacCutcheon", eco: "C10", moves: ["e4", "e6", "d4", "d5", "Nc3", "Bb4", "Nge2"],
               category: .semiOpen, description: "Alternative.", popularity: 40),
        Opening(name: "French Schliemann", eco: "C00", moves: ["e4", "e6", "e5"],
               category: .semiOpen, description: "Jaenisch Gambit.", popularity: 35, isAggressive: true),
        
        // Caro-Kann Lines
        Opening(name: "Caro-Kann 4...Nd7", eco: "B17", moves: ["e4", "c6", "d4", "d5", "Nd2", "Nd7"],
               category: .semiOpen, description: "Quiet line.", popularity: 45),
        Opening(name: "Caro-Kann 4...dxc4", eco: "B10", moves: ["e4", "c6", "d4", "d5", "Nd2", "dxc4"],
               category: .semiOpen, description: "Taking early.", popularity: 55),
        Opening(name: "Caro-Kann 4...c5", eco: "B15", moves: ["e4", "c6", "d4", "d5", "Nc3", "c5"],
               category: .semiOpen, description: "Gambit line.", popularity: 40),
        Opening(name: "Caro-Kann 4.exd5", eco: "B10", moves: ["e4", "c6", "d4", "d5", "exd5", "cxd5"],
               category: .semiOpen, description: "Exchange.", popularity: 50),
        
        // Pirc Lines
        Opening(name: "Pirc 7.Qd2", eco: "B07", moves: ["e4", "d6", "d4", "Nf6", "Nc3", "g6", "Be3", "Bg7", "Qd2"],
               category: .semiOpen, description: "Classical.", popularity: 50),
        Opening(name: "Pirc 150 6.Be3", eco: "B07", moves: ["e4", "d6", "d4", "Nf6", "Nc3", "c6", "Be3"],
               category: .semiOpen, description: "English.", popularity: 35),
        Opening(name: "Pirc Austrian 7...c6", eco: "B07", moves: ["e4", "d6", "d4", "Nf6", "Nc3", "g6", "f4", "Bg7", "Nf3", "c6"],
               category: .semiOpen, description: "Austrian with c6.", popularity: 40),
        
        // Alekhine Lines
        Opening(name: "Alekhine 5...c6", eco: "B03", moves: ["e4", "Nf6", "e5", "Nd5", "d4", "d6", "c4", "Nb6", "c5"],
               category: .semiOpen, description: "Four pawns.", popularity: 45, isAggressive: true),
        Opening(name: "Alekhine 6...Bg4", eco: "B03", moves: ["e4", "Nf6", "e5", "Nd5", "d4", "d6", "c4", "Nb6", "Be3", "Bg4"],
               category: .semiOpen, description: "Pin line.", popularity: 40),
        
        // More QGD
        Opening(name: "QGD 5.Bg5", eco: "D37", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Nf3", "Nbd7", "Bg5"],
               category: .closed, description: "Classical.", popularity: 60),
        Opening(name: "QGD Vienna", eco: "D37", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Nf3", "Nbd7", "cxd5", "exd5", "Bg5"],
               category: .closed, description: "Vienna.", popularity: 50),
        Opening(name: "QGD Harrwitz", eco: "D37", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Nf3", "Be7", "Bg5", "O-O"],
               category: .closed, description: "Harrwitz.", popularity: 45),
        Opening(name: "QGD Ragozin", eco: "D38", moves: ["d4", "d5", "c4", "e6", "Nc3", "Bb4", "Nf3", "Nc6"],
               category: .closed, description: "Ragozin.", popularity: 55),
        Opening(name: "QGD Vienna 7.cxd5", eco: "D37", moves: ["d4", "d5", "c4", "e6", "Nc3", "Nf6", "Nf3", "Nbd7", "Bg5", "cxd5"],
               category: .closed, description: "Exchange Vienna.", popularity: 50),
        
        // Slav Lines
        Opening(name: "Slav 6.Bf4", eco: "D15", moves: ["d4", "d5", "c4", "c6", "Nf3", "Nf6", "Nc3", "dxc4", "a4", "Bf4"],
               category: .closed, description: "Quiet line.", popularity: 45),
        Opening(name: "Slav 6.e3", eco: "D15", moves: ["d4", "d5", "c4", "c6", "Nf3", "Nf6", "Nc3", "dxc4", "e3"],
               category: .closed, description: "Semi-Slav.", popularity: 50),
        Opening(name: "Slav Chebanenko", eco: "D15", moves: ["d4", "d5", "c4", "c6", "Nf3", "Nf6", "Nc3", "a6"],
               category: .closed, description: "Chebanenko.", popularity: 50),
        Opening(name: "Slav Krause", eco: "D11", moves: ["d4", "d5", "c4", "c6", "Nf3", "Nf6", "Nc3", "dxc4", "e4"],
               category: .closed, description: "Krause Gambit.", popularity: 40, isAggressive: true),
        Opening(name: "Slav 5.e3", eco: "D11", moves: ["d4", "d5", "c4", "c6", "Nf3", "Nf6", "e3"],
               category: .closed, description: "Quiet Slav.", popularity: 45),
        
        // Semi-Slav More
        Opening(name: "Semi-Slav 7.Bd3", eco: "D45", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "e3", "Nbd7", "Bd3"],
               category: .closed, description: "Meran style.", popularity: 55),
        Opening(name: "Semi-Slav 7.Bg5", eco: "D43", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "Bg5"],
               category: .closed, description: "Anti-Meran.", popularity: 55),
        Opening(name: "Semi-Slav 8...dxc4", eco: "D47", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "e3", "Nbd7", "Bd3", "dxc4"],
               category: .closed, description: "Exchange Meran.", popularity: 50),
        Opening(name: "Semi-Slav 8...cxd4", eco: "D45", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "e6", "e3", "Nbd7", "Bd3", "cxd4"],
               category: .closed, description: "Pawn take.", popularity: 50),
        
        // Nimzo More
        Opening(name: "Nimzo 4.Bg5 cxd4", eco: "E21", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Bg5", "cxd4"],
               category: .semiClosed, description: "Torre.", popularity: 45),
        Opening(name: "Nimzo 4.e3 c5", eco: "E41", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "e3", "c5"],
               category: .semiClosed, description: "Rubinstein.", popularity: 50),
        Opening(name: "Nimzo 4.e3 c6", eco: "E41", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "e3", "c6"],
               category: .semiClosed, description: "Solid line.", popularity: 45),
        Opening(name: "Nimzo 4.Bf4 d5", eco: "E30", moves: ["d4", "Nf6", "c4", "e6", "Nc3", "Bb4", "Bf4", "d5"],
               category: .semiClosed, description: "London Nimzo.", popularity: 35),
        
        // QID More
        Opening(name: "QID 4.Bf4 d5", eco: "E12", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "Bf4", "d5"],
               category: .semiClosed, description: "With d5.", popularity: 40),
        Opening(name: "QID 4.Nc3 Bb4", eco: "E13", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "Nc3", "Bb4"],
               category: .semiClosed, description: "Nimzo-style.", popularity: 40),
        Opening(name: "QID 4.a3", eco: "E12", moves: ["d4", "Nf6", "c4", "e6", "Nf3", "b6", "a3"],
               category: .semiClosed, description: "Anti-Nimzo.", popularity: 50),
        
        // KID More
        Opening(name: "KID 5.Bf4 O-O", eco: "E81", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Bf4", "O-O"],
               category: .semiClosed, description: "With Bf4.", popularity: 45),
        Opening(name: "KID 5.Be2 O-O", eco: "E97", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3", "e5"],
               category: .semiClosed, description: "Classical.", popularity: 55),
        Opening(name: "KID 5.h3 O-O", eco: "E90", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "h3"],
               category: .semiClosed, description: "With h3.", popularity: 40),
        Opening(name: "KID 5.Nf3 O-O", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3"],
               category: .semiClosed, description: "With Nf3.", popularity: 50),
        Opening(name: "KID 6.g4", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "Bg7", "e4", "d6", "Be2", "O-O", "Nf3", "e5", "Ng5"],
               category: .semiClosed, description: "Geller's.", popularity: 40),
        
        // Grunfeld More
        Opening(name: "Grunfeld 7.Bf4", eco: "E97", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "Bf4"],
               category: .semiClosed, description: "With Bf4.", popularity: 50),
        Opening(name: "Grunfeld 7.h4", eco: "E97", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "h4"],
               category: .semiClosed, description: "Hedgehog.", popularity: 40, isAggressive: true),
        Opening(name: "Grunfeld 7.Bg5", eco: "E99", moves: ["d4", "Nf6", "c4", "g6", "Nc3", "d5", "cxd5", "Nxd5", "e4", "Nc6", "Bg5"],
               category: .semiClosed, description: "With Bg5.", popularity: 45),
        
        // Benoni More
        Opening(name: "Benoni 6...Nbd7", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "Nc3", "a6", "e4", "Nbd7"],
               category: .semiClosed, description: "With Nbd7.", popularity: 40),
        Opening(name: "Benoni 6...b6", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "Nc3", "b6"],
               category: .semiClosed, description: "With b6.", popularity: 35),
        Opening(name: "Benoni 7...b5", eco: "A60", moves: ["d4", "Nf6", "c4", "c5", "d5", "e6", "e4", "b5"],
               category: .semiClosed, description: "Gambit.", popularity: 40, isAggressive: true),
        
        // Dutch More
        Opening(name: "Dutch 3.Nc3", eco: "A80", moves: ["d4", "f5", "Nc3"],
               category: .semiClosed, description: "With Nc3.", popularity: 35),
        Opening(name: "Dutch 3.Bg5", eco: "A80", moves: ["d4", "f5", "Bg5"],
               category: .semiClosed, description: "With Bg5.", popularity: 30),
        Opening(name: "Dutch 3.Nf3", eco: "A80", moves: ["d4", "f5", "Nf3"],
               category: .semiClosed, description: "With Nf3.", popularity: 40),
        Opening(name: "Dutch Ilyin-Genevsky", eco: "A90", moves: ["d4", "f5", "c4", "e6", "Nc3", "Nf6", "Bg5"],
               category: .semiClosed, description: "Ilyin-Genevsky.", popularity: 30),
        
        // English More
        Opening(name: "English vs d5 2.cxd5", eco: "A20", moves: ["c4", "d5", "cxd5", "Qxd5"],
               category: .flank, description: "English QGD.", popularity: 45),
        Opening(name: "English vs e5 2.Nc3 Nc6", eco: "A29", moves: ["c4", "e5", "Nc3", "Nc6", "Nf3"],
               category: .flank, description: "Four knights.", popularity: 40),
        Opening(name: "English Reversed Benoni", eco: "A20", moves: ["c4", "e5", "Nc3", "c6"],
               category: .flank, description: "Benoni-style.", popularity: 30),
        Opening(name: "English vs French 2.Nc3", eco: "A20", moves: ["c4", "e6", "Nc3"],
               category: .flank, description: "English vs French.", popularity: 35),
        Opening(name: "English vs Sicilian 2.g3", eco: "A20", moves: ["c4", "c5", "g3"],
               category: .flank, description: "English Sicilian.", popularity: 30, isHypermodern: true),
        
        // ===== FINAL TRAPS AND TRICKY LINES =====
        Opening(name: "Englund Gambit Complex", eco: "A40", moves: ["d4", "e5", "dxe5", "Nc6", "Nf3", "Qe7"],
               category: .semiClosed, description: "Englund trap.", popularity: 15, isAggressive: true),
        Opening(name: "Queenside Trash", eco: "C20", moves: ["e4", "e5", "Qh5", "Nc6", "Bc4", "g6", "Qf7"],
               category: .open, description: "Queen trap.", popularity: 25, isAggressive: true),
        Opening(name: "Noah's Ark Trap", eco: "C50", moves: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5", "c3", "Qf6", "d4", "Qxf2"],
               category: .open, description: "Noah's Ark.", popularity: 30, isAggressive: true),
        Opening(name: "Damiano's Disaster", eco: "C40", moves: ["e4", "e5", "Nf3", "f6", "Nxe5", "fxe5", "Qh5"],
               category: .open, description: "Damiano's.", popularity: 15, isAggressive: true),
        Opening(name: "Black Knight's Tour", eco: "C00", moves: ["e4", "e6", "d4", "d5", "Nc3", "Nc6"],
               category: .semiOpen, description: "Black knight.", popularity: 20),
        
        // ===== UNUSUAL DEFENSES =====
        Opening(name: "Jungle Defense", eco: "B00", moves: ["e4", "c6", "d4", "d5", "g4"],
               category: .semiOpen, description: "Gambit.", popularity: 10, isAggressive: true),
        Opening(name: "Gambit Matrix", eco: "B00", moves: ["e4", "c5", "b4"],
               category: .semiOpen, description: "C3 gambit.", popularity: 15, isAggressive: true),
        Opening(name: "Bongcloud Classical", eco: "A00", moves: ["e4", "e5", "Ke2", "Nf6", "Kf3"],
               category: .open, description: "Advanced.", popularity: 20),
        Opening(name: "Amazon Defense", eco: "A00", moves: ["a4", "h5"],
               category: .flank, description: "Rook pawns.", popularity: 5),
        Opening(name: "Fred 2.Nf3", eco: "B00", moves: ["e4", "f5", "Nf3"],
               category: .semiOpen, description: "Fred improved.", popularity: 15),
        
        // ===== MODERN/HYBRID SYSTEMS =====
        Opening(name: "Anti-Sicilian 3.Bb5", eco: "B28", moves: ["e4", "c5", "Nf3", "a6", "Bb5"],
               category: .semiOpen, description: "Canal.", popularity: 50),
        Opening(name: "Anti-Sicilian 3.c3", eco: "B22", moves: ["e4", "c5", "c3"],
               category: .semiOpen, description: "Alapin.", popularity: 70),
        Opening(name: "Anti-Sicilian 3.Nc3", eco: "B28", moves: ["e4", "c5", "Nc3"],
               category: .semiOpen, description: "Closed.", popularity: 45),
        Opening(name: "Anti-Sicilian g3", eco: "B27", moves: ["e4", "c5", "g3"],
               category: .semiOpen, description: "Hypermodern.", popularity: 30, isHypermodern: true),
        
        // ===== FINAL VARIATIONS =====
        Opening(name: "Ruy Lopez 6...Be7 Marshall", eco: "C63", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7"],
               category: .open, description: "Before Marshall.", popularity: 60),
        Opening(name: "Ruy Lopez 8...a5", eco: "C63", moves: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7", "Re1", "b5", "Bb3", "a5"],
               category: .open, description: "Anti-Marshall.", popularity: 45),
        Opening(name: "Sicilian 4.Nxc6", eco: "B32", moves: ["e4", "c5", "Nf3", "Nc6", "d4", "cxd4", "Nxd4"],
               category: .semiOpen, description: "Scheveningen.", popularity: 60),
        Opening(name: "French 3...Be7", eco: "C00", moves: ["e4", "e6", "d4", "d5", "Nc3", "Be7"],
               category: .semiOpen, description: "Normal move.", popularity: 45),
        Opening(name: "Caro-Kann 4...Nd7", eco: "B18", moves: ["e4", "c6", "d4", "d5", "Nc3", "dxe4", "Nxe4", "Nd7"],
               category: .semiOpen, description: "Classical.", popularity: 55),
        
        // ===== ADDITIONAL CRITICAL OPENINGS =====
        // These complete the comprehensive coverage
        Opening(name: "Queen's Gambit Chadderton", eco: "D07", moves: ["d4", "d5", "c4", "Nc6"],
               category: .semiClosed, description: "Chadderton.", popularity: 25),
        Opening(name: "Treybal Gambit", eco: "D07", moves: ["d4", "d5", "c4", "Nc6", "Nc3"],
               category: .semiClosed, description: "Treybal.", popularity: 20, isAggressive: true),
        Opening(name: "Albin Counter-Gambit", eco: "D07", moves: ["d4", "d5", "c4", "e5"],
               category: .semiClosed, description: "Aggressive.", popularity: 45, isAggressive: true),
        Opening(name: "Albin 4.dxe5", eco: "D08", moves: ["d4", "d5", "c4", "e5", "dxe5", "d4"],
               category: .semiClosed, description: "With d4.", popularity: 35),
        Opening(name: "Semi-Slav 7...c5", eco: "D43", moves: ["d4", "d5", "c4", "c6", "Nc3", "Nf6", "Nf3", "c5"],
               category: .closed, description: "Anti-Meran.", popularity: 40),
        
        // Modern 1.d4
        Opening(name: "Indian Game 1.d4 Nf6 2.c4 g6", eco: "E60", moves: ["d4", "Nf6", "c4", "g6"],
               category: .semiClosed, description: "Modern.", popularity: 75, isHypermodern: true),
        Opening(name: "Indian Game 1.d4 Nf6 2.c4 e6", eco: "E12", moves: ["d4", "Nf6", "c4", "e6"],
               category: .semiClosed, description: "vs 1...e6.", popularity: 80),
        Opening(name: "Indian Game 1.d4 Nf6 2.c4 c5", eco: "E60", moves: ["d4", "Nf6", "c4", "c5"],
               category: .semiClosed, description: "Benoni.", popularity: 65, isHypermodern: true),
        Opening(name: "Indian Game 1.d4 Nf6 2.c4 d6", eco: "A53", moves: ["d4", "Nf6", "c4", "d6"],
               category: .semiClosed, description: "Old Indian.", popularity: 50),
        
        // 1.e4 specific
        Opening(name: "Open Game 1.e4 e5", eco: "C20", moves: ["e4", "e5"],
               category: .open, description: "Open.", popularity: 95),
        Opening(name: "Semi-Open 1.e4 c5", eco: "B20", moves: ["e4", "c5"],
               category: .semiOpen, description: "Sicilian.", popularity: 90, isAggressive: true),
        Opening(name: "Semi-Open 1.e4 e6", eco: "C00", moves: ["e4", "e6"],
               category: .semiOpen, description: "French.", popularity: 80),
        Opening(name: "Semi-Open 1.e4 c6", eco: "B10", moves: ["e4", "c6"],
               category: .semiOpen, description: "Caro-Kann.", popularity: 75),
        Opening(name: "Semi-Open 1.e4 d6", eco: "B07", moves: ["e4", "d6"],
               category: .semiOpen, description: "Pirc.", popularity: 55, isHypermodern: true),
        Opening(name: "Semi-Open 1.e4 Nf6", eco: "B02", moves: ["e4", "Nf6"],
               category: .semiOpen, description: "Alekhine.", popularity: 50, isHypermodern: true),
        Opening(name: "Semi-Open 1.e4 d5", eco: "B01", moves: ["e4", "d5"],
               category: .semiOpen, description: "Scandinavian.", popularity: 50),
    ]
    
    // MARK: - Opening Lookup
    
    private var openingIndex: [String: [Opening]] = [:]
    
    public init() {
        buildIndex()
    }
    
    private mutating func buildIndex() {
        for opening in OpeningBook.allOpenings {
            let key = opening.moves.joined(separator: " ")
            if openingIndex[key] == nil {
                openingIndex[key] = []
            }
            openingIndex[key]?.append(opening)
        }
    }
    
    /// Get the current opening based on move history
    public func getOpening(for moves: [String]) -> Opening? {
        guard !moves.isEmpty else { return nil }
        
        var bestMatch: Opening?
        var bestLength = 0
        
        for opening in OpeningBook.allOpenings {
            let openingMoves = opening.moves
            if moves.count >= openingMoves.count {
                let matchMoves = Array(moves.prefix(openingMoves.count))
                if matchMoves == openingMoves && openingMoves.count > bestLength {
                    bestMatch = opening
                    bestLength = openingMoves.count
                }
            }
        }
        
        return bestMatch
    }
    
    /// Get suggested next moves from the opening book
    public func getSuggestedMoves(for moves: [String]) -> [String] {
        guard !moves.isEmpty else { return [] }
        
        var suggestions: [String: [Opening]] = [:]
        
        for opening in OpeningBook.allOpenings {
            let openingMoves = opening.moves
            if moves.count < openingMoves.count {
                let matchMoves = Array(moves.prefix(openingMoves.count))
                if matchMoves == openingMoves {
                    let nextMove = openingMoves[moves.count]
                    if suggestions[nextMove] == nil {
                        suggestions[nextMove] = []
                    }
                    suggestions[nextMove]?.append(opening)
                }
            }
        }
        
        // Sort by popularity and frequency
        var scoredMoves: [(String, Int)] = []
        for (move, openings) in suggestions {
            let totalPopularity = openings.reduce(0) { $0 + $1.popularity }
            scoredMoves.append((move, totalPopularity))
        }
        
        scoredMoves.sort { $0.1 > $1.1 }
        return scoredMoves.map { $0.0 }
    }
    
    /// Get a random opening from the book
    public func getRandomOpening(preferPopular: Bool = false) -> Opening {
        if preferPopular {
            let popularOpenings = OpeningBook.allOpenings.filter { $0.popularity > 70 }
            if !popularOpenings.isEmpty {
                return popularOpenings.randomElement()!
            }
        }
        return OpeningBook.allOpenings.randomElement()!
    }
    
    /// Get all openings in a category
    public func getOpenings(in category: OpeningCategory) -> [Opening] {
        return OpeningBook.allOpenings.filter { $0.category == category }
    }
    
    /// Search for openings by name
    public func searchOpenings(query: String) -> [Opening] {
        let lowercased = query.lowercased()
        return OpeningBook.allOpenings.filter { $0.name.lowercased().contains(lowercased) }
    }
    
    /// Get opening by ECO code
    public func getOpening(byEco eco: String) -> Opening? {
        return OpeningBook.allOpenings.first { $0.eco == eco }
    }
    
    /// Get all unique ECO codes
    public var allECOs: [String] {
        return Array(Set(OpeningBook.allOpenings.map { $0.eco })).sorted()
    }
}

// MARK: - Human-like move suggestions
extension OpeningBook {
    
    /// Generate human-like explanations for moves
    public func humanExplanation(for opening: Opening, moveNumber: Int, isWhite: Bool) -> String {
        let explanations = generateMoveExplanations(for: opening)
        
        if moveNumber <= explanations.count {
            return explanations[moveNumber - 1]
        }
        
        return "Continuing the plan established in the \(opening.name)."
    }
    
    private func generateMoveExplanations(for opening: Opening) -> [String] {
        var explanations: [String] = []
        
        for (index, move) in opening.moves.enumerated() {
            let moveNum = (index / 2) + 1
            let isWhite = index % 2 == 0
            
            if opening.name.contains("Gambit") {
                if move == "d4" || move == "e4" || move == "f4" || move == "b4" || move == "c3" {
                    explanations.append("\(isWhite ? "White" : "Black") offers a pawn to gain time and initiative.")
                } else if move == "d5" || move == "dxc4" || move == "exf4" {
                    explanations.append("\(isWhite ? "White" : "Black") accepts the gambit, grabbing material.")
                } else if move == "c4" && opening.isAggressive {
                    explanations.append("\(isWhite ? "White" : "Black") pushes the c-pawn, challenging the center.")
                }
            } else if opening.name.contains("Defense") {
                if move == "e6" || move == "d6" || move == "c6" || move == "e5" {
                    explanations.append("\(isWhite ? "White" : "Black") develops solidly, controlling key squares.")
                } else if move == "g6" || move == "b6" {
                    explanations.append("\(isWhite ? "White" : "Black") fianchettos the bishop, a hypermodern approach.")
                }
            } else if opening.name.contains("Attack") || opening.isAggressive {
                if move == "e4" {
                    explanations.append("\(isWhite ? "White" : "Black") claims the center with a pawn.")
                } else if move == "d4" {
                    explanations.append("\(isWhite ? "White" : "Black") occupies the center with the queen's pawn.")
                } else if move == "Nf3" || move == "Nc3" {
                    explanations.append("\(isWhite ? "White" : "Black") develops a knight, eyeing central squares.")
                } else if move == "Bc4" || move == "Bg5" || move == "Bf4" {
                    explanations.append("\(isWhite ? "White" : "Black") develops the bishop, targeting weaknesses.")
                } else if move == "Qd2" || move == "Qh5" || move == "Qf3" {
                    explanations.append("\(isWhite ? "White" : "Black") brings the queen out early - aggressive but risky!")
                } else if move == "f4" {
                    explanations.append("\(isWhite ? "White" : "Black") advances the f-pawn, creating threats on the kingside.")
                } else if move == "h4" {
                    explanations.append("\(isWhite ? "White" : "Black") pushes the h-pawn, initiating a pawn storm!")
                }
            } else {
                // General positional opening
                if move == "e4" || move == "d4" {
                    explanations.append("\(isWhite ? "White" : "Black") controls the center with a central pawn.")
                } else if move == "Nf3" || move == "Nc3" {
                    explanations.append("\(isWhite ? "White" : "Black") develops a knight toward the center.")
                } else if move == "c4" {
                    explanations.append("\(isWhite ? "White" : "Black") plays the English Opening, a flexible system.")
                } else if move == "Bf5" || move == "Bg4" || move == "Bb4" {
                    explanations.append("\(isWhite ? "White" : "Black") develops the bishop with a pin or threat.")
                }
            }
        }
        
        return explanations
    }
    
    /// Get strategic themes for an opening
    public func getStrategicThemes(for opening: Opening) -> [String] {
        var themes: [String] = []
        
        themes.append(opening.category.rawValue)
        
        if opening.isHypermodern {
            themes.append("Hypermodern")
        }
        
        if opening.isAggressive {
            themes.append("Sharp/Tactical")
        } else {
            themes.append("Strategic/Positional")
        }
        
        if opening.name.contains("Gambit") {
            themes.append("Gambit Play")
        }
        
        if opening.name.contains("Defense") {
            themes.append("Defensive Setup")
        }
        
        if opening.name.contains("King") {
            themes.append("Kingside Play")
        }
        
        if opening.name.contains("Queen") || opening.name.contains("Pawn") {
            themes.append("Queenside/Control")
        }
        
        return themes
    }
}
