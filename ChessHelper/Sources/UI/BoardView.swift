import UIKit

/// Protocol for board view interaction
protocol BoardViewDelegate: AnyObject {
    func boardView(_ boardView: BoardView, didSelectSquare square: Square)
}

/// Custom view that renders the chess board
class BoardView: UIView {
    
    // MARK: - Properties
    
    weak var delegate: BoardViewDelegate?
    var board: Board?
    var selectedSquare: Square?
    var validMoves: [Move] = []
    
    // Board colors
    private let lightSquareColor = UIColor(red: 0.98, green: 0.92, blue: 0.80, alpha: 1.0) // Light wood
    private let darkSquareColor = UIColor(red: 0.56, green: 0.40, blue: 0.24, alpha: 1.0)  // Dark wood
    private let selectedColor = UIColor(red: 0.95, green: 0.85, blue: 0.25, alpha: 0.8)    // Yellow highlight
    private let lastMoveColor = UIColor(red: 0.7, green: 0.85, blue: 0.5, alpha: 0.6)       // Light green
    private let checkColor = UIColor(red: 0.9, green: 0.2, blue: 0.2, alpha: 0.7)           // Red for check
    private let validMoveColor = UIColor(red: 0.3, green: 0.6, blue: 0.3, alpha: 0.7)       // Green dots
    private let captureColor = UIColor(red: 0.3, green: 0.6, blue: 0.3, alpha: 0.7)        // Ring for captures
    
    // Piece font
    private let pieceFont = UIFont.systemFont(ofSize: 40, weight: .regular)
    
    // Last move
    private var lastMoveFrom: Square?
    private var lastMoveTo: Square?
    
    // Coordinate labels
    private let showCoordinates = true
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        backgroundColor = .black
        layer.cornerRadius = 4
        clipsToBounds = true
        
