import Foundation

/// Represents a chess position with all game state
public class Board {
    public private(set) var squares: [[ChessPiece]]
    public var sideToMove: Bool // true = white, false = black
    public var castlingRights: CastlingRights
    public var enPassantSquare: Square?
    public var halfmoveClock: Int
    public var fullmoveNumber: Int
    public var positionHistory: [String] // FEN positions for repetition detection
    
    // Piece location caches for performance
    private var _whitePieces: [Square: ChessPiece]?
    private var _blackPieces: [Square: ChessPiece]?
    
    public init() {
        squares = Array(repeating: Array(repeating: ChessPiece.empty, count: 8), count: 8)
        sideToMove = true
        castlingRights = [.whiteKingside, .whiteQueenside, .blackKingside, .blackQueenside]
        enPassantSquare = nil
        halfmoveClock = 0
        fullmoveNumber = 1
        positionHistory = []
    }
    
    public convenience init(fen: String) {
        self.init()
        setFromFEN(fen)
    }
    
    public func copy() -> Board {
        let newBoard = Board()
        newBoard.squares = self.squares
        newBoard.sideToMove = self.sideToMove
        newBoard.castlingRights = self.castlingRights
        newBoard.enPassantSquare = self.enPassantSquare
        newBoard.halfmoveClock = self.halfmoveClock
        newBoard.fullmoveNumber = self.fullmoveNumber
        newBoard.positionHistory = self.positionHistory
        return newBoard
    }
    
    // MARK: - FEN Handling
    
    public func setFromFEN(_ fen: String) {
        let parts = fen.split(separator: " ")
        
        // Reset board
        squares = Array(repeating: Array(repeating: ChessPiece.empty, count: 8), count: 8)
        
        // Parse piece placement
        let ranks = parts[0].split(separator: "/")
        for (rankIdx, rank) in ranks.enumerated() {
            var fileIdx = 0
            for char in rank {
                if char.isNumber, let skip = Int(String(char)) {
                    fileIdx += skip
                } else if let piece = ChessPiece(rawValue: char) {
                    squares[7 - rankIdx][fileIdx] = piece
                    fileIdx += 1
                }
            }
        }
        
        // Side to move
        sideToMove = parts.count > 1 && parts[1] == "w"
        
        // Castling rights
        castlingRights = []
        if parts.count > 2 {
            let castlingStr = String(parts[2])
            if castlingStr.contains("K") { castlingRights.insert(.whiteKingside) }
            if castlingStr.contains("Q") { castlingRights.insert(.whiteQueenside) }
            if castlingStr.contains("k") { castlingRights.insert(.blackKingside) }
            if castlingStr.contains("q") { castlingRights.insert(.blackQueenside) }
            if castlingStr == "-" { castlingRights = [] }
        }
        
        // En passant square
        enPassantSquare = nil
        if parts.count > 3 {
            let epStr = String(parts[3])
            if epStr != "-" {
                enPassantSquare = Square(from: epStr)
            }
        }
        
        // Halfmove clock
        halfmoveClock = parts.count > 4 ? Int(parts[4]) ?? 0 : 0
        
        // Fullmove number
        fullmoveNumber = parts.count > 5 ? Int(parts[5]) ?? 1 : 1
    }
    
