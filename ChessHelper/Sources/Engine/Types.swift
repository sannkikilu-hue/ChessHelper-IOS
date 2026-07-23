import Foundation

/// Core chess types and data structures
public enum ChessPiece: Character, CaseIterable {
    case whiteKing = "K"
    case whiteQueen = "Q"
    case whiteRook = "R"
    case whiteBishop = "B"
    case whiteKnight = "N"
    case whitePawn = "P"
    case blackKing = "k"
    case blackQueen = "q"
    case blackRook = "r"
    case blackBishop = "b"
    case blackKnight = "n"
    case blackPawn = "p"
    case empty = "."
    
    public var isWhite: Bool {
        return rawValue.isUppercase
    }
    
    public var isBlack: Bool {
        return rawValue.isLowercase && rawValue != "."
    }
    
    public var isPawn: Bool {
        return self == .whitePawn || self == .blackPawn
    }
    
    public var isKnight: Bool {
        return self == .whiteKnight || self == .blackKnight
    }
    
    public var isBishop: Bool {
        return self == .whiteBishop || self == .blackBishop
    }
    
    public var isRook: Bool {
        return self == .whiteRook || self == .blackRook
    }
    
    public var isQueen: Bool {
        return self == .whiteQueen || self == .blackQueen
    }
    
    public var isKing: Bool {
        return self == .whiteKing || self == .blackKing
    }
    
    public var value: Int {
        switch self {
        case .whitePawn, .blackPawn: return 100
        case .whiteKnight, .blackKnight: return 320
        case .whiteBishop, .blackBishop: return 330
        case .whiteRook, .blackRook: return 500
        case .whiteQueen, .blackQueen: return 900
        case .whiteKing, .blackKing: return 20000
        case .empty: return 0
        }
    }
    
    public var symbol: String {
        switch self {
        case .whiteKing: return "♔"
        case .whiteQueen: return "♕"
        case .whiteRook: return "♖"
        case .whiteBishop: return "♗"
        case .whiteKnight: return "♘"
        case .whitePawn: return "♙"
        case .blackKing: return "♚"
        case .blackQueen: return "♛"
        case .blackRook: return "♜"
        case .blackBishop: return "♝"
        case .blackKnight: return "♞"
        case .blackPawn: return "♟"
        case .empty: return "."
        }
    }
}

public struct Square: Hashable, Equatable {
    public let file: Int // 0-7 (a-h)
    public let rank: Int // 0-7 (1-8)
    
    public init(file: Int, rank: Int) {
        self.file = file
        self.rank = rank
    }
    
    public init?(from notation: String) {
        guard notation.count == 2 else { return nil }
        let chars = Array(notation.lowercased())
        guard let f = chars[0].asciiValue, f >= 97, f <= 104,
              let r = Int(String(chars[1])), r >= 1, r <= 8 else { return nil }
        self.file = Int(f - 97)
        self.rank = r - 1
    }
    
    public var notation: String {
        let fileChar = Character(UnicodeScalar(97 + file)!)
        return "\(fileChar)\(rank + 1)"
    }
    
    public var index: Int {
        return rank * 8 + file
    }
    
    public static func from(index: Int) -> Square {
        return Square(file: index % 8, rank: index / 8)
    }
}

public struct Move: Equatable, Hashable {
    public let from: Square
    public let to: Square
    public let promotion: ChessPiece?
    public let isKingsideCastle: Bool
    public let isQueensideCastle: Bool
    public let isEnPassant: Bool
    
    public init(from: Square, to: Square, promotion: ChessPiece? = nil,
               isKingsideCastle: Bool = false, isQueensideCastle: Bool = false,
               isEnPassant: Bool = false) {
        self.from = from
        self.to = to
        self.promotion = promotion
        self.isKingsideCastle = isKingsideCastle
        self.isQueensideCastle = isQueensideCastle
        self.isEnPassant = isEnPassant
    }
    
    public var notation: String {
        if isKingsideCastle { return "O-O" }
        if isQueensideCastle { return "O-O-O" }
        
        var result = from.notation + to.notation
        if let promo = promotion {
            switch promo {
            case .whiteQueen, .blackQueen: result += "q"
            case .whiteRook, .blackRook: result += "r"
            case .whiteBishop, .blackBishop: result += "b"
            case .whiteKnight, .blackKnight: result += "n"
            default: break
            }
        }
        return result
    }
    
    public var uci: String {
        return from.notation + to.notation + (promotion != nil ? String(promotion!.rawValue).lowercased() : "")
    }
}

public enum GameResult {
    case whiteWins
    case blackWins
    case draw
    case ongoing
}

public enum CastlingRights: OptionSet {
    case whiteKingside = 1
    case whiteQueenside = 2
    case blackKingside = 4
    case blackQueenside = 8
    
    public var fenChar: Character? {
        switch self {
        case .whiteKingside: return "K"
        case .whiteQueenside: return "Q"
        case .blackKingside: return "k"
        case .blackQueenside: return "q"
        default: return nil
        }
    }
}

public enum OpeningCategory: String, CaseIterable {
    case open = "Open Games"
    case semiOpen = "Semi-Open Games"
    case closed = "Closed Games"
    case semiClosed = "Semi-Closed Games"
    case flank = "Flank Openings"
    case indian = "Indian Systems"
    case other = "Other"
}
