import Foundation

/// Human-like chess engine that simulates human playing patterns
public class HumanLikeChessEngine {
    
    // MARK: - Engine Settings
    
    public enum SkillLevel: Int {
        case beginner = 400      // ~400 ELO
        case casual = 800         // ~800 ELO
        case intermediate = 1200  // ~1200 ELO
        case club = 1600          // ~1600 ELO
        case advanced = 2000      // ~2000 ELO
        case expert = 2400        // ~2400 ELO
        
        public var blunderChance: Double {
            switch self {
            case .beginner: return 0.4
            case .casual: return 0.25
            case .intermediate: return 0.15
            case .club: return 0.08
            case .advanced: return 0.04
            case .expert: return 0.02
            }
        }
        
        public var missChance: Double {
            switch self {
            case .beginner: return 0.25
            case .casual: return 0.15
            case .intermediate: return 0.08
            case .club: return 0.04
            case .advanced: return 0.02
            case .expert: return 0.01
            }
        }
        
        public var blunderSeverity: Int {
            switch self {
            case .beginner: return 150
            case .casual: return 100
            case .intermediate: return 70
            case .club: return 50
            case .advanced: return 35
            case .expert: return 20
            }
        }
    }
    
    // MARK: - Properties
    
    public var skillLevel: SkillLevel
    public var useOpeningBook: Bool
    public var personalityTraits: PersonalityTraits
    
    private let openingBook = OpeningBook()
    private let board: Board
    
    // Common human mistakes database
    private let commonMistakes: [String: [String]] = [
        "blind": ["Qh5", "Qf3", "Qg4"],
        "hanging": ["d4", "e4", "d5", "e5"],
        "underdeveloped": ["Nc3", "Nf3", "Bc1", "Bf1"],
        "castle_early": ["O-O", "O-O-O"],
        "queen_early": ["Qd2", "Qe2", "Qf3", "Qh5"],
        "bishop_early": ["Bc4", "Bc1", "Bf4", "Bg5"],
        "pawn_rush": ["h4", "a4", "b4", "g4"]
    ]
    
    // Pawn structure patterns
    private let pawnStructurePatterns = [
        "isolani": "Isolated queen pawn - weakness but activity",
        "hanging": "Hanging pawns - dynamic balance",
        "chain": "Pawn chain - target at the base",
        "doubled": "Doubled pawns - structural weakness",
        "passed": "Passed pawn - potential powerhouse",
        "backward": "Backward pawn - vulnerable to advance",
        "space": "Space advantage - room to maneuver"
    ]
    
    // Piece coordination themes
    private let coordinationThemes = [
        "x-ray": "X-ray attack through the lines",
        "overload": "Overloaded piece",
        "deflection": "Deflection from defensive duties",
        "interference": "Interference on critical square",
        "zwischenzug": "In-between move - unexpected intermediate threat",
        "attraction": "Attracting to a square or line",
        "pin": "Pin - immobilizing enemy piece",
        "skewer": "Skewer - forcing piece movement"
    ]
    
    // MARK: - Personality Traits
    
    public struct PersonalityTraits {
        public var prefersOpenPositions: Bool  // 0.0-1.0
        public var prefersTacticalPlay: Bool   // 0.0-1.0
        public var timePressureTendency: Double // 0.0-1.0
        public var optimisticEval: Bool         // tends to think position is better
        public var avoidsDraws: Bool             // seeks decisive results
        public var riskAppetite: Double         // 0.0-1.0, willingness to take gambles
        
        public static var randomPlayer: PersonalityTraits {
            PersonalityTraits(
                prefersOpenPositions: Double.random(in: 0.3...0.7),
                prefersTacticalPlay: Double.random(in: 0.2...0.8),
                timePressureTendency: Double.random(in: 0.3...0.7),
                optimisticEval: Bool.random(),
                avoidsDraws: Double.random(in: 0.2...0.6) > 0.4,
                riskAppetite: Double.random(in: 0.2...0.8)
            )
        }
        
        public static var aggressive: PersonalityTraits {
            PersonalityTraits(
                prefersOpenPositions: 0.8,
                prefersTacticalPlay: 0.9,
                timePressureTendency: 0.7,
                optimisticEval: true,
                avoidsDraws: 0.8,
                riskAppetite: 0.9
            )
        }
        