    public func toFEN() -> String {
        var parts: [String] = []
        
        // Piece placement
        var rankStrs: [String] = []
        for rank in (0..<8).reversed() {
            var rankStr = ""
            var emptyCount = 0
            for file in 0..<8 {
                let piece = squares[rank][file]
                if piece == .empty {
                    emptyCount += 1
                } else {
                    if emptyCount > 0 {
                        rankStr += String(emptyCount)
                        emptyCount = 0
                    }
                    rankStr += String(piece.rawValue)
                }
            }
            if emptyCount > 0 {
                rankStr += String(emptyCount)
            }
            rankStrs.append(rankStr)
        }
        parts.append(rankStrs.joined(separator: "/"))
        
        // Side to move
        parts.append(sideToMove ? "w" : "b")
        
        // Castling rights
        var castlingStr = ""
        if castlingRights.contains(.whiteKingside) { castlingStr += "K" }
        if castlingRights.contains(.whiteQueenside) { castlingStr += "Q" }
        if castlingRights.contains(.blackKingside) { castlingStr += "k" }
        if castlingRights.contains(.blackQueenside) { castlingStr += "q" }
        parts.append(castlingStr.isEmpty ? "-" : castlingStr)
        
        // En passant
        parts.append(enPassantSquare?.notation ?? "-")
        
        // Clocks
        parts.append(String(halfmoveClock))
        parts.append(String(fullmoveNumber))
        
        return parts.joined(separator: " ")
    }
    
    // MARK: - Piece Access
    
    public func piece(at square: Square) -> ChessPiece {
        return squares[square.rank][square.file]
    }
    
    public func piece(at index: Int) -> ChessPiece {
        return squares[index / 8][index % 8]
    }
    
    public func setPiece(_ piece: ChessPiece, at square: Square) {
        squares[square.rank][square.file] = piece
        invalidateCache()
    }
    
    public func removePiece(at square: Square) {
        squares[square.rank][square.file] = .empty
        invalidateCache()
    }
    
    private func invalidateCache() {
        _whitePieces = nil
        _blackPieces = nil
    }
    
    public var whitePieces: [Square: ChessPiece] {
        if _whitePieces == nil {
            _whitePieces = [:]
            for rank in 0..<8 {
                for file in 0..<8 {
                    let piece = squares[rank][file]
                    if piece.isWhite {
                        _whitePieces![Square(file: file, rank: rank)] = piece
                    }
                }
            }
        }
        return _whitePieces!
    }
    
    public var blackPieces: [Square: ChessPiece] {
        if _blackPieces == nil {
            _blackPieces = [:]
            for rank in 0..<8 {
                for file in 0..<8 {
                    let piece = squares[rank][file]
                    if piece.isBlack {
                        _blackPieces![Square(file: file, rank: rank)] = piece
                    }
                }
            }
        }
        return _blackPieces!
    }
    
    public func kingSquare(isWhite: Bool) -> Square? {
        let pieces = isWhite ? whitePieces : blackPieces
        for (square, piece) in pieces {
            if piece.isKing { return square }
        }
        return nil
    }
    
    // MARK: - Move Generation
    
    public func pseudoLegalMoves() -> [Move] {
        var moves: [Move] = []
        let pieces = sideToMove ? whitePieces : blackPieces
        
        for (square, piece) in pieces {
            switch piece {
            case .whitePawn, .blackPawn:
                generatePawnMoves(from: square, moves: &moves)
            case .whiteKnight, .blackKnight:
                generateKnightMoves(from: square, moves: &moves)
            case .whiteBishop, .blackBishop:
                generateBishopMoves(from: square, moves: &moves)
            case .whiteRook, .blackRook:
                generateRookMoves(from: square, moves: &moves)
            case .whiteQueen, .blackQueen:
                generateQueenMoves(from: square, moves: &moves)
            case .whiteKing, .blackKing:
                generateKingMoves(from: square, moves: &moves)
            case .empty:
                break
            }
        }
        
        return moves
    }
    
