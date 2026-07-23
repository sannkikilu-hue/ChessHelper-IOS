import UIKit

/// Main View Controller for Chess Helper App
class ChessHelperViewController: UIViewController {
    
    // MARK: - Properties
    
    private var board: Board
    private var chessEngine: HumanLikeChessEngine
    private var coach: ChessCoach
    
    private var selectedSquare: Square?
    private var validMoves: [Move] = []
    
    // UI Components
    private var boardView: BoardView!
    private var moveListView: UITextView!
    private var suggestionLabel: UILabel!
    private var evaluationLabel: UILabel!
    private var openingLabel: UILabel!
    private var statusLabel: UILabel!
    private var skillSegmentedControl: UISegmentedControl!
    private var coachingSwitch: UISwitch!
    private var playAsWhiteButton: UIButton!
    private var playAsBlackButton: UIButton!
    
    // Game State
    private var moveHistory: [String] = []
    private var isPlayerWhite = true
    private var coachingEnabled = true
    
    // MARK: - Initialization
    
    init() {
        self.board = Board.startingPosition()
        self.chessEngine = HumanLikeChessEngine(board: board, skillLevel: .intermediate)
        self.coach = ChessCoach(engine: chessEngine)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateDisplay()
        updateOpeningAnalysis()
    }
    
    // MARK: - UI Setup
    
