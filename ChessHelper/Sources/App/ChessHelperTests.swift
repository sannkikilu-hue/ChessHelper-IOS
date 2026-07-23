import XCTest
@testable import ChessHelper

final class ChessHelperTests: XCTestCase {

    // MARK: - Board Tests
    
    func testStartingPosition() {
        let board = Board.startingPosition()
        
        // Check white pieces
        XCTAssertEqual(board.piece(at: Square(file: 0, rank: 0)), .whiteRook)
        XCTAssertEqual(board.piece(at: Square(file: 4, rank: 0)), .whiteKing)
        XCTAssertEqual(board.piece(at: Square(file: 0, rank: 1)), .whitePawn)
        
        // Check black pieces
        XCTAssertEqual(board.piece(at: Square(file: 4, rank: 7)), .blackKing)
        XCTAssertEqual(board.piece(at: Square(file: 0, rank: 7)), .blackRook)
        
        // Check empty squares
        XCTAssertEqual(board.piece(at: Square(file: 3, rank: 3)), .empty)
    }
    
    func testFENParsing() {
        let board = Board(fen: "rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1")
        
        XCTAssertEqual(board.piece(at: Square(file: 4, rank: 3)), .whitePawn)
        XCTAssertEqual(board.sideToMove, false)
        XCTAssertEqual(board.enPassantSquare, Square(from: "e3"))
    }
    
    func testMoveGeneration() {
        let board = Board.startingPosition()
        let moves = board.legalMoves()
        
        // Starting position should have 20 legal moves
        XCTAssertEqual(moves.count, 20)
    }
    
    func testCastlingRights() {
        var board = Board.startingPosition()
        
        // White should have full castling rights
        XCTAssertTrue(board.castlingRights.contains(.whiteKingside))
        XCTAssertTrue(board.castlingRights.contains(.whiteQueenside))
        
        // Make king move
        let move = Move(from: Square(file: 4, rank: 0), to: Square(file: 5, rank: 0))
        board.makeMove(move)
        
        // Should lose castling rights
        XCTAssertFalse(board.castlingRights.contains(.whiteKingside))
        XCTAssertFalse(board.castlingRights.contains(.whiteQueenside))
    }
    
    func testCheckDetection() {
        let board = Board(fen: "r1bqkbnr/pppp1ppp/2n5/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq - 4 4")
        
        // Black knight attacks white king position
        XCTAssertTrue(board.isInCheck())
    }
    
    func testCheckmateDetection() {
        let board = Board(fen: "r1bqkbnr/pppp1ppp/2n5/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq - 4 4")
        
        // Scholar's mate position
        XCTAssertTrue(board.isCheckmate())
    }
    
    // MARK: - Opening Book Tests
    
    func testOpeningIdentification() {
        let book = OpeningBook()
        
        let ruyLopez = book.getOpening(for: ["e4", "e5", "Nf3", "Nc6", "Bb5"])
        XCTAssertEqual(ruyLopez?.name, "Ruy Lopez (Spanish Game)")
        
        let sicilian = book.getOpening(for: ["e4", "c5"])
        XCTAssertEqual(sicilian?.name, "Sicilian Defense")
        
        let italian = book.getOpening(for: ["e4", "e5", "Nf3", "Nc6", "Bc4", "Bc5"])
        XCTAssertEqual(italian?.name, "Italian Game (Giuoco Piano)")
    }
    
    func testOpeningSuggestions() {
        let book = OpeningBook()
        
        let suggestions = book.getSuggestedMoves(for: ["e4"])
        XCTAssertFalse(suggestions.isEmpty)
        
        // After 1.e4, e5 should be a common suggestion
        let suggestions2 = book.getSuggestedMoves(for: ["e4", "e5"])
        XCTAssertTrue(suggestions2.contains("Nf3"))
    }
    
    func testOpeningCategories() {
        let book = OpeningBook()
        
        let openGames = book.getOpenings(in: .open)
        XCTAssertFalse(openGames.isEmpty)
        
        let sicilianDefense = book.getOpening(byEco: "B32")
        XCTAssertEqual(sicilianDefense?.category, .semiOpen)
    }
    
