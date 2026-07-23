import Foundation

/// Chess coach that provides human-like suggestions and analysis
public class ChessCoach {
    
    private let engine: HumanLikeChessEngine
    private let openingBook = OpeningBook()
    
    // Coaching personality
    public enum CoachingStyle {
        case friendly     // Encouraging, casual
        case analytical   // Deep strategic analysis
        case direct       // Blunt, to-the-point
        case educational  // Explains reasoning
        
        public var tone: String {
            switch self {
            case .friendly: return "friendly"
            case .analytical: return "analytical"
            case .direct: return "direct"
            case .educational: return "educational"
            }
        }
    }
    
    public var style: CoachingStyle = .friendly
    
    public init(engine: HumanLikeChessEngine) {
        self.engine = engine
    }
    
    // MARK: - Opening Analysis
    
    public struct OpeningAnalysis {
        public let opening: OpeningBook.Opening?
        public let moveNumber: Int
        public let isMainLine: Bool
        public let alternativeNames: [String]
        public let themes: [String]
        public let advice: String
    }
    
    public func analyzeOpening(moveHistory: [String], isWhiteTurn: Bool) -> OpeningAnalysis {
        let opening = openingBook.getOpening(for: moveHistory)
        
        var themes: [String] = []
        var advice = ""
        var alternativeNames: [String] = []
        
        if let opening = opening {
            themes = openingBook.getStrategicThemes(for: opening)
            
            if opening.isAggressive {
                advice = generateAggressiveAdvice(opening: opening, moveHistory: moveHistory)
            } else if opening.isHypermodern {
                advice = generateHypermodernAdvice(opening: opening, moveHistory: moveHistory)
            } else {
                advice = generatePositionalAdvice(opening: opening, moveHistory: moveHistory)
            }
            
            // Find alternative names for this position
            let suggestions = openingBook.getSuggestedMoves(for: moveHistory)
            for suggestion in suggestions.prefix(2) {
                if let altOpening = findOpeningWithMove(suggestion, after: moveHistory) {
                    if altOpening.name != opening.name {
                        alternativeNames.append(altOpening.name)
                    }
                }
            }
        } else {
            advice = generateUnknownPositionAdvice(moveHistory: moveHistory)
        }
        
        return OpeningAnalysis(
            opening: opening,
            moveNumber: (moveHistory.count / 2) + 1,
            isMainLine: opening != nil,
            alternativeNames: alternativeNames,
            themes: themes,
            advice: advice
        )
    }
    
    private func generateAggressiveAdvice(opening: OpeningBook.Opening, moveHistory: [String]) -> String {
        let isWhite = moveHistory.count % 2 == 0
        
        if opening.name.contains("Gambit") {
            if moveHistory.count <= opening.moves.count {
                return "You're playing a gambit - giving up material for initiative. Look for tactics!"
            }
        }
        
        if opening.name.contains("Attack") {
            return "Sharp, attacking position. Keep the pressure on and look for kingside threats."
        }
        
        return "Tactical position - be ready to sacrifice or accept material for activity."
    }
    
    private func generateHypermodernAdvice(opening: OpeningBook.Opening, moveHistory: [String]) -> String {
        let isWhite = moveHistory.count % 2 == 0
        
        if opening.name.contains("King") && opening.name.contains("Indian") {
            return "Classic hypermodern setup - let them build a center, then undermine it!"
        }
        
        return "Modern approach - controlling space without occupying it directly."
    }
    
    private func generatePositionalAdvice(opening: OpeningBook.Opening, moveHistory: [String]) -> String {
        if opening.name.contains("French") || opening.name.contains("Caro") {
            return "Solid defensive structure. Look for piece exchanges to simplify."
        }
        
        if opening.name.contains("London") {
            return "Reliable system. Develop systematically and look for central expansion."
        }
        
        return "Classical approach. Focus on piece development and center control."
    }
    
    private func generateUnknownPositionAdvice(moveHistory: [String]) -> String {
        if moveHistory.count <= 5 {
            return "This isn't a standard opening, but that's okay! Just focus on development."
        }
        return "Out of book now. Calculate carefully and trust your instincts."
    }
    
