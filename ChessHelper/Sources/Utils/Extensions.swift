import Foundation

// MARK: - Common Chess Utilities

public struct ChessUtils {
    
    /// Convert standard algebraic notation (SAN) to UCI format
    public static func sanToUCI(_ san: String, board: Board) -> String? {
        // Simple conversion - in production, would need full legal move validation
        guard san.count >= 4 else { return nil }
        
        // Handle castling
        if san == "O-O" || san == "0-0" {
            let rank = board.sideToMove ? 0 : 7
            return "e\(rank+1)g\(rank+1)"
        }
        if san == "O-O-O" || san == "0-0-0" {
            let rank = board.sideToMove ? 0 : 7
            return "e\(rank+1)c\(rank+1)"
        }
        
        // Parse regular moves like "Nf3", "e4", "Bxc6"
        var clean = san.replacingOccurrences(of: "+", with: "")
        clean = clean.replacingOccurrences(of: "#", with: "")
        
        let promotion: String?
        if clean.contains("=") {
            let parts = clean.components(separatedBy: "=")
            clean = parts[0]
            switch parts[1].uppercased() {
            case "Q": promotion = "q"
            case "R": promotion = "r"
            case "B": promotion = "b"
            case "N": promotion = "n"
            default: promotion = nil
            }
        } else {
            promotion = nil
        }
        
        // Determine destination
        let destStr = String(clean.suffix(2))
        guard let dest = Square(from: destStr) else { return nil }
        
        // Determine piece type
        var pieceType = ""
        var fromStr = ""
        
        for char in clean.dropLast(2) {
            if char.isUppercase {
                pieceType = char.lowercased()
            } else if char.isNumber {
                fromStr.append(char)
            } else if char.isLowercase && char.isLetter {
                fromStr.append(char)
            }
        }
        
        // Default to pawn
        if pieceType.isEmpty {
            pieceType = "p"
        }
        
        return dest.notation + (promotion ?? "")
    }
    
    /// Parse FEN to get piece positions
    public static func parseFENPieces(_ fen: String) -> [[ChessPiece]] {
        var board: [[ChessPiece]] = Array(repeating: Array(repeating: .empty, count: 8), count: 8)
        
        let parts = fen.split(separator: " ")
        let ranks = parts[0].split(separator: "/")
        
        for (rankIdx, rank) in ranks.enumerated() {
            var fileIdx = 0
            for char in rank {
                if char.isNumber, let skip = Int(String(char)) {
                    fileIdx += skip
                } else if let piece = ChessPiece(rawValue: char) {
                    board[7 - rankIdx][fileIdx] = piece
                    fileIdx += 1
                }
            }
        }
        
        return board
    }
    
    /// Get all squares a piece attacks
    public static func attacksFrom(_ square: Square, piece: ChessPiece, board: Board) -> [Square] {
        var attacks: [Square] = []
        
        switch piece {
        case .whitePawn, .blackPawn:
            let dir = piece.isWhite ? 1 : -1
            for df in [-1, 1] {
                let target = Square(file: square.file + df, rank: square.rank + dir)
                if target.file >= 0 && target.file < 8 {
                    attacks.append(target)
                }
            }
            
        case .whiteKnight, .blackKnight:
            let deltas = [[-2, -1], [-2, 1], [-1, -2], [-1, 2], [1, -2], [1, 2], [2, -1], [2, 1]]
            for delta in deltas {
                let target = Square(file: square.file + delta[0], rank: square.rank + delta[1])
                if target.file >= 0 && target.file < 8 && target.rank >= 0 && target.rank < 8 {
                    attacks.append(target)
                }
            }
            
        case .whiteBishop, .blackBishop:
            let deltas = [[-1, -1], [-1, 1], [1, -1], [1, 1]]
            for delta in deltas {
                var cur = Square(file: square.file + delta[0], rank: square.rank + delta[1])
                while cur.file >= 0 && cur.file < 8 && cur.rank >= 0 && cur.rank < 8 {
                    attacks.append(cur)
                    if board.piece(at: cur) != .empty { break }
                    cur = Square(file: cur.file + delta[0], rank: cur.rank + delta[1])
                }
            }
            
        case .whiteRook, .blackRook:
            let deltas = [[-1, 0], [1, 0], [0, -1], [0, 1]]
            for delta in deltas {
                var cur = Square(file: square.file + delta[0], rank: square.rank + delta[1])
                while cur.file >= 0 && cur.file < 8 && cur.rank >= 0 && cur.rank < 8 {
                    attacks.append(cur)
                    if board.piece(at: cur) != .empty { break }
                    cur = Square(file: cur.file + delta[0], rank: cur.rank + delta[1])
                }
            }
            
        case .whiteQueen, .blackQueen:
            // Bishop + Rook attacks
            let deltas = [[-1, -1], [-1, 1], [1, -1], [1, 1], [-1, 0], [1, 0], [0, -1], [0, 1]]
            for delta in deltas {
                var cur = Square(file: square.file + delta[0], rank: square.rank + delta[1])
                while cur.file >= 0 && cur.file < 8 && cur.rank >= 0 && cur.rank < 8 {
                    attacks.append(cur)
                    if board.piece(at: cur) != .empty { break }
                    cur = Square(file: cur.file + delta[0], rank: cur.rank + delta[1])
                }
            }
            
        case .whiteKing, .blackKing:
            let deltas = [[-1, -1], [-1, 0], [-1, 1], [0, -1], [0, 1], [1, -1], [1, 0], [1, 1]]
            for delta in deltas {
                let target = Square(file: square.file + delta[0], rank: square.rank + delta[1])
                if target.file >= 0 && target.file < 8 && target.rank >= 0 && target.rank < 8 {
                    attacks.append(target)
                }
            }
            
        case .empty:
            break
        }
        
        return attacks
    }
    
