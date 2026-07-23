// ==UserScript==
// @name         Chess.com Live Analysis Helper
// @namespace    http://tampermonkey.net/
// @version      2.0
// @description  Live chess coaching and human-like suggestions for chess.com
// @author       Chess Helper
// @match        https://www.chess.com/*
// @grant        GM_setValue
// @grant        GM_getValue
// @grant        GM_addStyle
// @run-at       document-idle
// ==/UserScript==

(function() {
    'use strict';

    // ============================================
    // CHESS HELPER - LIVE ANALYSIS ENGINE
    // ============================================

    class ChessHelperEngine {
        constructor() {
            this.PIECE_VALUES = { p: 100, n: 320, b: 330, r: 500, q: 900, k: 20000 };
            this.currentFen = '';
            this.moveHistory = [];
            this.skillLevel = GM_getValue('skillLevel', 'intermediate');
        }

        // Calculate position evaluation
        evaluate(fen) {
            const position = this.parseFen(fen);
            let eval = 0;

            // Material
            for (const piece of fen.split(' ')[0]) {
                if (this.PIECE_VALUES[piece]) {
                    eval += this.PIECE_VALUES[piece];
                }
            }

            // Center control bonus
            const centerSquares = ['d4', 'd5', 'e4', 'e5'];
            for (const sq of centerSquares) {
                const piece = this.getPieceOnSquare(fen, sq);
                if (piece && piece === piece.toUpperCase()) eval += 10;
                if (piece && piece === piece.toLowerCase()) eval -= 10;
            }

            // Development bonus (early game)
            const moveNum = this.moveHistory.length;
            if (moveNum < 15) {
                if (this.moveHistory.includes('Nf3') || this.moveHistory.includes('Nc3')) eval += 15;
                if (this.moveHistory.includes('Bc4') || this.moveHistory.includes('Bf5')) eval += 10;
            }

            return eval;
        }

        parseFen(fen) {
            return fen.split(' ')[0];
        }

        getPieceOnSquare(fen, square) {
            const file = square.charCodeAt(0) - 97;
            const rank = parseInt(square[1]) - 1;
            const rows = fen.split('/');
            let pieceCount = 0;
            for (let r = 7; r >= 0; r--) {
                for (const char of rows[r]) {
                    if (isNaN(char)) {
                        if (pieceCount === file + rank * 8) return char;
                        pieceCount++;
                    } else {
                        pieceCount += parseInt(char);
                        if (pieceCount > file + rank * 8) break;
                    }
                }
            }
            return null;
        }

        getHumanSuggestion(fen) {
            const eval = this.evaluate(fen);
            const isWhiteTurn = fen.split(' ')[1] === 'w';
            const moveNum = this.moveHistory.length;

            // Opening phase
            if (moveNum < 10) {
                return this.getOpeningSuggestion(fen, isWhiteTurn);
            }

            // Middlegame
            if (moveNum < 30) {
                return this.getMiddlegameSuggestion(fen, isWhiteTurn, eval);
            }

            // Endgame
            return this.getEndgameSuggestion(fen, isWhiteTurn, eval);
        }

        getOpeningSuggestion(fen, isWhiteTurn) {
            const lastMove = this.moveHistory[this.moveHistory.length - 1];
            const normalizedLast = lastMove ? lastMove.replace(/[+#]/g, '') : '';

            // e4 responses
            if (normalizedLast === 'e4') {
                if (isWhiteTurn) {
                    return {
                        move: 'Nf3',
                        reason: 'Develop your knight and protect e4. Classic opening move!',
                        rating: 85,
                        type: 'good'
                    };
                }
                return {
                    move: 'c5 or e5',
                    reason: 'Challenging the center is good. Sicilian (c5) or Open Game (e5)!',
                    rating: 80,
                    type: 'good'
                };
            }

            // d4 responses
            if (normalizedLast === 'd4') {
                if (isWhiteTurn) {
                    return {
                        move: 'c4 or Nf3',
                        reason: 'Queens Gambit (c4) or Torre Attack - both solid!',
                        rating: 85,
                        type: 'good'
                    };
                }
                return {
                    move: 'd5 or e6',
                    reason: 'Maintain central presence. d5 creates tension, e6 is solid.',
                    rating: 80,
                    type: 'good'
                };
            }

            // Generic opening advice
            return {
                move: 'Develop pieces',
                reason: 'Get knights and bishops out. Castle early for king safety!',
                rating: 70,
                type: 'ok'
            };
        }

        getMiddlegameSuggestion(fen, isWhiteTurn, eval) {
            const suggestions = [];

            // Tactical opportunities
            if (eval > 100) {
                suggestions.push({
                    move: 'Attack!',
                    reason: 'You have material advantage. Press the attack!',
                    rating: 90,
                    type: 'good'
                });
            } else if (eval < -100) {
                suggestions.push({
                    move: 'Defend',
                    reason: 'Be careful! Look for exchanges to simplify.',
                    rating: 90,
                    type: 'warning'
                });
            }

            // General middlegame advice
            suggestions.push({
                move: 'Calculate tactics',
                reason: 'Look for checks, captures, and threats. Find combinations!',
                rating: 70,
                type: 'ok'
            });

            return suggestions[0];
        }

        getEndgameSuggestion(fen, isWhiteTurn, eval) {
            if (eval > 200) {
                return {
                    move: 'Win material',
                    reason: 'Trade pieces, not pawns. Push your passed pawns!',
                    rating: 95,
                    type: 'good'
                };
            } else if (eval < -200) {
                return {
                    move: 'Counter-attack',
                    reason: 'Create counter-play. Look for perpetual check opportunities.',
                    rating: 85,
                    type: 'warning'
                };
            }

            return {
                move: 'Centralize king',
                reason: 'In endgames, the king should walk to the center!',
                rating: 80,
                type: 'good'
            };
        }
    }

    // ============================================
    // OPENING DATABASE
    // ============================================

    const OPENINGS_DB = [
        // Ruy Lopez Family
        { name: "Ruy Lopez", eco: "C60", moves: ["e4","e5","Nf3","Nc6","Bb5"], category: "Open" },
        { name: "Berlin Defense", eco: "C65", moves: ["e4","e5","Nf3","Nc6","Bb5","Nf6"], category: "Open" },
        { name: "Morphy Defense", eco: "C60", moves: ["e4","e5","Nf3","Nc6","Bb5","a6"], category: "Open" },
        { name: "Marshall Attack", eco: "C63", moves: ["e4","e5","Nf3","Nc6","Bb5","a6","Ba4","Nf6","O-O","Be7","Re1","b5","Bb3"], category: "Open" },

        // Italian Game
        { name: "Italian Game", eco: "C50", moves: ["e4","e5","Nf3","Nc6","Bc4","Bc5"], category: "Open" },
        { name: "Two Knights Defense", eco: "C55", moves: ["e4","e5","Nf3","Nc6","Bc4","Nf6"], category: "Open" },
        { name: "Evans Gambit", eco: "C51", moves: ["e4","e5","Nf3","Nc6","Bc4","Bc5","b4"], category: "Open" },

        // Sicilian Family
        { name: "Sicilian Defense", eco: "B32", moves: ["e4","c5"], category: "Semi-Open" },
        { name: "Sicilian Najdorf", eco: "B90", moves: ["e4","c5","Nf3","d6","d4","cxd4","Nxd4","Nf6","Nc3","a6"], category: "Semi-Open" },
        { name: "Sicilian Dragon", eco: "B70", moves: ["e4","c5","Nf3","d6","d4","cxd4","Nxd4","Nf6","Nc3","g6"], category: "Semi-Open" },
        { name: "Sicilian Scheveningen", eco: "B80", moves: ["e4","c5","Nf3","d6","d4","cxd4","Nxd4","Nf6","Nc3","e6"], category: "Semi-Open" },
        { name: "Sicilian Alapin", eco: "B22", moves: ["e4","c5","c3"], category: "Semi-Open" },
        { name: "Sicilian Sveshnikov", eco: "B33", moves: ["e4","c5","Nf3","Nc6","d4","cxd4","Nxd4","Nf6","Nc3","e5"], category: "Semi-Open" },
        { name: "Sicilian Rossolimo", eco: "B30", moves: ["e4","c5","Nf3","Nc6","Bb5"], category: "Semi-Open" },

        // French Defense
        { name: "French Defense", eco: "C00", moves: ["e4","e6"], category: "Semi-Open" },
        { name: "French Winawer", eco: "C15", moves: ["e4","e6","d4","d5","Nc3","Bb4"], category: "Semi-Open" },
        { name: "French Tarrasch", eco: "C03", moves: ["e4","e6","d4","d5"], category: "Semi-Open" },
        { name: "French Advance", eco: "C02", moves: ["e4","e6","d4","d5","e5"], category: "Semi-Open" },

        // Caro-Kann Defense
        { name: "Caro-Kann Defense", eco: "B10", moves: ["e4","c6"], category: "Semi-Open" },
        { name: "Caro-Kann Classical", eco: "B18", moves: ["e4","c6","d4","d5","Nc3","dxe4","Nxe4","Bf5"], category: "Semi-Open" },
        { name: "Panov-Botvinnik", eco: "B13", moves: ["e4","c6","d4","d5","exd5","cxd5"], category: "Semi-Open" },

        // King's Indian Family
        { name: "King's Indian Defense", eco: "E60", moves: ["d4","Nf6","c4","g6"], category: "Indian" },
        { name: "King's Indian Samisch", eco: "E81", moves: ["d4","Nf6","c4","g6","Nc3","Bg7","e4","d6","f3"], category: "Indian" },
        { name: "King's Indian Bayonet", eco: "E81", moves: ["d4","Nf6","c4","g6","Nc3","Bg7","Be3","d6","Qd2","Nc6","h4"], category: "Indian" },

        // Nimzo-Indian
        { name: "Nimzo-Indian Defense", eco: "E20", moves: ["d4","Nf6","c4","e6","Nc3","Bb4"], category: "Indian" },
        { name: "Nimzo-Indian Rubinstein", eco: "E41", moves: ["d4","Nf6","c4","e6","Nc3","Bb4","e3"], category: "Indian" },

        // Queen's Gambit
        { name: "Queen's Gambit", eco: "D06", moves: ["d4","d5","c4"], category: "Closed" },
        { name: "QGD Orthodox", eco: "D04", moves: ["d4","d5","c4","Nf6","Nf3","Bf5"], category: "Closed" },
        { name: "QGD Semi-Tarrasch", eco: "D43", moves: ["d4","d5","c4","e6","Nc3","c6","Nf3"], category: "Closed" },
        { name: "Slav Defense", eco: "D11", moves: ["d4","d5","c4","c6"], category: "Closed" },
        { name: "Semi-Slav Defense", eco: "D43", moves: ["d4","d5","c4","c6","Nc3","Nf6","Nf3","e6"], category: "Closed" },

        // Grunfeld
        { name: "Grunfeld Defense", eco: "E60", moves: ["d4","Nf6","c4","g6","Nc3","d5"], category: "Indian" },
        { name: "Grunfeld Exchange", eco: "E81", moves: ["d4","Nf6","c4","g6","Nc3","d5","cxd5","Nxd5"], category: "Indian" },

        // London System
        { name: "London System", eco: "A46", moves: ["d4","Nf6","Nf3","e6","Bf4"], category: "Closed" },
        { name: "Torre Attack", eco: "A48", moves: ["d4","Nf6","Nf3","g6","Bg5"], category: "Semi-Closed" },

        // Catalan
        { name: "Catalan Opening", eco: "E00", moves: ["d4","Nf6","c4","e6"], category: "Closed" },

        // English
        { name: "English Opening", eco: "A10", moves: ["c4"], category: "Flank" },
        { name: "English vs Sicilian", eco: "A29", moves: ["c4","e5","Nc3","Nc6","Nf3"], category: "Flank" },

        // Other
        { name: "Petroff Defense", eco: "C42", moves: ["e4","e5","Nf3","Nf6"], category: "Open" },
        { name: "Philidor Defense", eco: "C41", moves: ["e4","e5","Nf3","d6"], category: "Open" },
        { name: "Pirc Defense", eco: "B07", moves: ["e4","d6"], category: "Semi-Open" },
        { name: "Alekhine Defense", eco: "B02", moves: ["e4","Nf6"], category: "Semi-Open" },
        { name: "Scandinavian Defense", eco: "B01", moves: ["e4","d5"], category: "Semi-Open" },
        { name: "Benoni Defense", eco: "A56", moves: ["d4","Nf6","c4","c5"], category: "Indian" },
        { name: "Dutch Defense", eco: "A80", moves: ["d4","f5"], category: "Semi-Closed" },
        { name: "Budapest Gambit", eco: "A51", moves: ["d4","Nf6","c4","e5"], category: "Indian" }
    ];

    // ============================================
    // UI COMPONENTS
    // ============================================

    class ChessHelperUI {
        constructor() {
            this.engine = new ChessHelperEngine();
            this.panelVisible = GM_getValue('panelVisible', false);
            this.init();
        }

        init() {
            this.injectStyles();
            this.createToggleButton();
            this.createPanel();
            if (this.panelVisible) this.showPanel();
        }

        injectStyles() {
            GM_addStyle(`
                .ch-helper-btn {
                    position: fixed !important;
                    top: 80px !important;
                    right: 20px !important;
                    z-index: 99999 !important;
                    background: linear-gradient(135deg, #2D5A87 0%, #1a3a5c 100%) !important;
                    color: white !important;
                    border: none !important;
                    padding: 14px 20px !important;
                    border-radius: 10px !important;
                    cursor: pointer !important;
                    font-size: 14px !important;
                    font-weight: 600 !important;
                    box-shadow: 0 4px 20px rgba(0,0,0,0.4) !important;
                    transition: all 0.3s ease !important;
                }

                .ch-helper-btn:hover {
                    transform: translateY(-2px) !important;
                    box-shadow: 0 6px 25px rgba(0,0,0,0.5) !important;
                }

                .ch-helper-panel {
                    position: fixed !important;
                    top: 130px !important;
                    right: 20px !important;
                    width: 340px !important;
                    max-height: 70vh !important;
                    background: linear-gradient(180deg, rgba(35,40,55,0.98) 0%, rgba(25,30,45,0.98) 100%) !important;
                    border-radius: 16px !important;
                    padding: 20px !important;
                    color: white !important;
                    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif !important;
                    box-shadow: 0 12px 50px rgba(0,0,0,0.6) !important;
                    z-index: 99998 !important;
                    overflow-y: auto !important;
                    backdrop-filter: blur(10px) !important;
                    border: 1px solid rgba(255,255,255,0.1) !important;
                }

                .ch-helper-header {
                    display: flex !important;
                    justify-content: space-between !important;
                    align-items: center !important;
                    margin-bottom: 16px !important;
                    padding-bottom: 12px !important;
                    border-bottom: 1px solid rgba(255,255,255,0.1) !important;
                }

                .ch-helper-title {
                    font-size: 18px !important;
                    font-weight: 700 !important;
                    color: #8BA4D9 !important;
                }

                .ch-helper-close {
                    background: rgba(255,255,255,0.1) !important;
                    border: none !important;
                    color: #888 !important;
                    font-size: 24px !important;
                    cursor: pointer !important;
                    padding: 4px 10px !important;
                    border-radius: 6px !important;
                    line-height: 1 !important;
                }

                .ch-helper-close:hover {
                    background: rgba(255,255,255,0.2) !important;
                    color: white !important;
                }

                .ch-helper-section {
                    margin-bottom: 18px !important;
                }

                .ch-helper-label {
                    font-size: 10px !important;
                    color: #666 !important;
                    text-transform: uppercase !important;
                    letter-spacing: 1px !important;
                    margin-bottom: 8px !important;
                }

                .ch-helper-opening {
                    font-size: 15px !important;
                    color: #4A90D9 !important;
                    font-weight: 600 !important;
                    padding: 10px 12px !important;
                    background: rgba(74,144,217,0.15) !important;
                    border-radius: 8px !important;
                }

                .ch-helper-suggestion {
                    font-size: 14px !important;
                    line-height: 1.6 !important;
                    color: #E8E8E8 !important;
                    padding: 12px !important;
                    background: rgba(0,0,0,0.2) !important;
                    border-radius: 8px !important;
                    border-left: 3px solid #4CAF50 !important;
                }

                .ch-helper-warning {
                    border-left-color: #FFC107 !important;
                }

                .ch-helper-danger {
                    border-left-color: #F44336 !important;
                }

                .ch-helper-evaluation {
                    font-size: 13px !important;
                    color: #888 !important;
                }

                .ch-helper-tip {
                    font-size: 12px !important;
                    color: #666 !important;
                    font-style: italic !important;
                    padding: 10px !important;
                    background: rgba(255,255,255,0.05) !important;
                    border-radius: 6px !important;
                }

                .ch-helper-skills {
                    display: flex !important;
                    gap: 6px !important;
                    flex-wrap: wrap !important;
                }

                .ch-helper-skill-btn {
                    background: rgba(255,255,255,0.1) !important;
                    border: 1px solid rgba(255,255,255,0.1) !important;
                    color: #aaa !important;
                    padding: 6px 12px !important;
                    border-radius: 6px !important;
                    cursor: pointer !important;
                    font-size: 11px !important;
                    transition: all 0.2s !important;
                }

                .ch-helper-skill-btn:hover {
                    background: rgba(255,255,255,0.15) !important;
                }

                .ch-helper-skill-btn.active {
                    background: #4A90D9 !important;
                    border-color: #4A90D9 !important;
                    color: white !important;
                }

                .ch-helper-moves {
                    font-family: 'Courier New', monospace !important;
                    font-size: 11px !important;
                    background: rgba(0,0,0,0.3) !important;
                    padding: 10px !important;
                    border-radius: 6px !important;
                    max-height: 100px !important;
                    overflow-y: auto !important;
                    color: #aaa !important;
                }

                .ch-helper-divider {
                    height: 1px !important;
                    background: rgba(255,255,255,0.1) !important;
                    margin: 16px 0 !important;
                }

                .ch-helper-badge {
                    display: inline-block !important;
                    padding: 2px 8px !important;
                    border-radius: 4px !important;
                    font-size: 10px !important;
                    font-weight: 600 !important;
                    margin-left: 8px !important;
                }

                .ch-helper-badge-good { background: #4CAF50 !important; }
                .ch-helper-badge-warning { background: #FFC107 !important; color: black !important; }
                .ch-helper-badge-danger { background: #F44336 !important; }
            `);
        }

        createToggleButton() {
            this.toggleBtn = document.createElement('button');
            this.toggleBtn.className = 'ch-helper-btn';
            this.toggleBtn.innerHTML = '♔ Chess Helper';
            this.toggleBtn.onclick = () => this.togglePanel();
            document.body.appendChild(this.toggleBtn);
        }

        createPanel() {
            this.panel = document.createElement('div');
            this.panel.className = 'ch-helper-panel';
            this.panel.innerHTML = `
                <div class="ch-helper-header">
                    <span class="ch-helper-title">♔ Chess Helper</span>
                    <button class="ch-helper-close" onclick="ChessHelperApp.togglePanel()">×</button>
                </div>

                <div class="ch-helper-section">
                    <div class="ch-helper-label">Opening</div>
                    <div class="ch-helper-opening" id="ch-opening">
                        Starting position
                    </div>
                </div>

                <div class="ch-helper-section">
                    <div class="ch-helper-label">Skill Level</div>
                    <div class="ch-helper-skills">
                        <button class="ch-helper-skill-btn" data-skill="beginner">Beginner</button>
                        <button class="ch-helper-skill-btn" data-skill="casual">Casual</button>
                        <button class="ch-helper-skill-btn active" data-skill="intermediate">Club</button>
                        <button class="ch-helper-skill-btn" data-skill="club">Advanced</button>
                    </div>
                </div>

                <div class="ch-helper-divider"></div>

                <div class="ch-helper-section">
                    <div class="ch-helper-label">Suggestion <span class="ch-helper-badge ch-helper-badge-good">GOOD</span></div>
                    <div class="ch-helper-suggestion" id="ch-suggestion">
                        Make a move to get suggestions...
                    </div>
                </div>

                <div class="ch-helper-section">
                    <div class="ch-helper-label">Position Evaluation</div>
                    <div class="ch-helper-evaluation" id="ch-evaluation">
                        Equal position
                    </div>
                </div>

                <div class="ch-helper-section">
                    <div class="ch-helper-label">Human Tips</div>
                    <div class="ch-helper-tip" id="ch-tip">
                        Focus on development in the opening!
                    </div>
                </div>

                <div class="ch-helper-section">
                    <div class="ch-helper-label">Game Moves</div>
                    <div class="ch-helper-moves" id="ch-moves">
                        No moves yet
                    </div>
                </div>
            `;

            document.body.appendChild(this.panel);

            // Skill buttons
            this.panel.querySelectorAll('.ch-helper-skill-btn').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    this.setSkillLevel(e.target.dataset.skill);
                });
            });
        }

        togglePanel() {
            this.panelVisible = !this.panelVisible;
            GM_setValue('panelVisible', this.panelVisible);
            if (this.panelVisible) {
                this.showPanel();
            } else {
                this.hidePanel();
            }
        }

        showPanel() {
            this.panel.style.display = 'block';
            this.updateAnalysis();
        }

        hidePanel() {
            this.panel.style.display = 'none';
        }

        setSkillLevel(level) {
            this.engine.skillLevel = level;
            GM_setValue('skillLevel', level);

            this.panel.querySelectorAll('.ch-helper-skill-btn').forEach(btn => {
                btn.classList.remove('active');
                if (btn.dataset.skill === level) {
                    btn.classList.add('active');
                }
            });
        }

        updateAnalysis() {
            // Get current FEN from chess.com
            const fenElement = document.querySelector('[data-board-fen]');
            const fen = fenElement ? fenElement.dataset.boardFen : 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';

            // Get move history
            const moveElements = document.querySelectorAll('[data-ply]');
            this.engine.moveHistory = Array.from(moveElements).map(el => el.textContent.trim());

            // Identify opening
            const opening = this.identifyOpening(this.engine.moveHistory);

            // Get suggestion
            const suggestion = this.engine.getHumanSuggestion(fen);

            // Generate tip
            const tip = this.generateTip(this.engine.moveHistory, suggestion);

            // Update UI
            document.getElementById('ch-opening').textContent = opening || 'Position out of book';
            document.getElementById('ch-suggestion').textContent = `${suggestion.move}: ${suggestion.reason}`;
            document.getElementById('ch-evaluation').textContent = suggestion.rating > 80 ? 'Advantage' : 'Equal';
            document.getElementById('ch-tip').textContent = tip;

            // Update suggestion styling
            const suggestionEl = document.getElementById('ch-suggestion');
            suggestionEl.classList.remove('ch-helper-warning', 'ch-helper-danger');
            if (suggestion.type === 'warning') {
                suggestionEl.classList.add('ch-helper-warning');
            }

            // Update moves
            const movesText = this.engine.moveHistory.length > 0
                ? this.formatMoves(this.engine.moveHistory)
                : 'No moves yet';
            document.getElementById('ch-moves').textContent = movesText;
        }

        identifyOpening(moves) {
            for (const opening of OPENINGS_DB) {
                if (moves.length >= opening.moves.length) {
                    const match = moves.slice(0, opening.moves.length).every(
                        (move, i) => this.normalizeMove(move) === this.normalizeMove(opening.moves[i])
                    );
                    if (match) {
                        return `${opening.eco}: ${opening.name}`;
                    }
                }
            }
            return null;
        }

        normalizeMove(move) {
            return move.toLowerCase()
                .replace(/[+#x]/g, '')
                .replace(/1\. /g, '');
        }

        generateTip(moves, suggestion) {
            if (moves.length === 0) {
                return "e4 or d4 are great first moves!";
            }
            if (moves.length < 6) {
                return "Develop your knights and bishops. Castle early!";
            }
            if (moves.length < 15) {
                return "Look for tactical combinations. Attack the king!";
            }
            if (suggestion.rating > 85) {
                return "You have a good position! Press your advantage!";
            }
            if (suggestion.rating < 70) {
                return "Be careful! Calculate each move carefully.";
            }
            return "Continue developing your position strategically.";
        }

        formatMoves(moves) {
            let result = '';
            for (let i = 0; i < moves.length; i += 2) {
                result += `${Math.floor(i/2) + 1}. ${moves[i]} `;
                if (moves[i + 1]) {
                    result += `${moves[i + 1]} `;
                }
            }
            return result.trim() || 'No moves';
        }
    }

    // ============================================
    // INITIALIZATION
    // ============================================

    let app;

    function init() {
        app = new ChessHelperUI();

        // Watch for game updates
        setInterval(() => {
            if (app.panelVisible) {
                app.updateAnalysis();
            }
        }, 1500);

        // Also update on click
        document.addEventListener('click', (e) => {
            if (e.target.closest('.move')) {
                setTimeout(() => app.updateAnalysis(), 300);
            }
        });
    }

    // Start
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', init);
    } else {
        init();
    }

    // Global access
    window.ChessHelperApp = {
        togglePanel: () => app.togglePanel()
    };
})();