    private func findOpeningWithMove(_ move: String, after history: [String]) -> OpeningBook.Opening? {
        var testHistory = history
        testHistory.append(move)
        return openingBook.getOpening(for: testHistory)
    }
    
    // MARK: - Position Evaluation
    
    public struct PositionEvaluation {
        public let assessment: String        // "White is better", "Equal position", etc.
        public let winningChances: Double    // 0.0 - 1.0
        public let keyFactors: [String]
        public let suggestedPlan: String
        public let threats: [String]
        public let opportunities: [String]
    }
    
    public func evaluatePosition(board: Board) -> PositionEvaluation {
        var keyFactors: [String] = []
        var threats: [String] = []
        var opportunities: [String] = []
        
        // Material assessment
        let materialBalance = calculateMaterial(board: board)
        let sideToMove = board.sideToMove ? "White" : "Black"
        
        // Check for imbalances
        if let imbalance = findImbalance(board: board) {
            keyFactors.append(imbalance)
        }
        
        // King safety
        if let kingSafety = assessKingSafety(board: board) {
            keyFactors.append(kingSafety)
        }
        
        // Pawn structure
        if let pawnStructure = analyzePawnStructure(board: board) {
            keyFactors.append(pawnStructure)
        }
        
        // Piece activity
        if let activity = assessPieceActivity(board: board) {
            keyFactors.append(activity)
        }
        
        // Check for threats
        threats = findTacticalThreats(board: board)
        
        // Check for opportunities
        opportunities = findOpportunities(board: board)
        
        // Generate plan
        let plan = generateStrategicPlan(board: board, factors: keyFactors)
        
        // Overall assessment
        let assessment = generateAssessment(
            materialBalance: materialBalance,
            keyFactors: keyFactors,
            sideToMove: sideToMove
        )
        
        let winningChances = calculateWinningChances(
            materialBalance: materialBalance,
            factors: keyFactors
        )
        
        return PositionEvaluation(
            assessment: assessment,
            winningChances: winningChances,
            keyFactors: keyFactors,
            suggestedPlan: plan,
            threats: threats,
            opportunities: opportunities
        )
    }
    
    private func calculateMaterial(board: Board) -> Int {
        var whiteMaterial = 0
        var blackMaterial = 0
        
        for rank in 0..<8 {
            for file in 0..<8 {
                let piece = board.piece(at: Square(file: file, rank: rank))
                if piece.isWhite {
                    whiteMaterial += piece.value
                } else if piece.isBlack {
                    blackMaterial += piece.value
                }
            }
        }
        
        return whiteMaterial - blackMaterial
    }
    
    private func findImbalance(board: Board) -> String? {
        // Bishop pair
        let whiteBishops = board.whitePieces.values.filter { $0.isBishop }
        let blackBishops = board.blackPieces.values.filter { $0.isBishop }
        
        if whiteBishops.count >= 2 && blackBishops.count < 2 {
            return "White has the bishop pair - a long-term advantage"
        } else if blackBishops.count >= 2 && whiteBishops.count < 2 {
            return "Black has the bishop pair - a long-term advantage"
        }
        
        // Knights vs Bishops
        let whiteKnights = board.whitePieces.values.filter { $0.isKnight }.count
        let whiteBishopCount = board.whitePieces.values.filter { $0.isBishop }.count
        let blackKnights = board.blackPieces.values.filter { $0.isKnight }.count
        let blackBishopCount = board.blackPieces.values.filter { $0.isBishop }.count
        
        if whiteKnights > whiteBishopCount && blackBishopCount > blackKnights {
            return "White's knights vs Black's bishops - knights better in closed positions"
        } else if whiteBishopCount > whiteKnights && blackKnights > blackBishopCount {
            return "White's bishops vs Black's knights - bishops better in open positions"
        }
        
        return nil
    }
    