    /// Check if a square is defended
    public static func isDefended(_ square: Square, byWhite: Bool, board: Board) -> Bool {
        let pieces = byWhite ? board.whitePieces : board.blackPieces
        
        for (fromSquare, piece) in pieces {
            let attacks = attacksFrom(fromSquare, piece: piece, board: board)
            if attacks.contains(square) {
                return true
            }
        }
        
        return false
    }
    
    /// Calculate material balance
    public static func materialBalance(board: Board) -> Int {
        var balance = 0
        
        for rank in 0..<8 {
            for file in 0..<8 {
                let piece = board.piece(at: Square(file: file, rank: rank))
                if piece.isWhite {
                    balance += piece.value
                } else if piece.isBlack {
                    balance -= piece.value
                }
            }
        }
        
        return balance
    }
    
    /// Check for drawing material
    public static func isDrawingMaterial(board: Board) -> Bool {
        let whitePieces = board.whitePieces
        let blackPieces = board.blackPieces
        
        // K vs K
        if whitePieces.count == 1 && blackPieces.count == 1 { return true }
        
        // KB vs K
        if whitePieces.count == 1 && blackPieces.count == 1 {
            if whitePieces.values.first!.isBishop || blackPieces.values.first!.isBishop { return true }
        }
        
        // KN vs K
        if whitePieces.count == 1 && blackPieces.count == 1 {
            if whitePieces.values.first!.isKnight || blackPieces.values.first!.isKnight { return true }
        }
        
        return false
    }
    
    /// Get principal variation from move list
    public static func formatPrincipalVariation(_ moves: [Move]) -> String {
        var pv = ""
        for (index, move) in moves.enumerated() {
            if index % 2 == 0 {
                pv += "\(index / 2 + 1). \(move.notation) "
            } else {
                pv += "\(move.notation) "
            }
        }
        return pv.trimmingCharacters(in: .whitespaces)
    }
}

// MARK: - PGN Parser
public struct PGNParser {
    
    public struct ParsedGame {
        public var headers: [String: String] = [:]
        public var moves: [String] = []
    }
    
    /// Parse PGN string into structured game
    public static func parse(_ pgn: String) -> ParsedGame {
        var game = ParsedGame()
        
        let lines = pgn.components(separatedBy: "\n")
        var inMoveSection = false
        var moveText = ""
        
        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            
            // Parse headers
            if trimmed.hasPrefix("[") {
                inMoveSection = false
                if let (key, value) = parseHeader(trimmed) {
                    game.headers[key] = value
                }
            } else if !trimmed.isEmpty && !inMoveSection {
                inMoveSection = true
                moveText = trimmed
            } else if inMoveSection {
                moveText += " " + trimmed
            }
        }
        
        // Parse moves
        game.moves = parseMoves(moveText)
        
        return game
    }
    
    private static func parseHeader(_ line: String) -> (String, String)? {
        guard line.hasPrefix("[") && line.hasSuffix("]") else { return nil }
        
        let content = String(line.dropFirst().dropLast())
        let parts = content.components(separatedBy: "\"")
        guard parts.count >= 2 else { return nil }
        
        let key = parts[0].trimmingCharacters(in: .whitespaces)
        let value = parts[1]
        
        return (key, value)
    }
    
    private static func parseMoves(_ text: String) -> [String] {
        var moves: [String] = []
        
        // Remove comments
        var clean = text.replacingOccurrences(of: "\\{[^}]*\\}", with: "", options: .regularExpression)
        
        // Remove move numbers
        clean = clean.replacingOccurrences(of: "\\d+\\.\\s*", with: " ", options: .regularExpression)
        
        // Remove result
        clean = clean.replacingOccurrences(of: "(1-0|0-1|1/2-1/2|\\*)", with: "", options: .regularExpression)
        
        // Split into moves
        let tokens = clean.components(separatedBy: .whitespaces)
        
        for token in tokens {
            let move = token.trimmingCharacters(in: .punctuationCharacters)
            if !move.isEmpty && isLegalMoveNotation(move) {
                moves.append(move)
            }
        }
        
        return moves
    }
    
    private static func isLegalMoveNotation(_ move: String) -> Bool {
        // Basic check - starts with capital letter or pawn file
        if move.first?.isUppercase == true {
            return true
        }
        if let first = move.first, first.isLetter && first.isLowercase {
            return true
        }
        return false
    }
}

// MARK: - FEN Generator
public struct FENGenerator {
    
    /// Generate FEN from board state
    public static func generate(board: Board) -> String {
        return board.toFEN()
    }
    
    /// Get FEN without move clocks
    public static func positionOnly(board: Board) -> String {
        let fen = board.toFEN()
        let parts = fen.split(separator: " ")
        return parts.prefix(4).joined(separator: " ")
    }
}