        // Add tap gesture
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        addGestureRecognizer(tapGesture)
    }
    
    // MARK: - Drawing
    
    override func draw(_ rect: CGRect) {
        guard let context = UIGraphicsGetCurrentContext(), let board = board else { return }
        
        let squareSize = rect.width / 8
        
        // Draw squares
        for rank in 0..<8 {
            for file in 0..<8 {
                let square = Square(file: file, rank: rank)
                let rect = CGRect(x: CGFloat(file) * squareSize,
                                  y: CGFloat(7 - rank) * squareSize,
                                  width: squareSize,
                                  height: squareSize)
                
                // Determine square color
                var squareColor = (file + rank) % 2 == 0 ? lightSquareColor : darkSquareColor
                
                // Highlight selected square
                if let selected = selectedSquare, selected == square {
                    squareColor = selectedColor
                }
                
                // Highlight last move
                if let from = lastMoveFrom, let to = lastMoveTo {
                    if from == square || to == square {
                        squareColor = blendColors(squareColor, lastMoveColor)
                    }
                }
                
                // Highlight check
                let piece = board.piece(at: square)
                if piece.isKing && board.isKingInCheck(isWhite: piece.isWhite) {
                    squareColor = checkColor
                }
                
                // Draw square
                context.setFillColor(squareColor.cgColor)
                context.fill(rect)
                
                // Draw valid move indicators
                if validMoves.contains(where: { $0.to == square }) {
                    if board.piece(at: square) != .empty || validMoves.contains(where: { $0.to == square && $0.isEnPassant }) {
                        // Capture indicator (ring)
                        let ringRect = rect.insetBy(dx: 3, dy: 3)
                        context.setStrokeColor(captureColor.cgColor)
                        context.setLineWidth(3)
                        context.strokeEllipse(in: ringRect)
                    } else {
                        // Move indicator (dot)
                        let center = CGPoint(x: rect.midX, y: rect.midY)
                        let radius = squareSize * 0.15
                        context.setFillColor(validMoveColor.cgColor)
                        context.fillEllipse(in: CGRect(x: center.x - radius,
                                                        y: center.y - radius,
                                                        width: radius * 2,
                                                        height: radius * 2))
                    }
                }
                
                // Draw piece
                if piece != .empty {
                    drawPiece(piece, at: rect, context: context)
                }
            }
        }
        
        // Draw coordinates
        if showCoordinates {
            drawCoordinates(context: context, squareSize: squareSize)
        }
    }
    
    private func drawPiece(_ piece: ChessPiece, at rect: CGRect, context: CGContext) {
        let symbol = piece.symbol
        let font = pieceFont
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: piece.isWhite ? UIColor.white : UIColor.black
        ]
        
        // Add shadow for better visibility
        let shadowColor = piece.isWhite ? UIColor.black.withAlphaComponent(0.5) : UIColor.white.withAlphaComponent(0.3)
        let shadowAttributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: shadowColor
        ]
        
        let size = (symbol as NSString).size(withAttributes: shadowAttributes)
        let point = CGPoint(x: rect.midX - size.width / 2 + 1,
                           y: rect.midY - size.height / 2 + 1)
        
        // Draw shadow
        (symbol as NSString).draw(at: point, withAttributes: shadowAttributes)
        
        // Draw piece
        let point2 = CGPoint(x: rect.midX - size.width / 2,
                            y: rect.midY - size.height / 2)
        (symbol as NSString).draw(at: point2, withAttributes: attributes)
    }
    
    private func drawCoordinates(context: CGContext, squareSize: CGFloat) {
        let font = UIFont.systemFont(ofSize: 10, weight: .medium)
        
        // File labels (a-h)
        for file in 0..<8 {
            let label = String(Character(UnicodeScalar(97 + file)!))
            let attributes: [NSAttributedString.Key: Any] = [
                .font: font,
                .foregroundColor: (file + 0) % 2 == 0 ? darkSquareColor : lightSquareColor
            ]
            
            let size = (label as NSString).size(withAttributes: attributes)
            let point = CGPoint(x: CGFloat(file) * squareSize + squareSize - size.width - 2,
                               y: 2)
            (label as NSString).draw(at: point, withAttributes: attributes)
        }
        
        // Rank labels (1-8)
        for rank in 0..<8 {
            let label = "\(rank + 1)"
            let attributes: [NSAttributedString.Key: Any] = [
                .font: font,
                .foregroundColor: (0 + 7 - rank) % 2 == 0 ? darkSquareColor : lightSquareColor
            ]
            
            let size = (label as NSString).size(withAttributes: attributes)
            let point = CGPoint(x: 2,
                               y: CGFloat(7 - rank) * squareSize + squareSize - size.height - 2)
            (label as NSString).draw(at: point, withAttributes: attributes)
        }
    }
    
    private func blendColors(_ color1: UIColor, _ color2: UIColor) -> UIColor {
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        
        color1.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        color2.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        
        return UIColor(
            red: r1 * 0.7 + r2 * 0.3,
            green: g1 * 0.7 + g2 * 0.3,
            blue: b1 * 0.7 + b2 * 0.3,
            alpha: 1.0
        )
    }
    
    // MARK: - Touch Handling
    
    @objc private func handleTap(_ gesture: UITapGestureRecognizer) {
        let location = gesture.location(in: self)
        let squareSize = bounds.width / 8
        
        let file = Int(location.x / squareSize)
        let rank = 7 - Int(location.y / squareSize)
        
        guard file >= 0 && file < 8 && rank >= 0 && rank < 8 else { return }
        
        let square = Square(file: file, rank: rank)
        
        // Store last move for highlighting
        if let selected = selectedSquare {
            lastMoveFrom = selected
            lastMoveTo = square
        }
        
        delegate?.boardView(self, didSelectSquare: square)
    }
    
    // MARK: - Public Methods
    
    func setLastMove(_ move: Move?) {
        lastMoveFrom = move?.from
        lastMoveTo = move?.to
        setNeedsDisplay()
    }
    
    func clearHighlights() {
        selectedSquare = nil
        validMoves.removeAll()
        lastMoveFrom = nil
        lastMoveTo = nil
        setNeedsDisplay()
    }
}
