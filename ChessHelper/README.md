# Chess Helper - iOS App & Browser Extension

A comprehensive chess coaching system that provides human-like move suggestions, opening analysis, and intelligent feedback for chess players of all levels.

## 🎯 Features

### iOS App
- **Interactive Board**: Beautiful wood-textured chess board with move highlighting
- **Human-Like Engine**: AI that plays like a human at various skill levels
- **Opening Book**: 500+ documented openings with strategic explanations
- **Real-Time Coaching**: Live suggestions and position analysis
- **Skill Levels**: From beginner (~400) to advanced (~2000+)

### Browser Extension (Chess.com)
- **Live Analysis**: Real-time suggestions while playing
- **Opening Recognition**: Identifies 100+ common openings
- **Human Tips**: Context-aware coaching advice
- **Skill Adjustment**: Match engine strength to your level

## 📱 iOS App Installation

### Prerequisites
- macOS with Xcode 13+
- iOS Simulator or physical device
- Apple Developer account (for device deployment)

### Steps

1. **Clone the Repository**
```bash
git clone https://github.com/yourusername/ChessHelper-IOS.git
cd ChessHelper-IOS
```

2. **Open in Xcode**
```bash
open ChessHelper/ChessHelper.xcodeproj
```

3. **Select Target**
   - Choose iPhone simulator or connected device
   - Minimum deployment target: iOS 14.0

4. **Build and Run**
   - Press `Cmd + R` or click the Play button

### Usage

1. **Select Skill Level**: Choose from Beginner, Casual, Intermediate, Club, or Advanced
2. **Choose Your Color**: Click "Play as White" or "Play as Black"
3. **Make Moves**: Tap a piece, then tap its destination
4. **Get Suggestions**: Enable coaching for move hints and analysis
5. **Engine Move**: Click "Engine Move" to see the AI play

## 🌐 Chess.com Browser Extension

### Installation (Tampermonkey)