        public static var positional: PersonalityTraits {
            PersonalityTraits(
                prefersOpenPositions: 0.4,
                prefersTacticalPlay: 0.3,
                timePressureTendency: 0.4,
                optimisticEval: false,
                avoidsDraws: 0.2,
                riskAppetite: 0.3
            )
        }
        
        public static var defensive: PersonalityTraits {
            PersonalityTraits(
                prefersOpenPositions: 0.3,
                prefersTacticalPlay: 0.2,
                timePressureTendency: 0.6,
                optimisticEval: false,
                avoidsDraws: 0.4,
                riskAppetite: 0.2
            )
        }
    }
    
    // MARK: - Initialization
    
    public init(board: Board, skillLevel: SkillLevel = .intermediate,
                personality: PersonalityTraits = .randomPlayer) {
        self.board = board
        self.skillLevel = skillLevel
        self.personalityTraits = personality
        self.useOpeningBook = true
    }
    
    // MARK: - Main Engine Interface
    
    /// Get best move considering human-like play
    public func getBestMove() -> Move? {
        let moves = board.legalMoves()
        guard !moves.isEmpty else { return nil }
        
        // Check for checkmate or stalemate
        if board.isCheckmate() || board.isStalemate() {
            return moves.first
        }
        
        // Try opening book first
        if useOpeningBook {
            let moveHistory = getMoveHistory()
            let suggestions = openingBook.getSuggestedMoves(for: moveHistory)
            
            if !suggestions.isEmpty {
                // Sometimes deviate from book for human feel
                if shouldPlayFromBook() {
                    for suggestion in suggestions {
                        if let move = parseMove(suggestion) {
                            if board.isLegalMove(move) {
                                return move
                            }
                        }
                    }
                }
            }
        }
        
        // Calculate all move evaluations
        var evaluatedMoves: [(Move, Int, String)] = []
        
        for move in moves {
            let (score, explanation) = evaluateMove(move)
            evaluatedMoves.append((move, score, explanation))
        }
        
        // Sort by score
        evaluatedMoves.sort { $0.1 > $1.1 }
        
        // Apply human-like behavior
        let selectedMove = applyHumanBehavior(moves: evaluatedMoves)
        
        return selectedMove
    }
    
    /// Get move with full explanation
    public func getMoveWithExplanation() -> (Move?, String, MoveSuggestion) {
        guard let move = getBestMove() else {
            return (nil, "No legal moves available", MoveSuggestion(type: .best, rating: 0))
        }
        
        let explanation = generateHumanExplanation(for: move)
        let suggestion = rateMove(move)
        
        return (move, explanation, suggestion)
    }
    
    /// Get multiple move suggestions (like a coach would)
    public func getMultipleSuggestions(count: Int = 3) -> [MoveSuggestion] {
        let moves = board.legalMoves()
        guard !moves.isEmpty else { return [] }
        
        var suggestions: [MoveSuggestion] = []
        
        for move in moves {
            suggestions.append(rateMove(move))
        }
        
        suggestions.sort { $0.rating > $1.rating }
        return Array(suggestions.prefix(count))
    }
    
    // MARK: - Move Evaluation
    