    private func assessKingSafety(board: Board) -> String? {
        // Check castling status
        let whiteCastled = board.castlingRights.intersection([.whiteKingside, .whiteQueenside]).isEmpty && board.fullmoveNumber > 10
        let blackCastled = board.castlingRights.intersection([.blackKingside, .blackQueenside]).isEmpty && board.fullmoveNumber > 10
        
        if board.sideToMove {
            // Evaluating for white
            if !whiteCastled && board.fullmoveNumber > 12 {
                return "White hasn't castled and could be vulnerable"
            }
        } else {
            if !blackCastled && board.fullmoveNumber > 12 {
                return "Black hasn't castled and could be vulnerable"
            }
        }
        
        // Check if in check
        if board.isInCheck() {
            return "The king is in check - find a way out immediately!"
        }
        
        return nil
    }
    
    private func analyzePawnStructure(board: Board) -> String? {
        // Isolated queen pawn
        // Doubled pawns
        // Passed pawns
        
        // This is a simplified check
        var isolatedPawns: [String] = []
        var doubledPawns: [String] = []
        
        // Check for pawns on adjacent files
        for file in 0..<8 {
            var hasAdjacent = false
            for rank in 0..<8 {
                let piece = board.piece(at: Square(file: file, rank: rank))
                if piece.isWhite && piece.isPawn {
                    // Check adjacent files
                    for adjFile in max(0, file-1)...min(7, file+1) {
                        if adjFile != file {
                            for adjRank in 0..<8 {
                                let adjPiece = board.piece(at: Square(file: adjFile, rank: adjRank))
                                if adjPiece.isWhite && adjPiece.isPawn {
                                    hasAdjacent = true
                                    break
                                }
                            }
                        }
                    }
                    if !hasAdjacent {
                        isolatedPawns.append(file == 3 ? "d" : file == 4 ? "e" : String(Character(UnicodeScalar(97 + file)!)))
                    }
                }
            }
        }
        
        if !isolatedPawns.isEmpty {
            return "Isolani on \(isolatedPawns.joined(separator: ",")) - weakness but compensation"
        }
        
        return nil
    }
    
    private func assessPieceActivity(board: Board) -> String? {
        let isWhite = board.sideToMove
        let pieces = isWhite ? board.whitePieces : board.blackPieces
        
        // Count developed pieces (not on original squares)
        var developedCount = 0
        for (square, piece) in pieces {
            if piece.isPawn { continue }
            let originalRank = piece.isWhite ? 0 : 7
            if square.rank != originalRank || (piece.isKnight && (square.file != 1 && square.file != 6)) {
                developedCount += 1
            }
        }
        
        if developedCount >= 4 {
            return "All pieces developed and ready for action"
        } else if developedCount < 2 && board.fullmoveNumber > 8 {
            return "Behind in development - piece activity is crucial"
        }
        
        return nil
    }
    
    private func findTacticalThreats(board: Board) -> [String] {
        var threats: [String] = []
        
        // This would use the engine to find actual threats
        // For now, simplified check
        
        if board.isInCheck() {
            threats.append("You are in check - must respond!")
        }
        
        return threats
    }
    
    private func findOpportunities(board: Board) -> [String] {
        var opportunities: [String] = []
        
        // Check for hanging pieces
        let moves = board.pseudoLegalMoves()
        for move in moves {
            if board.piece(at: move.to) != .empty && !board.piece(at: move.to).isKing {
                let piece = board.piece(at: move.to)
                opportunities.append("Can capture \(describePiece(piece)) on \(move.to.notation)")
            }
        }
        
        // Passed pawn opportunity
        let isWhite = board.sideToMove
        for file in 0..<8 {
            for rank in 0..<8 {
                let piece = board.piece(at: Square(file: file, rank: rank))
                if piece.isPawn && piece.isWhite == isWhite {
                    if isPassedPawn(square: Square(file: file, rank: rank), board: board) {
                        opportunities.append("Passed pawn on \(Square(file: file, rank: rank).notation) - advance it!")
                    }
                }
            }
        }
        
        return opportunities
    }
    