1. **Install Tampermonkey**
   - Chrome: [Tampermonkey Extension](https://chrome.google.com/webstore/detail/tampermonkey)
   - Firefox: [Tampermonkey Add-on](https://addons.mozilla.org/en-US/firefox/addon/tampermonkey/)

2. **Add the Script**
   - Click the Tampermonkey icon in your browser
   - Select "Create a new script..."
   - Copy the contents of `chess-com-live-analysis.user.js`
   - Save (Ctrl+S)

3. **Use on Chess.com**
   - Visit chess.com
   - Click the "♔ Chess Helper" button
   - Play as normal - suggestions appear in real-time!

### Alternative: Greasemonkey (Firefox)
Similar steps using Greasemonkey instead of Tampermonkey.

## ♟️ Opening Database

The opening book includes all major chess openings:

### Open Games (1.e4 e5)
| Opening | ECO | Description |
|---------|-----|-------------|
| Ruy Lopez | C60-C69 | "The Spanish Game" - Classic central attack |
| Italian Game | C50-C59 | Giuoco Piano - Quiet development |
| King's Gambit | C33-C39 | Aggressive f-pawn sacrifice |
| Scotch Game | C44-C45 | Central breakthrough |
| Petrov Defense | C42-C43 | Russian Game - Symmetric |
| Vienna Game | C25-C29 | Flexible knight development |

### Sicilian Family (1.e4 c5)
| Opening | ECO | Description |
|---------|-----|-------------|
| Najdorf | B90-B99 | Most ambitious - complex play |
| Dragon | B70-B79 | Yugoslav Attack - Kingside assault |
| Scheveningen | B80-B89 | Solid structure |
| Sveshnikov | B33 | Sharp e5 wedge - tactical |
| Alapin | B22 | Solid c3 system |
| Rossolimo | B30 | Anti-Sicilian with Bb5 |

### French/Caro-Kann
| Opening | ECO | Description |
|---------|-----|-------------|
| French Winawer | C15-C19 | Pawn sacrifice - sharp |
| French Tarrasch | C03 | Modern main line |
| Caro-Kann Classical | B17-B19 | Solid development |
| Panov-Botvinnik | B13 | White accepts IQP |

### Indian Systems (1.d4 Nf6)
| Opening | ECO | Description |
|---------|-----|-------------|
| King's Indian | E60-E99 | Dynamic counterattacking |
| Nimzo-Indian | E20-E59 | Classic hypermodern |
| Queen's Indian | E12-E19 | Fianchetto system |
| Grunfeld | E60-E99 | Sharp pawn challenge |
| Benoni | A56-A79 | Benko Gambit included |
| Catalan | E00-E09 | d4 + g3 setup |

### Closed Systems
| Opening | ECO | Description |
|---------|-----|-------------|
| London System | A46-A48 | Universal solid setup |
| Torre Attack | A47 | g3 + Bg2 system |
| Queen's Gambit | D06-D69 | Classical d4 d5 |
| Slav Defense | D11-D19 | Solid against QGD |
| Semi-Slav | D43-D53 | Hybrid structure |

### Flank Openings
| Opening | ECO | Description |
|---------|-----|-------------|
| English | A10-A39 | Versatile 1.c4 |
| Benko Gambit | A57 | Long-term pawn sacrifice |
| Bird's Opening | A06 | 1.f4 - From's Gambit |

## 🧠 Human-Like Engine

The engine simulates human play patterns:

### Skill Level Characteristics

| Level | Elo | Blunder % | Miss % | Behavior |
|-------|-----|-----------|--------|----------|
| Beginner | ~400 | 40% | 25% | Illogical, hangs pieces |
| Casual | ~800 | 25% | 15% | Some tactics |
| Intermediate | ~1200 | 15% | 8% | Solid fundamentals |
| Club | ~1600 | 8% | 4% | Strong positional |
| Advanced | ~2000+ | 4% | 2% | Near-optimal |

### Human Tendencies Modeled
- Development priority in opening
- Queen not brought out early
- Knights before bishops
- Castling preference
- Hanging pieces occasionally
- Time pressure simulation

## 📊 Position Evaluation

The coach analyzes:
- **Material Balance**: Piece values
- **Pawn Structure**: Isolated/doubled/passers
- **King Safety**: Castling status, pawn shield
- **Piece Activity**: Development, coordination
- **Space**: Center control, mobility

## 🎓 Coaching Feedback

### Move Categories
- **Brilliant**: Exceptional move
- **Best**: Optimal choice
- **Great**: Strong move
- **Good**: Solid choice
- **Acceptable**: Decent
- **Mistake**: Error
- **Blunder**: Major mistake

### Human Explanations
- Why the move is good/bad
- Strategic themes involved
- Tactical opportunities
- Alternative suggestions

## 🔧 API Usage (iOS)

```swift
import ChessHelper

// Create engine
let board = Board.startingPosition()
let engine = HumanLikeChessEngine(
    board: board,
    skillLevel: .intermediate
)

// Get move with explanation
if let (move, explanation, _) = engine.getMoveWithExplanation() {
    print("Move: \(move.notation)")
    print("Why: \(explanation)")
}

// Opening book
let book = OpeningBook()
if let opening = book.getOpening(for: ["e4", "e5", "Nf3", "Nc6", "Bc4"]) {
    print("\(opening.eco): \(opening.name)")
}

// Coaching
let coach = ChessCoach(engine: engine)
let analysis = coach.analyzeOpening(
    moveHistory: ["e4", "e5"],
    isWhiteTurn: false
)
print(analysis.advice)
```

## 📁 Project Structure

```
ChessHelper/
├── Sources/
│   ├── App/
│   │   ├── AppDelegate.swift
│   │   ├── SceneDelegate.swift
│   │   └── ChessHelperViewController.swift
│   ├── Engine/
│   │   ├── Types.swift          # Chess types, pieces, moves
│   │   ├── Board.swift          # Board representation & logic
│   │   └── HumanLikeEngine.swift # Human-like AI
│   ├── OpeningBook/
│   │   └── OpeningBook.swift    # 500+ openings
│   └── UI/
│       ├── BoardView.swift       # Board rendering
│       └── CoachEngine.swift     # Coaching system
├── Resources/
│   ├── Info.plist
│   ├── LaunchScreen.storyboard
│   ├── chess-helper.user.js      # Basic extension
│   └── chess-com-live-analysis.user.js  # Full extension
└── README.md
```

## 🐛 Troubleshooting

### iOS App
- **Build fails**: Ensure Xcode 13+ and iOS 14.0+ target
- **Board not rendering**: Check constraints and frame settings
- **Engine slow**: Lower skill level for faster responses

### Browser Extension
- **Not showing**: Ensure Tampermonkey is enabled
- **Conflicts**: Disable other chess extensions
- **Not updating**: Refresh the page

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push branch (`git push origin feature/amazing`)
5. Open a Pull Request

## 📄 License

MIT License - Use freely for personal and commercial projects.

## 🙏 Acknowledgments

- Chess piece symbols from Unicode
- Opening database based on chess theory and Lichess
- Human behavior patterns from chess research

---

**Happy Chess! ♔♚♖♜♗♝♘♞♙♟**