    private func evaluateMove(_ move: Move) -> (Int, String) {
        var score = 0
        var explanation = ""
        
        let boardCopy = board.copy()
        let capturedPiece = boardCopy.piece(at: move.to)
        let movingPiece = boardCopy.piece(at: move.from)
        
        // Material evaluation
        if let captured = capturedPiece, captured != .empty {
            score += captured.value
            explanation += "Captures \(describePiece(captured))"
        }
        
        // Check for checks
        boardCopy.makeMove(move)
        if boardCopy.isKingInCheck(isWhite: !board.sideToMove) {
            score += 50
            explanation += explanation.isEmpty ? "Gives check" : ", gives check"
        }
        
        // Check for captures in reply
        let replies = boardCopy.legalMoves()
        var bestCaptureValue = 0
        for reply in replies {
            let replyCapture = boardCopy.piece(at: reply.to)
            if replyCapture != .empty && replyCapture != .empty {
                bestCaptureValue = max(bestCaptureValue, replyCapture.value)
            }
        }
        
        // Recapture value (usually good)
        if move.promotion == nil && bestCaptureValue > 0 {
            let ourPieceValue = movingPiece.value
            if bestCaptureValue >= ourPieceValue {
                score -= bestCaptureValue / 2 // Discovered we're losing
            } else if bestCaptureValue == movingPiece.value && !movingPiece.isPawn {
                score += 20 // Recapture with same value piece (not pawn)
            }
        }
        
        // Development bonus
        if board.fullmoveNumber <= 10 {
            if movingPiece.isKnight || movingPiece.isBishop {
                if (board.sideToMove && move.from.rank == 0) || (!board.sideToMove && move.from.rank == 7) {
                    score += 30 // Developing from back rank
                    explanation += explanation.isEmpty ? "Develops piece" : ", develops piece"
                }
            }
            
            // Castling
            if move.isKingsideCastle || move.isQueensideCastle {
                score += 40
                explanation += explanation.isEmpty ? "Castles to safety" : ", castles"
            }
        }
        
        // Center control
        let centerSquares: [Square] = [
            Square(file: 3, rank: 3), Square(file: 4, rank: 3),
            Square(file: 3, rank: 4), Square(file: 4, rank: 4)
        ]
        if centerSquares.contains(move.to) {
            score += 20
            explanation += explanation.isEmpty ? "Controls center" : ", controls center"
        }
        
        // Pawn moves in opening
        if movingPiece.isPawn && board.fullmoveNumber <= 15 {
            // Pushing d or e pawn
            if move.to.file == 3 || move.to.file == 4 {
                score += 15
                explanation += explanation.isEmpty ? "Central pawn push" : ", central push"
            }
            // Pawn advancement
            let pawnAdvance = move.to.rank - move.from.rank
            if pawnAdvance > 0 {
                score += pawnAdvance * 5
            }
        }
        
        // King safety (don't move king early)
        if movingPiece.isKing && board.fullmoveNumber <= 10 {
            if move.from.rank == 0 || move.from.rank == 7 {
                if move.to.file < 2 || move.to.file > 5 {
                    score -= 30 // Moved king from corner
                }
            }
        }
        
        // Queen development (don't bring queen out early)
        if movingPiece.isQueen && board.fullmoveNumber <= 5 {
            if board.sideToMove {
                if move.from.rank == 0 {
                    score -= 25 // Early queen move
                }
            } else {
                if move.from.rank == 7 {
                    score -= 25
                }
            }
        }
        
        // Rook on open file
        if movingPiece.isRook {
            let isOpenFile = !hasPawnOnFile(move.to.file)
            if isOpenFile {
                score += 25
                explanation += explanation.isEmpty ? "Rook to open file" : ", open file"
            }
            let isHalfOpenFile = hasPawnOfColor(move.to.file, isWhite: !board.sideToMove)
            if isHalfOpenFile {
                score += 15
                explanation += explanation.isEmpty ? "Rook to half-open file" : ", half-open file"
            }
        }
        
        // Bishop pair
        if movingPiece.isBishop {
            if !hasBishopPair() && hasBishopOfColor(move.to.file + move.to.rank) {
                score += 15 // Keep bishop pair
            }
        }
        
        boardCopy.unmakeMove(move, capturedPiece: capturedPiece, oldCastling: board.castlingRights,
                            oldEP: board.enPassantSquare, oldHalfmove: board.halfmoveClock,
                            oldFullmove: board.fullmoveNumber)
        
        if explanation.isEmpty {
            explanation = "Solid move"
        }
        
        return (score, explanation)
    }
    
    private func hasPawnOnFile(_ file: Int) -> Bool {
        for rank in 0..<8 {
            let piece = board.piece(at: Square(file: file, rank: rank))
            if piece.isPawn { return true }
        }
        return false
    }
    
    private func hasPawnOfColor(_ file: Int, isWhite: Bool) -> Bool {
        for rank in 0..<8 {
            let piece = board.piece(at: Square(file: file, rank: rank))
            if piece.isPawn && piece.isWhite == isWhite { return true }
        }
        return false
    }
    
    private func hasBishopPair() -> Bool {
        let bishops = board.sideToMove ? board.whitePieces : board.blackPieces
        var hasLight = false, hasDark = false
        for (_, piece) in bishops {
            if piece.isBishop {
                // This is simplified - real bishop pair detection needs color tracking
                hasLight = true
                hasDark = true
            }
        }
        return hasLight && hasDark
    }
    