    private func generatePawnMoves(from: Square, moves: inout [Move]) {
        let direction = sideToMove ? 1 : -1
        let startRank = sideToMove ? 1 : 6
        let promotionRank = sideToMove ? 7 : 0
        
        // Forward move
        let oneForward = Square(file: from.file, rank: from.rank + direction)
        if isValidSquare(oneForward) && piece(at: oneForward) == .empty {
            if oneForward.rank == promotionRank {
                for promo in [ChessPiece.whiteQueen, ChessPiece.whiteRook, ChessPiece.whiteBishop, ChessPiece.whiteKnight] {
                    let actualPromo = sideToMove ? promo : ChessPiece(rawValue: promo.rawValue.lowercased().first!)!
                    moves.append(Move(from: from, to: oneForward, promotion: actualPromo))
                }
            } else {
                moves.append(Move(from: from, to: oneForward))
                
                // Double push from start
                if from.rank == startRank {
                    let twoForward = Square(file: from.file, rank: from.rank + 2 * direction)
                    if piece(at: twoForward) == .empty {
                        moves.append(Move(from: from, to: twoForward))
                    }
                }
            }
        }
        
        // Captures
        for df in [-1, 1] {
            let captureFile = from.file + df
            if captureFile >= 0 && captureFile < 8 {
                let target = Square(file: captureFile, rank: from.rank + direction)
                if isValidSquare(target) {
                    let targetPiece = piece(at: target)
                    if targetPiece != .empty && targetPiece.isWhite != sideToMove {
                        if target.rank == promotionRank {
                            for promo in [ChessPiece.whiteQueen, ChessPiece.whiteRook, ChessPiece.whiteBishop, ChessPiece.whiteKnight] {
                                let actualPromo = sideToMove ? promo : ChessPiece(rawValue: promo.rawValue.lowercased().first!)!
                                moves.append(Move(from: from, to: target, promotion: actualPromo))
                            }
                        } else {
                            moves.append(Move(from: from, to: target))
                        }
                    }
                    
                    // En passant
                    if let epSquare = enPassantSquare, target == epSquare {
                        moves.append(Move(from: from, to: target, isEnPassant: true))
                    }
                }
            }
        }
    }
    
    private func generateKnightMoves(from: Square, moves: inout [Move]) {
        let deltas = [[-2, -1], [-2, 1], [-1, -2], [-1, 2], [1, -2], [1, 2], [2, -1], [2, 1]]
        
        for delta in deltas {
            let newFile = from.file + delta[0]
            let newRank = from.rank + delta[1]
            let target = Square(file: newFile, rank: newRank)
            
            if isValidSquare(target) {
                let targetPiece = piece(at: target)
                if targetPiece == .empty || targetPiece.isWhite != sideToMove {
                    moves.append(Move(from: from, to: target))
                }
            }
        }
    }
    
    private func generateSlidingMoves(from: Square, deltas: [[Int]], moves: inout [Move]) {
        for delta in deltas {
            var currentFile = from.file + delta[0]
            var currentRank = from.rank + delta[1]
            
            while currentFile >= 0 && currentFile < 8 && currentRank >= 0 && currentRank < 8 {
                let target = Square(file: currentFile, rank: currentRank)
                let targetPiece = piece(at: target)
                
                if targetPiece == .empty {
                    moves.append(Move(from: from, to: target))
                } else {
                    if targetPiece.isWhite != sideToMove {
                        moves.append(Move(from: from, to: target))
                    }
                    break
                }
                
                currentFile += delta[0]
                currentRank += delta[1]
            }
        }
    }
    
    private func generateBishopMoves(from: Square, moves: inout [Move]) {
        generateSlidingMoves(from: from, deltas: [[-1, -1], [-1, 1], [1, -1], [1, 1]], moves: &moves)
    }
    
    private func generateRookMoves(from: Square, moves: inout [Move]) {
        generateSlidingMoves(from: from, deltas: [[-1, 0], [1, 0], [0, -1], [0, 1]], moves: &moves)
    }
    
    private func generateQueenMoves(from: Square, moves: inout [Move]) {
        generateSlidingMoves(from: from, deltas: [[-1, -1], [-1, 1], [1, -1], [1, 1], [-1, 0], [1, 0], [0, -1], [0, 1]], moves: &moves)
    }
    