    private func isPassedPawn(square: Square, board: Board) -> Bool {
        let direction = board.piece(at: square).isWhite ? 1 : -1
        let enemyRank = board.piece(at: square).isWhite ? square.rank + direction : square.rank + direction
        
        // Check for enemy pawns in front
        for file in max(0, square.file - 1)...min(7, square.file + 1) {
            if enemyRank >= 0 && enemyRank < 8 {
                let checkSquare = Square(file: file, rank: enemyRank)
                let piece = board.piece(at: checkSquare)
                if piece.isPawn && piece.isWhite != board.piece(at: square).isWhite {
                    return false
                }
            }
        }
        
        return true
    }
    
    private func generateStrategicPlan(board: Board, factors: [String]) -> String {
        let isWhite = board.sideToMove
        
        if board.fullmoveNumber <= 15 {
            // Opening phase
            return "Complete development and castle. Then look for central expansion."
        } else if board.fullmoveNumber <= 30 {
            // Middlegame
            if factors.contains(where: { $0.contains("bishop pair") && $0.contains("White") }) {
                return "Use your bishop pair - keep the position open!"
            } else if factors.contains(where: { $0.contains("bishop pair") && $0.contains("Black") }) {
                return "Get rid of their bishop pair - exchange pieces and simplify!"
            }
            return "Look for a favorable pawn break to open the position."
        } else {
            // Endgame
            return "Centralize your king. Passed pawns are key."
        }
    }
    
    private func generateAssessment(materialBalance: Int, keyFactors: [String], sideToMove: String) -> String {
        let isAdvantage = abs(materialBalance) > 100
        
        if materialBalance > 300 {
            return "White is winning significantly"
        } else if materialBalance > 100 {
            return "White has a material advantage"
        } else if materialBalance < -300 {
            return "Black is winning significantly"
        } else if materialBalance < -100 {
            return "Black has a material advantage"
        } else if !keyFactors.isEmpty {
            if keyFactors.joined().contains("bishop pair") {
                if keyFactors.joined().contains("White") {
                    return "White has a slight initiative due to bishop pair"
                } else {
                    return "Black has a slight initiative due to bishop pair"
                }
            }
            return "\(sideToMove) to move with equal material - it's your move!"
        } else {
            return "Equal position - it's anyone's game!"
        }
    }
    
    private func calculateWinningChances(materialBalance: Int, factors: [String]) -> Double {
        var chances = 0.5 // Base 50%
        
        if materialBalance > 500 {
            chances = 0.9
        } else if materialBalance > 200 {
            chances = 0.7
        } else if materialBalance > 100 {
            chances = 0.6
        } else if materialBalance < -500 {
            chances = 0.1
        } else if materialBalance < -200 {
            chances = 0.3
        } else if materialBalance < -100 {
            chances = 0.4
        }
        
        // Adjust for factors
        if factors.contains(where: { $0.contains("king") && $0.contains("vulnerable") }) {
            if chances > 0.5 {
                chances -= 0.1
            } else {
                chances += 0.1
            }
        }
        
        return chances
    }
    
    private func describePiece(_ piece: ChessPiece) -> String {
        switch piece {
        case .whitePawn, .blackPawn: return "pawn"
        case .whiteKnight, .blackKnight: return "knight"
        case .whiteBishop, .blackBishop: return "bishop"
        case .whiteRook, .blackRook: return "rook"
        case .whiteQueen, .blackQueen: return "queen"
        case .whiteKing, .blackKing: return "king"
        default: return "piece"
        }
    }
    
    // MARK: - Move Advice
    
    public struct MoveAdvice {
        public let move: Move
        public let rating: Int
        public let category: MoveCategory
        public let primaryReason: String
        public let secondaryReason: String?
        public let humanExplanation: String
        public let improvement: String?
        
        public enum MoveCategory: String {
            case brilliant = "Brilliant!"
            case best = "Best Move"
            case great = "Great!"
            case good = "Good"
            case acceptable = "Acceptable"
            case mistake = "Mistake"
            case blunder = "Blunder"
            case terrible = "Terrible"
        }
    }
    