    private func setupUI() {
        view.backgroundColor = UIColor(red: 0.12, green: 0.12, blue: 0.18, alpha: 1.0)
        title = "Chess Helper"
        
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(image: UIImage(systemName: "arrow.counterclockwise"),
                          style: .plain,
                          target: self,
                          action: #selector(resetGame)),
            UIBarButtonItem(image: UIImage(systemName: "gear"),
                          style: .plain,
                          target: self,
                          action: #selector(showSettings))
        ]
        
        setupBoardView()
        setupControlPanel()
        setupInfoPanel()
    }
    
    private func setupBoardView() {
        boardView = BoardView(frame: CGRect(x: 20, y: 100, width: view.bounds.width - 40, height: view.bounds.width - 40))
        boardView.delegate = self
        boardView.board = board
        view.addSubview(boardView)
        
        // Resize for iPhone
        let boardSize = min(view.bounds.width - 40, view.bounds.height - 400)
        boardView.frame = CGRect(x: (view.bounds.width - boardSize) / 2, y: 100, width: boardSize, height: boardSize)
    }
    
    private func setupControlPanel() {
        let controlY = boardView.frame.maxY + 20
        
        // Skill Level Control
        let skillLabel = UILabel()
        skillLabel.text = "Skill Level:"
        skillLabel.textColor = .white
        skillLabel.font = .systemFont(ofSize: 14, weight: .medium)
        skillLabel.frame = CGRect(x: 20, y: controlY, width: 100, height: 30)
        view.addSubview(skillLabel)
        
        skillSegmentedControl = UISegmentedControl(items: ["Beginner", "Casual", "Intermediate", "Club", "Advanced"])
        skillSegmentedControl.selectedSegmentIndex = 2
        skillSegmentedControl.frame = CGRect(x: 120, y: controlY, width: view.bounds.width - 140, height: 30)
        skillSegmentedControl.addTarget(self, action: #selector(skillLevelChanged), for: .valueChanged)
        view.addSubview(skillSegmentedControl)
        
        // Color Selection
        let colorY = controlY + 50
        
        playAsWhiteButton = UIButton(type: .system)
        playAsWhiteButton.setTitle("Play as White", for: .normal)
        playAsWhiteButton.setTitleColor(.white, for: .normal)
        playAsWhiteButton.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 1.0)
        playAsWhiteButton.layer.cornerRadius = 8
        playAsWhiteButton.frame = CGRect(x: 20, y: colorY, width: (view.bounds.width - 50) / 2, height: 40)
        playAsWhiteButton.addTarget(self, action: #selector(playAsWhite), for: .touchUpInside)
        view.addSubview(playAsWhiteButton)
        
        playAsBlackButton = UIButton(type: .system)
        playAsBlackButton.setTitle("Play as Black", for: .normal)
        playAsBlackButton.setTitleColor(.white, for: .normal)
        playAsBlackButton.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 1.0)
        playAsBlackButton.layer.cornerRadius = 8
        playAsBlackButton.frame = CGRect(x: view.bounds.width / 2 + 5, y: colorY, width: (view.bounds.width - 50) / 2, height: 40)
        playAsBlackButton.addTarget(self, action: #selector(playAsBlack), for: .touchUpInside)
        view.addSubview(playAsBlackButton)
        
        // Coaching Toggle
        let coachingY = colorY + 60
        let coachingLabel = UILabel()
        coachingLabel.text = "Enable Coaching:"
        coachingLabel.textColor = .white
        coachingLabel.font = .systemFont(ofSize: 14, weight: .medium)
        coachingLabel.frame = CGRect(x: 20, y: coachingY, width: 120, height: 30)
        view.addSubview(coachingLabel)
        
        coachingSwitch = UISwitch()
        coachingSwitch.isOn = true
        coachingSwitch.frame = CGRect(x: 140, y: coachingY, width: 50, height: 30)
        coachingSwitch.addTarget(self, action: #selector(toggleCoaching), for: .valueChanged)
        view.addSubview(coachingSwitch)
        
        // Make Engine Move Button
        let engineButton = UIButton(type: .system)
        engineButton.setTitle("Engine Move", for: .normal)
        engineButton.setTitleColor(.white, for: .normal)
        engineButton.backgroundColor = UIColor(red: 0.2, green: 0.5, blue: 0.2, alpha: 1.0)
        engineButton.layer.cornerRadius = 8
        engineButton.frame = CGRect(x: view.bounds.width - 140, y: coachingY, width: 120, height: 35)
        engineButton.addTarget(self, action: #selector(makeEngineMove), for: .touchUpInside)
        view.addSubview(engineButton)
    }
    
    private func setupInfoPanel() {
        let infoY = boardView.frame.maxY + 170
        
        // Opening Info
        openingLabel = UILabel()
        openingLabel.textColor = UIColor(red: 0.6, green: 0.8, blue: 1.0, alpha: 1.0)
        openingLabel.font = .systemFont(ofSize: 14, weight: .medium)
        openingLabel.numberOfLines = 2
        openingLabel.frame = CGRect(x: 20, y: infoY, width: view.bounds.width - 40, height: 40)
        view.addSubview(openingLabel)
        
        // Evaluation
        evaluationLabel = UILabel()
        evaluationLabel.textColor = .lightGray
        evaluationLabel.font = .systemFont(ofSize: 13)
        evaluationLabel.frame = CGRect(x: 20, y: infoY + 45, width: view.bounds.width - 40, height: 20)
        view.addSubview(evaluationLabel)
        
        // Suggestion
        suggestionLabel = UILabel()
        suggestionLabel.textColor = .white
        suggestionLabel.font = .systemFont(ofSize: 15, weight: .medium)
        suggestionLabel.numberOfLines = 0
        suggestionLabel.frame = CGRect(x: 20, y: infoY + 70, width: view.bounds.width - 40, height: 60)
        view.addSubview(suggestionLabel)
        
        // Status
        statusLabel = UILabel()
        statusLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        statusLabel.font = .systemFont(ofSize: 14, weight: .bold)
        statusLabel.textAlignment = .center
        statusLabel.frame = CGRect(x: 20, y: infoY + 135, width: view.bounds.width - 40, height: 25)
        view.addSubview(statusLabel)
        
        // Move List
        let moveListY = infoY + 170
        moveListView = UITextView()
        moveListView.textColor = .white
        moveListView.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0)
        moveListView.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        moveListView.layer.cornerRadius = 8
        moveListView.isEditable = false
        moveListView.frame = CGRect(x: 20, y: moveListY, width: view.bounds.width - 40, height: 120)
        view.addSubview(moveListView)
    }
    
    // MARK: - Actions
    
    @objc private func resetGame() {
        board = Board.startingPosition()
        chessEngine = HumanLikeChessEngine(board: board, skillLevel: getSelectedSkillLevel())
        coach = ChessCoach(engine: chessEngine)
        
        moveHistory.removeAll()
        selectedSquare = nil
        validMoves.removeAll()
        
        updateDisplay()
        updateOpeningAnalysis()
        updateOpeningLabel()
        updateMoveList()
        
        statusLabel.text = ""
    }
    
    @objc private func showSettings() {
        let alert = UIAlertController(title: "Settings", message: nil, preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Analysis Mode", style: .default) { [weak self] _ in
            self?.showAnalysisMode()
        })
        
        alert.addAction(UIAlertAction(title: "Opening Book", style: .default) { [weak self] _ in
            self?.showOpeningBook()
        })
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        if let popover = alert.popoverPresentationController {
            popover.barButtonItem = navigationItem.rightBarButtonItems?.last
        }
        
        present(alert, animated: true)
    }
    
    @objc private func skillLevelChanged() {
        let skillLevel = getSelectedSkillLevel()
        chessEngine = HumanLikeChessEngine(board: board, skillLevel: skillLevel)
        coach = ChessCoach(engine: chessEngine)
    }
    
    private func getSelectedSkillLevel() -> HumanLikeChessEngine.SkillLevel {
        switch skillSegmentedControl.selectedSegmentIndex {
        case 0: return .beginner
        case 1: return .casual
        case 2: return .intermediate
        case 3: return .club
        case 4: return .advanced
        default: return .intermediate
        }
    }
    
    @objc private func playAsWhite() {
        isPlayerWhite = true
        playAsWhiteButton.backgroundColor = UIColor(red: 0.2, green: 0.5, blue: 0.2, alpha: 1.0)
        playAsBlackButton.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 1.0)
        
        if !board.sideToMove {
            makeEngineMove()
        }
    }
    
    @objc private func playAsBlack() {
        isPlayerWhite = false
        playAsBlackButton.backgroundColor = UIColor(red: 0.2, green: 0.5, blue: 0.2, alpha: 1.0)
        playAsWhiteButton.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 1.0)
        
        if board.sideToMove {
            makeEngineMove()
        }
    }
    