    private func hasBishopOfColor(_ square: Square) -> Bool {
        let piece = board.piece(at: square)
        return piece.isBishop
    }
    
    // MARK: - Human Behavior Simulation
    
    private func applyHumanBehavior(moves: [(Move, Int, String)]) -> Move {
        // Sometimes make a blunder
        if Double.random(in: 0...1) < skillLevel.blunderChance {
            // Find a bad move
            let badMoves = moves.filter { $0.1 < 50 }
            if !badMoves.isEmpty && Double.random(in: 0...1) < personalityTraits.riskAppetite {
                return badMoves.randomElement()!.0
            }
        }
        
        // Sometimes miss a good move
        if Double.random(in: 0...1) < skillLevel.missChance {
            // Skip the best move, take second best
            if moves.count > 1 {
                let topMoves = Array(moves.prefix(3))
                if let skipBest = topMoves.dropFirst().randomElement() {
                    return skipBest.0
                }
            }
        }
        
        // Prefer more human-like moves
        var humanizedMoves = moves
        
        // Penalize computer-like moves
        for i in 0..<humanizedMoves.count {
            let move = humanizedMoves[i]
            var adjustedScore = move.1
            
            // Avoid moving same piece twice in opening
            if board.fullmoveNumber <= 10 {
                if wasPieceMovedRecently(move.0.from) {
                    adjustedScore -= 20
                }
            }
            
            // Prefer developing pieces
            if move.0.from.rank == 0 || move.0.from.rank == 7 {
                if move.0.piece(at: move.0.from).isKnight || move.0.piece(at: move.0.from).isBishop {
                    adjustedScore += 15
                }
            }
            
            humanizedMoves[i] = (move.0, adjustedScore, move.2)
        }
        
        humanizedMoves.sort { $0.1 > $1.1 }
        
        // Select from top moves with some randomness
        let selectionRange = min(3, humanizedMoves.count)
        let selectedIndex = Int.random(in: 0..<selectionRange)
        
        // Weight toward better moves
        let weights = (0..<selectionRange).map { max(0, selectionRange - $0) }
        let totalWeight = weights.reduce(0, +)
        let roll = Int.random(in: 0..<totalWeight)
        var cumulative = 0
        var finalIndex = 0
        for (i, weight) in weights.enumerated() {
            cumulative += weight
            if roll < cumulative {
                finalIndex = i
                break
            }
        }
        
        return humanizedMoves[finalIndex].0
    }
    
    private func wasPieceMovedRecently(_ square: Square) -> Bool {
        // Check if this square had a piece that moved in last 2 half-moves
        // Simplified - real implementation would track move history
        return false
    }
    
    private func shouldPlayFromBook() -> Bool {
        // Sometimes deviate from book for variety
        return Double.random(in: 0...1) > 0.2
    }
    
    // MARK: - Move Rating and Suggestions
    
    public struct MoveSuggestion {
        public let move: Move
        public let rating: Int  // -100 to 100
        public let type: SuggestionType
        public let explanation: String
        public let alternatives: [String]
        
        public enum SuggestionType: String {
            case best = "Best Move"
            case good = "Good Move"
            case acceptable = "Acceptable"
            case inferior = "Inferior"
            case mistake = "Mistake"
            case blunder = "Blunder"
            case bestPossible = "Only Move"
        }
    }
    
    private func rateMove(_ move: Move) -> MoveSuggestion {
        let moves = board.legalMoves()
        var allEvaluations: [(Move, Int, String)] = []
        
        for m in moves {
            let (score, explanation) = evaluateMove(m)
            allEvaluations.append((m, score, explanation))
        }
        
        allEvaluations.sort { $0.1 > $1.1 }
        
        let bestScore = allEvaluations.first?.1 ?? 0
        let thisEval = evaluateMove(move)
        let thisScore = thisEval.0
        
        let diff = bestScore - thisScore
        
        let (type, explanation) = determineMoveType(diff: diff, thisScore: thisScore)
        
        let alternatives = allEvaluations.prefix(3)
            .filter { $0.0 != move }
            .map { $0.2 }
        
        return MoveSuggestion(
            move: move,
            rating: calculateRating(diff: diff),
            type: type,
            explanation: explanation,
            alternatives: Array(alternatives)
        )
    }
    