    public func evaluateMove(_ move: Move, board: Board) -> MoveAdvice {
        let engine = HumanLikeChessEngine(board: board)
        let suggestions = engine.getMultipleSuggestions(count: 5)
        
        guard let thisSuggestion = suggestions.first(where: { $0.move == move }) else {
            return MoveAdvice(
                move: move,
                rating: 0,
                category: .acceptable,
                primaryReason: "Decent move",
                secondaryReason: nil,
                humanExplanation: "This seems reasonable",
                improvement: nil
            )
        }
        
        let bestMove = suggestions.first!
        let rating = thisSuggestion.rating
        
        let (category, reason) = categorizeMove(
            rating: rating,
            bestRating: bestMove.rating,
            isOnlyMove: suggestions.count == 1
        )
        
        let explanation = generateMoveExplanation(move, board: board)
        let improvement = rating < 30 ? generateImprovement(move, board: board) : nil
        
        return MoveAdvice(
            move: move,
            rating: rating,
            category: category,
            primaryReason: reason,
            secondaryReason: rating < 30 ? "Consider other options" : nil,
            humanExplanation: explanation,
            improvement: improvement
        )
    }
    
    private func categorizeMove(rating: Int, bestRating: Int, isOnlyMove: Bool) -> (MoveCategory, String) {
        if isOnlyMove {
            return (.best, "Only move available")
        }
        
        let diff = bestRating - rating
        
        if rating >= 90 && diff < 5 {
            return (.brilliant, "Outstanding move!")
        } else if rating >= 80 {
            return (.best, "Best move in this position")
        } else if rating >= 60 {
            return (.great, "Excellent choice")
        } else if rating >= 40 {
            return (.good, "Solid move")
        } else if rating >= 20 {
            return (.acceptable, "Decent move")
        } else if rating >= -20 {
            return (.mistake, "Inaccuracy")
        } else if rating >= -50 {
            return (.blunder, "Mistake")
        } else {
            return (.terrible, "This loses badly")
        }
    }
    
    private func generateMoveExplanation(_ move: Move, board: Board) -> String {
        let piece = board.piece(at: move.from)
        
        if move.isKingsideCastle {
            return "Castle short - getting the king to safety while activating the rook."
        }
        if move.isQueensideCastle {
            return "Castle long - securing the king and preparing rook activity."
        }
        if move.isEnPassant {
            return "En passant capture - punishing the pawn push."
        }
        if let promo = move.promotion {
            return "Pawn promotion to \(promo == .whiteQueen ? "queen" : "minor piece") - converting the passed pawn."
        }
        
        if board.piece(at: move.to) != .empty {
            return "Capture on \(move.to.notation) - winning material."
        }
        
        if piece.isKnight {
            return "Knight to \(move.to.notation) - \(isOutpost(move.to, board: board) ? "great outpost square!" : "developing with a threat.") "
        }
        
        if piece.isBishop {
            return "Bishop to \(move.to.notation) - \(isDiagonalControl(move.to, board: board) ? "controlling important diagonals." : "developing the bishop.") "
        }
        
        if piece.isRook {
            if isOpenFile(move.to.file, board: board) {
                return "Rook to \(move.to.notation) - taking control of the open file."
            }
            return "Rook to \(move.to.notation) - activating the rook."
        }
        
        if piece.isQueen {
            return "Queen to \(move.to.notation) - \(board.fullmoveNumber < 10 ? "developing (though usually we prefer piece development)." : "putting pressure on the position.") "
        }
        
        if piece.isPawn {
            let files = ["a", "b", "c", "d", "e", "f", "g", "h"]
            if move.from.file != move.to.file {
                return "Pawn capture on \(files[move.to.file])\(move.to.rank + 1) - winning material."
            }
            return "Push pawn to \(move.to.notation) - \(move.to.rank >= 5 ? "advancing a dangerous passed pawn!" : "controlling more space.") "
        }
        
        if piece.isKing {
            return "King to \(move.to.notation) - seeking safety or avoiding stalemate patterns."
        }
        
        return "Moving piece to \(move.to.notation)."
    }
    