    @objc private func toggleCoaching() {
        coachingEnabled = coachingSwitch.isOn
        updateDisplay()
    }
    
    @objc private func makeEngineMove() {
        let engine = HumanLikeChessEngine(board: board, skillLevel: getSelectedSkillLevel())
        if let move = engine.getBestMove() {
            makeMove(move)
        }
    }
    
    // MARK: - Game Logic
    
    private func makeMove(_ move: Move) {
        // Save state for potential undo
        let capturedPiece = board.piece(at: move.to)
        
        // Make the move
        board.makeMove(move)
        moveHistory.append(move.notation)
        
        // Update move history
        updateMoveList()
        
        // Check game state
        checkGameState()
        
        // Update display
        updateDisplay()
        updateOpeningAnalysis()
        
        // If playing against engine, make engine's move
        if coachingEnabled || (!isPlayerWhite && board.sideToMove == false) || (isPlayerWhite && board.sideToMove == true) {
            // Check if it's engine's turn
            let isEngineTurn = (isPlayerWhite && !board.sideToMove) || (!isPlayerWhite && board.sideToMove)
            if isEngineTurn && board.gameResult() == .ongoing {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                    self?.makeEngineMove()
                }
            }
        }
    }
    
    private func checkGameState() {
        switch board.gameResult() {
        case .whiteWins:
            statusLabel.text = "Checkmate! White wins!"
            statusLabel.textColor = .green
        case .blackWins:
            statusLabel.text = "Checkmate! Black wins!"
            statusLabel.textColor = .red
        case .draw:
            if board.isStalemate() {
                statusLabel.text = "Stalemate! Draw!"
            } else if board.isDrawByRepetition() {
                statusLabel.text = "Draw by repetition!"
            } else if board.halfmoveClock >= 100 {
                statusLabel.text = "Draw by 50-move rule!"
            } else {
                statusLabel.text = "Draw by insufficient material!"
            }
            statusLabel.textColor = .orange
        case .ongoing:
            if board.isInCheck() {
                statusLabel.text = "Check!"
                statusLabel.textColor = .red
            } else {
                statusLabel.text = ""
            }
        }
    }
    
    // MARK: - Display Updates
    
    private func updateDisplay() {
        boardView.board = board
        boardView.selectedSquare = selectedSquare
        boardView.validMoves = validMoves
        boardView.setNeedsDisplay()
        
        if coachingEnabled {
            updateSuggestion()
            updateEvaluation()
        }
    }
    
    private func updateSuggestion() {
        let engine = HumanLikeChessEngine(board: board, skillLevel: getSelectedSkillLevel())
        if let (_, explanation, suggestion) = engine.getMoveWithExplanation() {
            suggestionLabel.text = explanation
            suggestionLabel.textColor = suggestion.type == .best || suggestion.type == .bestPossible ? 
                UIColor(red: 0.2, green: 0.8, blue: 0.2, alpha: 1.0) : .white
        }
    }
    
    private func updateEvaluation() {
        let eval = coach.evaluatePosition(board: board)
        evaluationLabel.text = eval.assessment
    }
    
    private func updateOpeningAnalysis() {
        updateOpeningLabel()
    }
    
    private func updateOpeningLabel() {
        let analysis = coach.analyzeOpening(moveHistory: moveHistory, isWhiteTurn: board.sideToMove)
        if let opening = analysis.opening {
            openingLabel.text = "\(opening.eco): \(opening.name)"
        } else {
            openingLabel.text = "Position not in opening book"
        }
    }
    
    private func updateMoveList() {
        var moveText = ""
        for (index, move) in moveHistory.enumerated() {
            if index % 2 == 0 {
                moveText += "\(index / 2 + 1). \(move) "
            } else {
                moveText += "\(move)\n"
            }
        }
        moveListView.text = moveText
    }
    
    // MARK: - Analysis Features
    
    private func showAnalysisMode() {
        let engine = HumanLikeChessEngine(board: board, skillLevel: getSelectedSkillLevel())
        let suggestions = engine.getMultipleSuggestions(count: 5)
        
        var message = "Top 5 suggestions:\n\n"
        for (index, suggestion) in suggestions.enumerated() {
            let piece = board.piece(at: suggestion.move.from)
            message += "\(index + 1). \(suggestion.move.notation) - \(suggestion.explanation)\n"
        }
        
        let alert = UIAlertController(title: "Analysis", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func showOpeningBook() {
        let openingBook = OpeningBook()
        let allOpenings = openingBook.allOpenings.prefix(20)
        
        var message = "Popular Openings:\n\n"
        for opening in allOpenings {
            message += "• \(opening.name) (\(opening.eco))\n"
        }
        
        let alert = UIAlertController(title: "Opening Book", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

// MARK: - BoardViewDelegate
extension ChessHelperViewController: BoardViewDelegate {
    func boardView(_ boardView: BoardView, didSelectSquare square: Square) {
        if selectedSquare == nil {
            // First selection - show valid moves
            let piece = board.piece(at: square)
            if piece != .empty && piece.isWhite == board.sideToMove {
                selectedSquare = square
                validMoves = board.legalMoves().filter { $0.from == square }
                updateDisplay()
            }
        } else {
            // Second selection - try to make move
            if let move = validMoves.first(where: { $0.to == square }) {
                selectedSquare = nil
                validMoves.removeAll()
                makeMove(move)
            } else if square == selectedSquare {
                // Deselect
                selectedSquare = nil
                validMoves.removeAll()
                updateDisplay()
            } else {
                // Try selecting new piece
                let piece = board.piece(at: square)
                if piece != .empty && piece.isWhite == board.sideToMove {
                    selectedSquare = square
                    validMoves = board.legalMoves().filter { $0.from == square }
                    updateDisplay()
                } else {
                    selectedSquare = nil
                    validMoves.removeAll()
                    updateDisplay()
                }
            }
        }
    }
}