    private func determineMoveType(diff: Int, thisScore: Int) -> (MoveSuggestion.SuggestionType, String) {
        if thisScore < -100 {
            return (.blunder, "This loses material or checkmate is imminent")
        } else if thisScore < -50 {
            return (.mistake, "This is a significant error")
        } else if diff > 80 {
            return (.inferior, "There are better options available")
        } else if diff > 30 {
            return (.acceptable, "Decent but not optimal")
        } else if diff > 10 {
            return (.good, "A solid choice")
        } else if diff > -10 {
            return (.best, "Excellent! This is among the best moves")
        } else {
            return (.bestPossible, "The only good move in this position")
        }
    }
    
    private func calculateRating(diff: Int) -> Int {
        // Convert to -100 to 100 scale
        let capped = max(-100, min(100, 50 - diff))
        return capped
    }
    
    // MARK: - Human Explanations
    
    private func generateHumanExplanation(for move: Move) -> String {
        let piece = board.piece(at: move.from)
        let toSquare = move.to
        let fromSquare = move.from
        
        var explanations: [String] = []
        
        // Basic move type
        if move.isKingsideCastle {
            return "Castle kingside to safety - getting my king secure while connecting the rooks."
        }
        if move.isQueensideCastle {
            return "Castle queenside - I'll have a solid pawn shield in front of my king."
        }
        if move.isEnPassant {
            explanations.append("En passant! Taking that pawn while preserving my pawn structure.")
        }
        if let promo = move.promotion {
            explanations.append("Promote to \(promo == .whiteQueen || promo == .blackQueen ? "queen" : promo.isRook ? "rook" : promo.isBishop ? "bishop" : "knight") - this passed pawn will be powerful!")
        }
        
        // Piece movement
        if piece.isPawn {
            let files = ["a", "b", "c", "d", "e", "f", "g", "h"]
            let toFile = files[toSquare.file]
            let fromFile = files[fromSquare.file]
            
            // Capture
            if fromFile != toFile {
                if board.piece(at: toSquare) != .empty {
                    explanations.append("Capture on \(toFile)\(toSquare.rank + 1)")
                } else {
                    explanations.append("Capture en passant on \(toFile)\(toSquare.rank + 1)")
                }
            } else {
                // Push
                let distance = toSquare.rank - fromSquare.rank
                if distance == 2 {
                    explanations.append("Push the pawn two squares, controlling more central space")
                } else if toSquare.rank == 7 || toSquare.rank == 0 {
                    explanations.append("Advance the pawn toward promotion")
                } else {
                    explanations.append("Push the pawn forward, controlling key squares")
                }
            }
        } else if piece.isKnight {
            explanations.append("Move the knight to \(toSquare.notation)")
            if isOutpost(toSquare) {
                explanations.append(" - a great outpost!")
            }
        } else if piece.isBishop {
            explanations.append("Slide the bishop to \(toSquare.notation)")
            if isLongDiagonal(toSquare) {
                explanations.append(" - controlling the long diagonal")
            }
        } else if piece.isRook {
            explanations.append("Place the rook on \(toSquare.notation)")
            if isOpenFile(toSquare.file) {
                explanations.append(" - taking control of an open file")
            } else if isHalfOpenFile(toSquare.file) {
                explanations.append(" - targeting a half-open file")
            }
        } else if piece.isQueen {
            explanations.append("Bring the queen to \(toSquare.notation)")
            if board.fullmoveNumber <= 10 {
                explanations.append(" - I know this isn't always recommended, but I like the activity here")
            }
        } else if piece.isKing {
            explanations.append("Move the king to \(toSquare.notation)")
            if !isCastling(move) && board.fullmoveNumber > 15 {
                explanations.append(" - seeking safety or avoiding stalemate patterns")
            }
        }
        
        // Check
        let boardCopy = board.copy()
        boardCopy.makeMove(move)
        if boardCopy.isKingInCheck(isWhite: !board.sideToMove) {
            explanations.append("This gives check!")
        }
        boardCopy.unmakeMove(move, capturedPiece: nil, oldCastling: board.castlingRights,
                            oldEP: board.enPassantSquare, oldHalfmove: board.halfmoveClock,
                            oldFullmove: board.fullmoveNumber)
        
        // Add positional commentary
        let positionCommentary = generatePositionalCommentary(for: move)
        if !positionCommentary.isEmpty && explanations.isEmpty {
            return positionCommentary
        } else if !positionCommentary.isEmpty {
            explanations.append(positionCommentary)
        }
        
        return explanations.joined(separator: ". ").capitalizingFirstLetter()
    }
    