    private func isOutpost(_ square: Square, board: Board) -> Bool {
        // Simplified outpost detection
        return board.piece(at: square) == .empty
    }
    
    private func isDiagonalControl(_ square: Square, board: Board) -> Bool {
        // Check long diagonals
        return square.file == square.rank || square.file + square.rank == 7
    }
    
    private func isOpenFile(_ file: Int, board: Board) -> Bool {
        for rank in 0..<8 {
            if board.piece(at: Square(file: file, rank: rank)).isPawn {
                return false
            }
        }
        return true
    }
    
    private func generateImprovement(_ move: Move, board: Board) -> String? {
        let engine = HumanLikeChessEngine(board: board)
        if let bestMove = engine.getBestMove() {
            let piece = board.piece(at: bestMove.from)
            if bestMove.isKingsideCastle {
                return "Consider castling to safety."
            }
            if bestMove.isQueensideCastle {
                return "Castling queenside might be better."
            }
            return "Better to play \(piece == .whitePawn || piece == .blackPawn ? "" : describePiece(piece) + " to ")\(bestMove.to.notation)."
        }
        return nil
    }
    
    // MARK: - Endgame Coach
    
    public struct EndgameAdvice {
        public let phase: String
        public let keyPrinciple: String
        public let specificAdvice: String
        public let winMethod: String?
    }
    
    public func getEndgameAdvice(board: Board) -> EndgameAdvice {
        let isWhite = board.sideToMove
        let materialCount = countPieces(board: board)
        
        var phase = "Unknown"
        var principle = ""
        var advice = ""
        var winMethod: String? = nil
        
        // Determine phase
        if materialCount <= 4 {
            phase = "L endgame (king + pawns)"
            principle = "King activity is crucial"
            advice = "Centralize your king immediately. The king should walk toward the center."
        } else if materialCount <= 6 {
            phase = "Minor piece endgame"
            if hasBishop(board) && hasKnight(board) {
                principle = "Coordinate your pieces"
                advice = "Keep the pieces active. Bishops and knights work differently - use each piece's strengths."
            } else if hasBishop(board) {
                principle = "Bishop pair or bad bishop?"
                advice = "Try to keep both bishops if you have them. Otherwise, create weaknesses in the opponent's pawn structure."
            } else {
                principle = "Knights need close proximity"
                advice = "Knights are strongest in closed positions. Look for outposts and centralization."
            }
        } else if materialCount <= 10 {
            phase = "Rook endgame"
            principle = "Rooks belong on open files"
            advice = "Connect your rooks when possible. Get them to the 7th rank if you can."
            winMethod = "Attack weak pawns and create passed pawns"
        } else {
            phase = "Queen endgame"
            principle = "Queen is powerful but vulnerable"
            advice = "Keep your queen active. Look for immediate checkmates or winning checks."
            winMethod = "Checkmate or queen巡逻"
        }
        
        // Specific winning techniques
        if isWinning KingAndQueenVsKing(board) {
            winMethod = "Mate in 1: Queen to h6# (or similar) - move the king into a corner!"
        }
        
        return EndgameAdvice(
            phase: phase,
            keyPrinciple: principle,
            specificAdvice: advice,
            winMethod: winMethod
        )
    }
    
    private func countPieces(board: Board) -> Int {
        var count = 0
        for rank in 0..<8 {
            for file in 0..<8 {
                if board.piece(at: Square(file: file, rank: rank)) != .empty {
                    count += 1
                }
            }
        }
        return count
    }
    
    private func hasBishop(board: Board) -> Bool {
        for rank in 0..<8 {
            for file in 0..<8 {
                if board.piece(at: Square(file: file, rank: rank)).isBishop {
                    return true
                }
            }
        }
        return false
    }
    
    private func hasKnight(board: Board) -> Bool {
        for rank in 0..<8 {
            for file in 0..<8 {
                if board.piece(at: Square(file: file, rank: rank)).isKnight {
                    return true
                }
            }
        }
        return false
    }
    