    func testOpeningSearch() {
        let book = OpeningBook()
        
        let results = book.searchOpenings(query: "Sicilian")
        XCTAssertFalse(results.isEmpty)
        XCTAssertTrue(results.allSatisfy { $0.name.contains("Sicilian") })
    }
    
    // MARK: - Human-Like Engine Tests
    
    func testEngineCreation() {
        let board = Board.startingPosition()
        let engine = HumanLikeChessEngine(board: board, skillLevel: .intermediate)
        
        XCTAssertNotNil(engine)
    }
    
    func testEngineMoveGeneration() {
        let board = Board.startingPosition()
        let engine = HumanLikeChessEngine(board: board, skillLevel: .intermediate)
        
        if let move = engine.getBestMove() {
            XCTAssertTrue(board.isLegalMove(move))
        }
    }
    
    func testDifferentSkillLevels() {
        let levels: [HumanLikeChessEngine.SkillLevel] = [.beginner, .casual, .intermediate, .club, .advanced]
        
        for level in levels {
            let board = Board.startingPosition()
            let engine = HumanLikeChessEngine(board: board, skillLevel: level)
            
            if let move = engine.getBestMove() {
                XCTAssertTrue(board.isLegalMove(move))
            }
        }
    }
    
    // MARK: - Coach Tests
    
    func testCoachCreation() {
        let board = Board.startingPosition()
        let engine = HumanLikeChessEngine(board: board, skillLevel: .intermediate)
        let coach = ChessCoach(engine: engine)
        
        XCTAssertNotNil(coach)
    }
    
    func testOpeningAnalysis() {
        let board = Board.startingPosition()
        let engine = HumanLikeChessEngine(board: board)
        let coach = ChessCoach(engine: engine)
        
        let analysis = coach.analyzeOpening(moveHistory: [], isWhiteTurn: true)
        XCTAssertEqual(analysis.opening?.name, "King's Pawn Game")
    }
    
    func testPositionEvaluation() {
        let board = Board.startingPosition()
        let engine = HumanLikeChessEngine(board: board)
        let coach = ChessCoach(engine: engine)
        
        let eval = coach.evaluatePosition(board: board)
        XCTAssertFalse(eval.keyFactors.isEmpty || eval.assessment.contains("winning"))
    }
    
    // MARK: - Move Notation Tests
    
    func testSquareNotation() {
        let a1 = Square(from: "a1")
        XCTAssertEqual(a1?.file, 0)
        XCTAssertEqual(a1?.rank, 0)
        XCTAssertEqual(a1?.notation, "a1")
        
        let h8 = Square(from: "h8")
        XCTAssertEqual(h8?.file, 7)
        XCTAssertEqual(h8?.rank, 7)
        XCTAssertEqual(h8?.notation, "h8")
    }
    
    func testMoveNotation() {
        let from = Square(file: 4, rank: 1)
        let to = Square(file: 4, rank: 3)
        let move = Move(from: from, to: to)
        
        XCTAssertEqual(move.notation, "e2e4")
        XCTAssertEqual(move.uci, "e2e4")
    }
    
    func testPromotionNotation() {
        let from = Square(file: 0, rank: 6)
        let to = Square(file: 0, rank: 7)
        let move = Move(from: from, to: to, promotion: .whiteQueen)
        
        XCTAssertEqual(move.notation, "a7a8q")
    }
    
    func testCastlingNotation() {
        let rank = 0
        let kingside = Move(from: Square(file: 4, rank: rank), to: Square(file: 6, rank: rank), isKingsideCastle: true)
        XCTAssertEqual(kingside.notation, "O-O")
        
        let queenside = Move(from: Square(file: 4, rank: rank), to: Square(file: 2, rank: rank), isQueensideCastle: true)
        XCTAssertEqual(queenside.notation, "O-O-O")
    }
    
    // MARK: - Performance Tests
    
    func testMoveGenerationPerformance() {
        measure {
            let board = Board.startingPosition()
            let moves = board.legalMoves()
            XCTAssertEqual(moves.count, 20)
        }
    }
    
    func testOpeningLookupPerformance() {
        measure {
            let book = OpeningBook()
            let _ = book.getOpening(for: ["e4", "e5", "Nf3", "Nc6", "Bb5", "a6", "Ba4", "Nf6", "O-O", "Be7"])
        }
    }
}