    private func isOutpost(_ square: Square) -> Bool {
        // Knight outpost - protected by pawn, can't be attacked by enemy pawn
        let enemyPawnFile = board.sideToMove ? square.file - 1 : square.file + 1
        let enemyRank = board.sideToMove ? square.rank - 1 : square.rank + 1
        
        if Square(file: enemyPawnFile, rank: enemyRank).file >= 0 && 
           Square(file: enemyPawnFile, rank: enemyRank).file < 8 {
            return board.piece(at: Square(file: enemyPawnFile, rank: enemyRank)).isPawn
        }
        return false
    }
    
    private func isLongDiagonal(_ square: Square) -> Bool {
        // a1-h8 or h1-a8 diagonals
        return square.file == square.rank || square.file + square.rank == 7
    }
    
    private func isOpenFile(_ file: Int) -> Bool {
        return !hasPawnOnFile(file)
    }
    
    private func isHalfOpenFile(_ file: Int) -> Bool {
        return hasPawnOfColor(file, isWhite: !board.sideToMove)
    }
    
    private func generatePositionalCommentary(for move: Move) -> String {
        let piece = board.piece(at: move.from)
        
        // Development moves in opening
        if board.fullmoveNumber <= 12 {
            if (piece.isKnight || piece.isBishop) && (move.from.rank == 0 || move.from.rank == 7) {
                return "Good development - getting my pieces out"
            }
        }
        
        // Central control
        if piece.isPawn && (move.to.file == 3 || move.to.file == 4) {
            if move.to.rank >= 3 && move.to.rank <= 4 {
                return "Controlling the center from the front"
            }
        }
        
        // King safety
        if !isCastling(move) && piece.isKing && board.fullmoveNumber > 15 {
            if !board.isInCheck() {
                return "Keeping my king safe"
            }
        }
        
        return ""
    }
    
    private func isCastling(_ move: Move) -> Bool {
        return move.isKingsideCastle || move.isQueensideCastle
    }
    
    // MARK: - Helper Methods
    
    private func getMoveHistory() -> [String] {
        // This would need to track actual move history
        // For now, return empty as we don't have full game history
        return []
    }
    
    private func parseMove(_ notation: String) -> Move? {
        // Parse simple notation like "e4", "Nf3", "O-O"
        if notation == "O-O" {
            let rank = board.sideToMove ? 0 : 7
            return Move(from: Square(file: 4, rank: rank),
                       to: Square(file: 6, rank: rank),
                       isKingsideCastle: true)
        }
        if notation == "O-O-O" {
            let rank = board.sideToMove ? 0 : 7
            return Move(from: Square(file: 4, rank: rank),
                       to: Square(file: 2, rank: rank),
                       isQueensideCastle: true)
        }
        
        guard notation.count >= 2 else { return nil }
        
        let chars = Array(notation)
        var fromFile = 0
        var fromRank = 0
        var toFile = 0
        var toRank = 0
        var promotion: ChessPiece? = nil
        
        // Simple parsing for now
        if chars[0].isLetter && chars[1].isNumber {
            // e4 format
            if let f = chars[0].asciiValue, f >= 97 {
                fromFile = Int(f - 97)
            }
            fromRank = Int(String(chars[1]))! - 1
            if chars.count >= 4, chars[2].isLetter && chars[3].isNumber {
                if let f = chars[2].asciiValue, f >= 97 {
                    toFile = Int(f - 97)
                }
                toRank = Int(String(chars[3]))! - 1
            }
        }
        
        return Move(from: Square(file: fromFile, rank: fromRank),
                   to: Square(file: toFile, rank: toRank),
                   promotion: promotion)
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
}

// MARK: - String Extension
extension String {
    func capitalizingFirstLetter() -> String {
        return prefix(1).uppercased() + dropFirst()
    }
}