    private func generateKingMoves(from: Square, moves: inout [Move]) {
        let deltas = [[-1, -1], [-1, 0], [-1, 1], [0, -1], [0, 1], [1, -1], [1, 0], [1, 1]]
        
        for delta in deltas {
            let newFile = from.file + delta[0]
            let newRank = from.rank + delta[1]
            let target = Square(file: newFile, rank: newRank)
            
            if isValidSquare(target) {
                let targetPiece = piece(at: target)
                if targetPiece == .empty || targetPiece.isWhite != sideToMove {
                    moves.append(Move(from: from, to: target))
                }
            }
        }
        
        // Castling
        let kingRank = sideToMove ? 0 : 7
        
        // Kingside
        if from.rank == kingRank && from.file == 4 {
            if canCastleKingside() {
                moves.append(Move(from: from, to: Square(file: 6, rank: kingRank), isKingsideCastle: true))
            }
            // Queenside
            if canCastleQueenside() {
                moves.append(Move(from: from, to: Square(file: 2, rank: kingRank), isQueensideCastle: true))
            }
        }
    }
    
    private func canCastleKingside() -> Bool {
        let rights: CastlingRights = sideToMove ? .whiteKingside : .blackKingside
        guard castlingRights.contains(rights) else { return false }
        
        let rank = sideToMove ? 0 : 7
        guard piece(at: Square(file: 5, rank: rank)) == .empty,
              piece(at: Square(file: 6, rank: rank)) == .empty else { return false }
        
        // Can't castle through or out of check
        return !isSquareAttacked(Square(file: 4, rank: rank), byWhite: !sideToMove) &&
               !isSquareAttacked(Square(file: 5, rank: rank), byWhite: !sideToMove) &&
               !isSquareAttacked(Square(file: 6, rank: rank), byWhite: !sideToMove)
    }
    
    private func canCastleQueenside() -> Bool {
        let rights: CastlingRights = sideToMove ? .whiteQueenside : .blackQueenside
        guard castlingRights.contains(rights) else { return false }
        
        let rank = sideToMove ? 0 : 7
        guard piece(at: Square(file: 1, rank: rank)) == .empty,
              piece(at: Square(file: 2, rank: rank)) == .empty,
              piece(at: Square(file: 3, rank: rank)) == .empty else { return false }
        
        // Can't castle through or out of check
        return !isSquareAttacked(Square(file: 4, rank: rank), byWhite: !sideToMove) &&
               !isSquareAttacked(Square(file: 3, rank: rank), byWhite: !sideToMove) &&
               !isSquareAttacked(Square(file: 2, rank: rank), byWhite: !sideToMove)
    }
    
    private func isValidSquare(_ square: Square) -> Bool {
        return square.file >= 0 && square.file < 8 && square.rank >= 0 && square.rank < 8
    }
    
    // MARK: - Legality & Game State
    
    public func isSquareAttacked(_ square: Square, byWhite: Bool) -> Bool {
        let originalSide = sideToMove
        sideToMove = byWhite
        let moves = pseudoLegalMoves()
        sideToMove = originalSide
        
        for move in moves {
            if move.to == square {
                return true
            }
        }
        return false
    }
    
    public func isKingInCheck(isWhite: Bool) -> Bool {
        guard let kingSq = kingSquare(isWhite: isWhite) else { return false }
        return isSquareAttacked(kingSq, byWhite: !isWhite)
    }
    
    public func isInCheck() -> Bool {
        return isKingInCheck(isWhite: sideToMove)
    }
    
    public func legalMoves() -> [Move] {
        return pseudoLegalMoves().filter { move in
            let boardCopy = copy()
            boardCopy.makeMove(move)
            return !boardCopy.isKingInCheck(isWhite: sideToMove)
        }
    }
    
    public func isLegalMove(_ move: Move) -> Bool {
        return legalMoves().contains(move)
    }
    
