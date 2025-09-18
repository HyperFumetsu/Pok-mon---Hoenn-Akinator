class PokemonAkinator {
    constructor() {
        this.currentQuestion = null;
        this.questionCount = 0;
        this.initializeElements();
        this.bindEvents();
    }

    initializeElements() {
        this.screens = {
            start: document.getElementById('start-screen'),
            question: document.getElementById('question-screen'),
            guess: document.getElementById('guess-screen'),
            result: document.getElementById('result-screen')
        };

        this.elements = {
            startBtn: document.getElementById('start-btn'),
            questionText: document.getElementById('question-text'),
            questionNumber: document.getElementById('question-number'),
            yesBtn: document.getElementById('yes-btn'),
            noBtn: document.getElementById('no-btn'),
            pokemonGuess: document.getElementById('pokemon-guess'),
            correctBtn: document.getElementById('correct-btn'),
            wrongBtn: document.getElementById('wrong-btn'),
            resultMessage: document.getElementById('result-message'),
            playAgainBtn: document.getElementById('play-again-btn')
        };
    }

    bindEvents() {
        this.elements.startBtn.addEventListener('click', () => this.startGame());
        this.elements.yesBtn.addEventListener('click', () => this.answerQuestion('yes'));
        this.elements.noBtn.addEventListener('click', () => this.answerQuestion('no'));
        this.elements.correctBtn.addEventListener('click', () => this.showResult('Ótimo! Eu consegui adivinhar! 🎉'));
        this.elements.wrongBtn.addEventListener('click', () => this.showResult('Ops! Dessa vez você me pegou! 😅'));
        this.elements.playAgainBtn.addEventListener('click', () => this.resetGame());
    }

    async startGame() {
        this.elements.startBtn.disabled = true;
        this.elements.startBtn.textContent = 'Carregando...';
        
        try {
            const response = await fetch('api.php?action=start');
            const data = await response.json();
            
            if (data.type === 'question') {
                this.showQuestion(data);
            }
        } catch (error) {
            console.error('Erro ao iniciar o jogo:', error);
            alert('Erro ao conectar com o servidor. Verifique se o PHP está rodando.');
        } finally {
            this.elements.startBtn.disabled = false;
            this.elements.startBtn.textContent = 'Começar';
        }
    }

    async answerQuestion(answer) {
        this.elements.yesBtn.disabled = true;
        this.elements.noBtn.disabled = true;
        
        try {
            const response = await fetch('api.php?action=answer', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({
                    questionId: this.currentQuestion.id,
                    answer: answer
                })
            });

            const data = await response.json();

            if (data.type === 'question') {
                this.showQuestion(data);
            } else if (data.type === 'guess') {
                this.showGuess(data.pokemon, data.remaining);
            } else if (data.type === 'error') {
                alert(data.message);
                this.resetGame();
            }
        } catch (error) {
            console.error('Erro ao processar resposta:', error);
            alert('Erro ao processar resposta.');
        } finally {
            this.elements.yesBtn.disabled = false;
            this.elements.noBtn.disabled = false;
        }
    }

    showQuestion(questionData) {
        this.currentQuestion = questionData;
        this.questionCount++;
        
        this.elements.questionNumber.textContent = this.questionCount;
        this.elements.questionText.textContent = questionData.text;
        
        // Show remaining count if available
        if (questionData.remaining) {
            const remainingText = document.querySelector('.question-counter');
            remainingText.innerHTML = `Pergunta ${this.questionCount} <small>(${questionData.remaining} possíveis)</small>`;
        }
        
        this.showScreen('question');
    }

    showGuess(pokemonName, remaining) {
        this.elements.pokemonGuess.textContent = pokemonName;
        
        // Show if there are other possibilities
        if (remaining > 1) {
            const guessBox = document.querySelector('.guess-box p');
            guessBox.textContent = `Acertei? (${remaining - 1} outras possibilidades)`;
        }
        
        this.showScreen('guess');
    }

    showResult(message) {
        this.elements.resultMessage.textContent = message;
        this.showScreen('result');
    }

    showScreen(screenName) {
        Object.values(this.screens).forEach(screen => {
            screen.classList.remove('active');
        });
        this.screens[screenName].classList.add('active');
    }

    resetGame() {
        this.questionCount = 0;
        this.currentQuestion = null;
        
        // Reset question counter display
        const remainingText = document.querySelector('.question-counter');
        remainingText.innerHTML = 'Pergunta <span id="question-number">1</span>';
        
        // Reset guess text
        const guessBox = document.querySelector('.guess-box p');
        guessBox.textContent = 'Acertei?';
        
        this.showScreen('start');
    }
}

// Initialize the game when the page loads
document.addEventListener('DOMContentLoaded', () => {
    new PokemonAkinator();
});