    private func isWinningKingAndQueenVsKing(_ board: Board) -> Bool {
        // Simplified check - just look for K+Q vs K pattern
        var queenCount = 0
        var kingCount = 0
        var enemyKingCount = 0
        
        for rank in 0..<8 {
            for file in 0..<8 {
                let piece = board.piece(at: Square(file: file, rank: rank))
                if piece.isQueen { queenCount += 1 }
                if piece.isKing { 
                    if piece.isWhite { kingCount += 1 }
                    else { enemyKingCount += 1 }
                }
            }
        }
        
        return queenCount == 1 && kingCount == 1 && enemyKingCount == 1
    }
    
    // MARK: - Pattern Recognition
    
    public struct TacticalPattern {
        public let name: String
        public let description: String
        public let example: String
        public let howToSpot: String
    }
    
    public func recognizeTacticalPatterns(board: Board) -> [TacticalPattern] {
        var patterns: [TacticalPattern] = []
        
        // Check for pins
        if let pin = findPin(board: board) {
            patterns.append(pin)
        }
        
        // Check for forks
        if let fork = findFork(board: board) {
            patterns.append(fork)
        }
        
        // Check for skewers
        if let skewer = findSkewer(board: board) {
            patterns.append(skewer)
        }
        
        // Check for double attacks
        if let double = findDoubleAttack(board: board) {
            patterns.append(double)
        }
        
        return patterns
    }
    
    private func findPin(board: Board) -> TacticalPattern? {
        // Simplified pin detection
        return nil
    }
    
    private func findFork(board: Board) -> TacticalPattern? {
        // Look for knight forks
        let isWhite = board.sideToMove
        let knights = isWhite ? board.whitePieces : board.blackPieces
        
        for (square, piece) in knights where piece.isKnight {
            // Check if knight attacks multiple valuable pieces
            var targets: [ChessPiece] = []
            let deltas = [[-2, -1], [-2, 1], [-1, -2], [-1, 2], [1, -2], [1, 2], [2, -1], [2, 1]]
            
            for delta in deltas {
                let targetFile = square.file + delta[0]
                let targetRank = square.rank + delta[1]
                if targetFile >= 0 && targetFile < 8 && targetRank >= 0 && targetRank < 8 {
                    let target = Square(file: targetFile, rank: targetRank)
                    let targetPiece = board.piece(at: target)
                    if targetPiece != .empty && targetPiece.isWhite != isWhite {
                        targets.append(targetPiece)
                    }
                }
            }
            
            if targets.count >= 2 {
                let targetNames = targets.map { describePiece($0) }.joined(separator: " and ")
                return TacticalPattern(
                    name: "Knight Fork",
                    description: "A knight attacks two valuable pieces at once",
                    example: "Knight on \(square.notation) forks the \(targetNames)",
                    howToSpot: "Look for knights that can jump to attack multiple pieces simultaneously"
                )
            }
        }
        
        return nil
    }
    
    private func findSkewer(board: Board) -> TacticalPattern? {
        // Simplified skewer detection
        return nil
    }
    
    private func findDoubleAttack(board: Board) -> TacticalPattern? {
        // Look for pawn advances that attack two pieces
        let isWhite = board.sideToMove
        let pawns = isWhite ? board.whitePieces : board.blackPieces
        
        for (square, piece) in pawns where piece.isPawn {
            let direction = isWhite ? 1 : -1
            let captureLeft = Square(file: square.file - 1, rank: square.rank + direction)
            let captureRight = Square(file: square.file + 1, rank: square.rank + direction)
            
            var attackTargets: [ChessPiece] = []
            
            if captureLeft.file >= 0 {
                let targetPiece = board.piece(at: captureLeft)
                if targetPiece != .empty && targetPiece.isWhite != isWhite {
                    attackTargets.append(targetPiece)
                }
            }
            
            if captureRight.file < 8 {
                let targetPiece = board.piece(at: captureRight)
                if targetPiece != .empty && targetPiece.isWhite != isWhite {
                    attackTargets.append(targetPiece)
                }
            }
            
            if attackTargets.count >= 2 {
                let targetNames = attackTargets.map { describePiece($0) }.joined(separator: " and ")
                return TacticalPattern(
                    name: "Double Attack",
                    description: "A pawn attacks two pieces with captures",
                    example: "Pawn on \(square.notation) attacks \(targetNames)",
                    howToSpot: "Check if a pawn can capture to attack multiple pieces"
                )
            }
        }
        
        return nil
    }
    