    public func makeMove(_ move: Move) {
        let piece = piece(at: move.from)
        
        // Handle castling
        if move.isKingsideCastle {
            removePiece(at: move.from)
            removePiece(at: move.to)
            setPiece(piece, at: move.to)
            let rook = sideToMove ? ChessPiece.whiteRook : ChessPiece.blackRook
            setPiece(rook, at: Square(file: 5, rank: move.from.rank))
        } else if move.isQueensideCastle {
            removePiece(at: move.from)
            removePiece(at: move.to)
            setPiece(piece, at: move.to)
            let rook = sideToMove ? ChessPiece.whiteRook : ChessPiece.blackRook
            setPiece(rook, at: Square(file: 3, rank: move.from.rank))
        } else {
            // Regular move or capture
            removePiece(at: move.from)
            if !move.isEnPassant {
                removePiece(at: move.to)
            }
            var newPiece = piece
            if let promo = move.promotion {
                newPiece = promo
            }
            setPiece(newPiece, at: move.to)
            
            // En passant capture
            if move.isEnPassant {
                let capturedPawnSquare = Square(file: move.to.file, rank: move.from.rank)
                removePiece(at: capturedPawnSquare)
            }
        }
        
        // Update castling rights
        if piece.isKing {
            if sideToMove {
                castlingRights.remove(.whiteKingside)
                castlingRights.remove(.whiteQueenside)
            } else {
                castlingRights.remove(.blackKingside)
                castlingRights.remove(.blackQueenside)
            }
        }
        if piece.isRook {
            if move.from == Square(file: 0, rank: 0) { castlingRights.remove(.whiteQueenside) }
            if move.from == Square(file: 7, rank: 0) { castlingRights.remove(.whiteKingside) }
            if move.from == Square(file: 0, rank: 7) { castlingRights.remove(.blackQueenside) }
            if move.from == Square(file: 7, rank: 7) { castlingRights.remove(.blackKingside) }
        }
        if move.to == Square(file: 0, rank: 0) { castlingRights.remove(.whiteQueenside) }
        if move.to == Square(file: 7, rank: 0) { castlingRights.remove(.whiteKingside) }
        if move.to == Square(file: 0, rank: 7) { castlingRights.remove(.blackQueenside) }
        if move.to == Square(file: 7, rank: 7) { castlingRights.remove(.blackQueenside) }
        
        // Update en passant square
        enPassantSquare = nil
        if piece.isPawn && abs(move.to.rank - move.from.rank) == 2 {
            enPassantSquare = Square(file: move.from.file, rank: (move.from.rank + move.to.rank) / 2)
        }
        
        // Update clocks
        if piece.isPawn || piece(at: move.to) != .empty {
            halfmoveClock = 0
        } else {
            halfmoveClock += 1
        }
        
        if !sideToMove {
            fullmoveNumber += 1
        }
        
        // Update position history for repetition
        positionHistory.append(toFEN())
        
        sideToMove.toggle()
    }
    
    public func unmakeMove(_ move: Move, capturedPiece: ChessPiece?, oldCastling: CastlingRights,
                           oldEP: Square?, oldHalfmove: Int, oldFullmove: Int) {
        sideToMove.toggle()
        
        let piece = piece(at: move.to)
        var revertedPiece = piece
        
        if let promo = move.promotion {
            revertedPiece = sideToMove ? ChessPiece.whitePawn : ChessPiece.blackPawn
        }
        
        removePiece(at: move.to)
        setPiece(revertedPiece, at: move.from)
        
        // Restore captured piece
        if move.isEnPassant {
            let capturedPawnSquare = Square(file: move.to.file, rank: move.from.rank)
            setPiece(sideToMove ? ChessPiece.blackPawn : ChessPiece.whitePawn, at: capturedPawnSquare)
        } else if let captured = capturedPiece {
            setPiece(captured, at: move.to)
        }
        
        // Handle castling restoration
        if move.isKingsideCastle {
            let rook = sideToMove ? ChessPiece.whiteRook : ChessPiece.blackRook
            removePiece(at: Square(file: 5, rank: move.from.rank))
            setPiece(rook, at: Square(file: 7, rank: move.from.rank))
        } else if move.isQueensideCastle {
            let rook = sideToMove ? ChessPiece.whiteRook : ChessPiece.blackRook
            removePiece(at: Square(file: 3, rank: move.from.rank))
            setPiece(rook, at: Square(file: 0, rank: move.from.rank))
        }
        
        // Restore state
        castlingRights = oldCastling
        enPassantSquare = oldEP
        halfmoveClock = oldHalfmove
        fullmoveNumber = oldFullmove
        
        if !positionHistory.isEmpty {
            positionHistory.removeLast()
        }
    }
    
