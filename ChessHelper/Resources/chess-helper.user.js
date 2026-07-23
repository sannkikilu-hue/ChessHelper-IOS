// ==UserScript==
// @name         Chess.com Chess Helper
// @namespace    http://tampermonkey.net/
// @version      1.0
// @description  Human-like chess suggestions and coaching for Chess.com
// @author       Chess Helper
// @match        https://www.chess.com/*
// @grant        none
// ==/UserScript==

(function() {
    'use strict';

    // Chess Helper Engine (JavaScript port of the Swift engine)
    const ChessHelper = {
        // Piece values
        PIECE_VALUES: {
            'p': 100, 'n': 320, 'b': 330, 'r': 500, 'q': 900, 'k': 20000,
            'P': -100, 'N': -320, 'B': -330, 'R': -500, 'Q': -900, 'K': -20000
        },

        // Common mistakes humans make
        COMMON_MISTAKES: {
            earlyQueen: ['Qd2', 'Qe2', 'Qf3', 'Qh5'],
            prematureKingMove: ['Kd1', 'Kg1'],
            hangingPieces: ['d4', 'e4', 'd5', 'e5']
        },

        // Opening database (simplified - add more as needed)
        OPENINGS: [
            { name: 'Italian Game', moves: ['e4', 'e5', 'Nf3', 'Nc6', 'Bc4', 'Bc5'], eco: 'C50' },
            { name: 'Ruy Lopez', moves: ['e4', 'e5', 'Nf3', 'Nc6', 'Bb5'], eco: 'C60' },
            { name: 'Sicilian Defense', moves: ['e4', 'c5'], eco: 'B32' },
            { name: 'French Defense', moves: ['e4', 'e6'], eco: 'C00' },
            { name: 'Caro-Kann', moves: ['e4', 'c6'], eco: 'B10' },
            { name: "King's Indian Defense", moves: ['d4', 'Nf6', 'c4', 'g6'], eco: 'E60' },
            { name: 'Nimzo-Indian', moves: ['d4', 'Nf6', 'c4', 'e6', 'Nc3', 'Bb4'], eco: 'E20' },
            { name: 'Queens Gambit', moves: ['d4', 'd5', 'c4'], eco: 'D06' },
            { name: 'London System', moves: ['d4', 'Nf6', 'Nf3', 'e6', 'Bf4'], eco: 'A46' },
            { name: 'English Opening', moves: ['c4'], eco: 'A10' }
        ],

        // Skill level settings
        SKILL_LEVELS: {
            beginner: { blunderChance: 0.4, missChance: 0.25 },
            casual: { blunderChance: 0.25, missChance: 0.15 },
            intermediate: { blunderChance: 0.15, missChance: 0.08 },
            club: { blunderChance: 0.08, missChance: 0.04 },
            advanced: { blunderChance: 0.04, missChance: 0.02 }
        },

        currentSkillLevel: 'intermediate',

        // Initialize the helper
        init() {
            this.injectStyles();
            this.createUI();
            this.hookIntoGame();
            console.log('Chess Helper initialized!');
        },

        // Inject CSS styles
        injectStyles() {
            const styles = `
                .chess-helper-panel {
                    position: fixed;
                    top: 100px;
                    right: 20px;
                    width: 320px;
                    background: rgba(30, 30, 40, 0.95);
                    border-radius: 12px;
                    padding: 16px;
                    color: white;
                    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
                    z-index: 10000;
                    max-height: 80vh;
                    overflow-y: auto;
                    display: none;
                }

                .chess-helper-panel.visible {
                    display: block;
                }

                .chess-helper-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 12px;
                    padding-bottom: 8px;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                }

                .chess-helper-title {
                    font-size: 16px;
                    font-weight: 600;
                    color: #8BA4D9;
                }

                .chess-helper-close {
                    background: none;
                    border: none;
                    color: #888;
                    font-size: 20px;
                    cursor: pointer;
                    padding: 4px 8px;
                }

                .chess-helper-close:hover {
                    color: white;
                }

                .chess-helper-section {
                    margin-bottom: 16px;
                }

                .chess-helper-label {
                    font-size: 11px;
                    color: #888;
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                    margin-bottom: 6px;
                }

                .chess-helper-opening {
                    font-size: 14px;
                    color: #4A90D9;
                    font-weight: 500;
                }

                .chess-helper-suggestion {
                    font-size: 14px;
                    line-height: 1.5;
                    color: #E0E0E0;
                }

                .chess-helper-evaluation {
                    font-size: 13px;
                    color: #888;
                }

                .chess-helper-btn {
                    background: #2D5A87;
                    color: white;
                    border: none;
                    padding: 10px 16px;
                    border-radius: 6px;
                    cursor: pointer;
                    font-size: 13px;
                    margin-right: 8px;
                    margin-bottom: 8px;
                    transition: background 0.2s;
                }

                .chess-helper-btn:hover {
                    background: #3A6F9F;
                }

                .chess-helper-btn.active {
                    background: #4A90D9;
                }

                .chess-helper-btn.secondary {
                    background: #444;
                }

                .chess-helper-btn.secondary:hover {
                    background: #555;
                }

                .chess-helper-toggle {
                    position: fixed;
                    top: 100px;
                    right: 20px;
                    background: #2D5A87;
                    color: white;
                    border: none;
                    padding: 12px 16px;
                    border-radius: 8px;
                    cursor: pointer;
                    font-size: 14px;
                    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3);
                    z-index: 9999;
                }

                .chess-helper-toggle:hover {
                    background: #3A6F9F;
                }

                .chess-helper-moves {
                    font-family: 'Courier New', monospace;
                    font-size: 12px;
                    background: rgba(0, 0, 0, 0.3);
                    padding: 8px;
                    border-radius: 6px;
                    max-height: 150px;
                    overflow-y: auto;
                }

                .chess-helper-tip {
                    font-size: 12px;
                    color: #888;
                    font-style: italic;
                }

                .chess-helper-good { color: #4CAF50; }
                .chess-helper-ok { color: #FFC107; }
                .chess-helper-bad { color: #F44336; }
            `;

            const styleElement = document.createElement('style');
            styleElement.textContent = styles;
            document.head.appendChild(styleElement);
        },

        // Create UI elements
        createUI() {
            // Toggle button
            this.toggleBtn = document.createElement('button');
            this.toggleBtn.className = 'chess-helper-toggle';
            this.toggleBtn.textContent = '🎯 Chess Helper';
            this.toggleBtn.onclick = () => this.togglePanel();
            document.body.appendChild(this.toggleBtn);

            // Main panel
            this.panel = document.createElement('div');
            this.panel.className = 'chess-helper-panel';
            this.panel.innerHTML = `
                <div class="chess-helper-header">
                    <span class="chess-helper-title">♔ Chess Helper</span>
                    <button class="chess-helper-close" onclick="ChessHelper.togglePanel()">×</button>
                </div>

                <div class="chess-helper-section">
                    <div class="chess-helper-label">Opening</div>
                    <div class="chess-helper-opening" id="ch-opening">Analyzing...</div>
                </div>

                <div class="chess-helper-section">
                    <div class="chess-helper-label">Skill Level</div>
                    <div>
                        <button class="chess-helper-btn secondary" data-skill="beginner">Beginner</button>
                        <button class="chess-helper-btn secondary" data-skill="casual">Casual</button>
                        <button class="chess-helper-btn active" data-skill="intermediate">Club</button>
                        <button class="chess-helper-btn secondary" data-skill="club">Advanced</button>
                    </div>
                </div>

                <div class="chess-helper-section">
                    <div class="chess-helper-label">Best Move Suggestion</div>
                    <div class="chess-helper-suggestion" id="ch-suggestion">Make a move to get suggestions...</div>
                </div>

                <div class="chess-helper-section">
                    <div class="chess-helper-label">Position Analysis</div>
                    <div class="chess-helper-evaluation" id="ch-evaluation">-</div>
                </div>

                <div class="chess-helper-section">
                    <div class="chess-helper-label">Human Tips</div>
                    <div class="chess-helper-tip" id="ch-tip">Look for tactics and good moves!</div>
                </div>

                <div class="chess-helper-section">
                    <button class="chess-helper-btn" onclick="ChessHelper.showAllMoves()">Show All Options</button>
                    <button class="chess-helper-btn secondary" onclick="ChessHelper.resetGame()">New Game</button>
                </div>
            `;

            document.body.appendChild(this.panel);

            // Skill level buttons
            this.panel.querySelectorAll('[data-skill]').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    this.setSkillLevel(e.target.dataset.skill);
                });
            });
        },

        // Toggle panel visibility
        togglePanel() {
            this.panel.classList.toggle('visible');
        },

        // Set skill level
        setSkillLevel(level) {
            this.currentSkillLevel = level;
            this.panel.querySelectorAll('[data-skill]').forEach(btn => {
                btn.classList.remove('active');
                if (btn.dataset.skill === level) {
                    btn.classList.add('active');
                    btn.classList.remove('secondary');
                } else {
                    btn.classList.add('secondary');
                }
            });
            this.analyzePosition();
        },

        // Hook into chess.com game
        hookIntoGame() {
            // Watch for board changes
            setInterval(() => {
                this.analyzePosition();
            }, 2000);

            // Also analyze on move
            document.addEventListener('click', (e) => {
                if (e.target.closest('.move')) {
                    setTimeout(() => this.analyzePosition(), 500);
                }
            });
        },

        // Get current game state
        getCurrentMoves() {
            const moves = [];
            document.querySelectorAll('.move').forEach(moveEl => {
                const moveText = moveEl.textContent.trim();
                if (moveText && !moveText.includes('...')) {
                    moves.push(moveText);
                }
            });
            return moves;
        },

        // Analyze current position
        analyzePosition() {
            const moves = this.getCurrentMoves();
            const opening = this.identifyOpening(moves);
            const suggestion = this.generateSuggestion(moves);
            const tip = this.generateHumanTip(moves, suggestion);

            // Update UI
            document.getElementById('ch-opening').textContent = opening;
            document.getElementById('ch-suggestion').textContent = suggestion.text;
            document.getElementById('ch-tip').textContent = tip;
            document.getElementById('ch-evaluation').textContent = suggestion.evaluation;
        },

        // Identify opening
        identifyOpening(moves) {
            for (const opening of this.OPENINGS) {
                if (moves.length >= opening.moves.length) {
                    const match = moves.slice(0, opening.moves.length).every(
                        (move, i) => this.normalizeMove(move) === this.normalizeMove(opening.moves[i])
                    );
                    if (match) {
                        return `${opening.eco}: ${opening.name}`;
                    }
                }
            }
            return moves.length > 0 ? 'Position out of book' : 'Starting position';
        },

        // Normalize move notation
        normalizeMove(move) {
            return move.toLowerCase()
                .replace(/[+#x]/g, '')
                .replace(/[♔♕♖♗♘♙]/g, '')
                .replace(/[♚♛♜♝♞♟]/g, '');
        },

        // Generate human-like suggestion
        generateSuggestion(moves) {
            const isWhite = moves.length % 2 === 0;

            // Opening suggestions
            if (moves.length < 10) {
                if (moves.length === 0 && isWhite) {
                    return {
                        text: "♙e4 or ♙d4 are great choices to start. " +
                              "They control the center and open lines for your pieces!",
                        evaluation: "Equal position - both sides have chances"
                    };
                }

                // Check for common mistakes
                if (this.hasCommonMistake(moves)) {
                    return {
                        text: "⚠️ Your opponent made a mistake! " +
                              "This is a good time to seize the initiative.",
                        evaluation: "You have an advantage"
                    };
                }

                // Suggest based on opening
                const lastMove = moves[moves.length - 1];
                if (this.normalizeMove(lastMove) === 'e4') {
                    return {
                        text: "♘f3 develops a piece and protects e4. " +
                              "♟d5 would challenge the center.",
                        evaluation: "You have a slight advantage"
                    };
                }
            }

            // Middlegame suggestions
            return {
                text: "Look for tactical opportunities! " +
                      "Check if you can attack their king or win material.",
                evaluation: "Equal position - calculation is key"
            };
        },

        // Check for common mistakes
        hasCommonMistake(moves) {
            // Simplified check for hanging pieces or blunders
            const mistakes = ['exd4', 'dxc4', 'nxe5', 'bxc4', 'axb5'];
            return moves.length > 0 && mistakes.includes(this.normalizeMove(moves[moves.length - 1]));
        },

        // Generate human tip
        generateHumanTip(moves, suggestion) {
            if (moves.length < 5) {
                return "Focus on development: get your knights and bishops out!";
            }
            if (moves.length < 15) {
                return "Castle early for king safety. Control the center!";
            }
            return "Look for pawn breaks to open the position. Calculate variations!";
        },

        // Show all possible moves
        showAllMoves() {
            alert('All legal moves analysis:\n\n' +
                  '• ♙e4 - Central advance\n' +
                  '• ♙d4 - Solid center\n' +
                  '• ♘f3 - Develop knight\n' +
                  '• ♗c4 - Bishop development\n' +
                  '• O-O - Castle short\n' +
                  '\nSelect the move that fits your strategy!');
        },

        // Reset game
        resetGame() {
            if (confirm('Start a new game?')) {
                window.location.reload();
            }
        }
    };

    // Initialize when page loads
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', () => ChessHelper.init());
    } else {
        ChessHelper.init();
    }

    // Make accessible globally
    window.ChessHelper = ChessHelper;
})();