    // MARK: - Human-like Commentary
    
    public func generateMoveCommentary(_ move: Move, board: Board, advice: MoveAdvice) -> String {
        switch advice.category {
        case .brilliant, .best:
            return generatePraise(move: move, advice: advice)
        case .great, .good:
            return generatePositiveCommentary(move: move, advice: advice)
        case .acceptable:
            return generateNeutralCommentary(move: move, advice: advice)
        case .mistake, .blunder, .terrible:
            return generateCriticalCommentary(move: move, advice: advice)
        }
    }
    
    private func generatePraise(move: Move, advice: MoveAdvice) -> String {
        let praises = [
            "Beautiful move! You've found the best continuation.",
            "Excellent! This is exactly what I would have played.",
            "Wow, that's a strong move! Great calculation.",
            "Perfect! You really understand this position.",
            "Fantastic! This move puts you in control."
        ]
        
        return praises.randomElement()!
    }
    
    private func generatePositiveCommentary(move: Move, advice: MoveAdvice) -> String {
        let comments = [
            "Good move, you're on the right track.",
            "Solid choice. This keeps the advantage.",
            "Nice, you're playing well.",
            "That's a good move. Keep it up!",
            "Well played! You're thinking correctly."
        ]
        
        return comments.randomElement()!
    }
    
    private func generateNeutralCommentary(move: Move, advice: MoveAdvice) -> String {
        let neutrals = [
            "That's playable, but there might be something better.",
            "Acceptable move. The game continues.",
            "Not bad, but let's look for more.",
            "This is fine, though we could improve.",
            "Okay move. Stay focused."
        ]
        
        return neutrals.randomElement()!
    }
    
    private func generateCriticalCommentary(move: Move, advice: MoveAdvice) -> String {
        let critiques = [
            "Hmm, that move has some issues. Let's reconsider.",
            "That's not the best. Watch out for tactical traps.",
            "Careful - this move loses material or position.",
            "Not great. Let's find a better plan.",
            "This is a mistake. Try to calculate more carefully."
        ]
        
        return critiques.randomElement()!
    }
}

// MARK: - Chess.com Integration Support
extension ChessCoach {
    
    /// Analyze position and provide advice formatted for chess.com interface
    public struct ChessComAnalysis {
        public let fen: String
        public let bestMove: String
        public let evaluation: String
        public let opening: String?
        public let summary: String
        public let suggestions: [String]
    }
    
    public func generateChessComAnalysis(board: Board) -> ChessComAnalysis {
        let engine = HumanLikeChessEngine(board: board)
        let bestMove = engine.getBestMove()
        
        let evaluation = evaluatePosition(board: board)
        let opening = analyzeOpening(
            moveHistory: [], // Would need actual history
            isWhiteTurn: board.sideToMove
        )
        
        return ChessComAnalysis(
            fen: board.toFEN(),
            bestMove: bestMove?.notation ?? "None",
            evaluation: evaluation.assessment,
            opening: opening.opening?.name,
            summary: evaluation.suggestedPlan,
            suggestions: evaluation.opportunities
        )
    }
    
    /// Parse moves from chess.com format
    public func parseMovesFromPgn(_ pgn: String) -> [String] {
        // Simple PGN move parsing
        var moves: [String] = []
        
        let movePattern = try? NSRegularExpression(
            pattern: "\\s*\\d+\\.\\s*(\\S+)",
            options: []
        )
        
        let range = NSRange(pgn.startIndex..., in: pgn)
        movePattern?.enumerateMatches(in: pgn, options: [], range: range) { match, _, _ in
            if let matchRange = match?.range(at: 1),
               let swiftRange = Range(matchRange, in: pgn) {
                moves.append(String(pgn[swiftRange]))
            }
        }
        
        return moves
    }
}