    // MARK: - Game State Detection
    
    public func isCheckmate() -> Bool {
        return legalMoves().isEmpty && isInCheck()
    }
    
    public func isStalemate() -> Bool {
        return legalMoves().isEmpty && !isInCheck()
    }
    
    public func isDrawByRepetition() -> Bool {
        let currentFen = toFEN()
        var count = 0
        for pos in positionHistory {
            if pos == currentFen {
                count += 1
                if count >= 3 {
                    return true
                }
            }
        }
        return false
    }
    
    public func isDrawByMaterial() -> Bool {
        let whiteNonPawns = whitePieces.values.filter { !$0.isPawn && !$0.isKing }
        let blackNonPawns = blackPieces.values.filter { !$0.isPawn && !$0.isKing }
        
        // K vs K
        if whiteNonPawns.isEmpty && blackNonPawns.isEmpty { return true }
        
        // KB vs KB (same color)
        if whiteNonPawns.count == 1 && blackNonPawns.isEmpty {
            if whiteNonPawns.first!.isBishop { return true }
        }
        if blackNonPawns.count == 1 && whiteNonPawns.isEmpty {
            if blackNonPawns.first!.isBishop { return true }
        }
        
        // KN vs K or K vs KN
        if whiteNonPawns.isEmpty && blackNonPawns.count == 1 && blackNonPawns.first!.isKnight { return true }
        if blackNonPawns.isEmpty && whiteNonPawns.count == 1 && whiteNonPawns.first!.isKnight { return true }
        
        return false
    }
    
    public func isDraw() -> Bool {
        return halfmoveClock >= 100 || isDrawByRepetition() || isDrawByMaterial() || isStalemate()
    }
    
    public func gameResult() -> GameResult {
        if isCheckmate() {
            return sideToMove ? .blackWins : .whiteWins
        }
        if isDraw() {
            return .draw
        }
        return .ongoing
    }
    
    // MARK: - Display
    
    public func toASCII() -> String {
        var result = "  +-----------------+\n"
        for rank in (0..<8).reversed() {
            result += "\(rank + 1) | "
            for file in 0..<8 {
                result += "\(squares[rank][file].symbol) "
            }
            result += "|\n"
        }
        result += "  +-----------------+\n    a b c d e f g h"
        return result
    }
}

// MARK: - Starting Position
extension Board {
    public static func startingPosition() -> Board {
        let board = Board()
        let backRank: [ChessPiece] = [.whiteRook, .whiteKnight, .whiteBishop, .whiteQueen,
                                       .whiteKing, .whiteBishop, .whiteKnight, .whiteRook]
        let frontRank: [ChessPiece] = [.whitePawn, .whitePawn, .whitePawn, .whitePawn,
                                       .whitePawn, .whitePawn, .whitePawn, .whitePawn]
        let blackFrontRank: [ChessPiece] = [.blackPawn, .blackPawn, .blackPawn, .blackPawn,
                                            .blackPawn, .blackPawn, .blackPawn, .blackPawn]
        let blackBackRank: [ChessPiece] = [.blackRook, .blackKnight, .blackBishop, .blackQueen,
                                           .blackKing, .blackBishop, .blackKnight, .blackRook]
        
        for file in 0..<8 {
            board.squares[0][file] = backRank[file]
            board.squares[1][file] = frontRank[file]
            board.squares[6][file] = blackFrontRank[file]
            board.squares[7][file] = blackBackRank[file]
        }
        
        return board
    }
}
