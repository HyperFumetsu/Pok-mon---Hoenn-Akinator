<?php
if (!headers_sent()) {
    header('Content-Type: application/json');
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Methods: POST, GET');
    header('Access-Control-Allow-Headers: Content-Type');
}

require_once 'config.php';

$action = $_GET['action'] ?? '';

switch($action) {
    case 'start':
        startGame();
        break;
    case 'answer':
        processAnswer();
        break;
    case 'test':
        testDatabase();
        break;
    default:
        echo json_encode(['error' => 'Invalid action']);
}

function testDatabase() {
    global $pdo;
    
    try {
        $stmt = $pdo->query("SELECT COUNT(*) as count FROM pokemon");
        $pokemonCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
        
        $stmt = $pdo->query("SELECT COUNT(*) as count FROM questions");
        $questionCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
        
        $stmt = $pdo->query("SELECT COUNT(*) as count FROM pokemon_answers");
        $answerCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
        
        echo json_encode([
            'status' => 'success',
            'pokemon_count' => $pokemonCount,
            'question_count' => $questionCount,
            'answer_count' => $answerCount
        ]);
    } catch(Exception $e) {
        echo json_encode(['error' => $e->getMessage()]);
    }
}

function startGame() {
    global $pdo;
    
    if (session_status() == PHP_SESSION_NONE) {
        session_start();
    }
    
    $stmt = $pdo->query("SELECT id FROM pokemon ORDER BY id");
    $_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
    $_SESSION['asked_questions'] = [];
    
    $question = getNextQuestion();
    echo json_encode($question);
}

function processAnswer() {
    if (session_status() == PHP_SESSION_NONE) {
        session_start();
    }
    
    $input = json_decode(file_get_contents('php://input'), true);
    if (!$input) {
        echo json_encode(['error' => 'Invalid input']);
        return;
    }
    
    $questionId = $input['questionId'];
    $answer = $input['answer'];
    
    $_SESSION['asked_questions'][] = $questionId;
    $_SESSION['possible_pokemon'] = filterPokemon($questionId, $answer, $_SESSION['possible_pokemon']);
    
    if (count($_SESSION['possible_pokemon']) <= 3) {
        echo json_encode(makeGuess());
    } else {
        $question = getNextQuestion();
        echo json_encode($question);
    }
}

function filterPokemon($questionId, $answer, $possiblePokemon) {
    global $pdo;
    
    if (empty($possiblePokemon)) return [];
    
    $placeholders = str_repeat('?,', count($possiblePokemon) - 1) . '?';
    $stmt = $pdo->prepare("
        SELECT pokemon_id 
        FROM pokemon_answers 
        WHERE question_id = ? AND answer = ? AND pokemon_id IN ($placeholders)
    ");
    
    $params = array_merge([$questionId, $answer], $possiblePokemon);
    $stmt->execute($params);
    
    return $stmt->fetchAll(PDO::FETCH_COLUMN);
}

function getNextQuestion() {
    global $pdo;
    
    $askedQuestions = $_SESSION['asked_questions'] ?? [];
    $possiblePokemon = $_SESSION['possible_pokemon'] ?? [];
    
    if (empty($possiblePokemon)) {
        return ['type' => 'error', 'message' => 'Nenhum Pokémon encontrado'];
    }
    
    // Find the question that best splits the remaining Pokémon
    $bestQuestion = null;
    $bestScore = 0;
    
    $questionQuery = "SELECT id, question_text FROM questions";
    if (!empty($askedQuestions)) {
        $placeholders = str_repeat('?,', count($askedQuestions) - 1) . '?';
        $questionQuery .= " WHERE id NOT IN ($placeholders)";
    }
    
    $stmt = $pdo->prepare($questionQuery);
    if (!empty($askedQuestions)) {
        $stmt->execute($askedQuestions);
    } else {
        $stmt->execute();
    }
    
    $questions = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    foreach ($questions as $question) {
        $yesCount = count(filterPokemon($question['id'], 'yes', $possiblePokemon));
        $noCount = count(filterPokemon($question['id'], 'no', $possiblePokemon));
        
        // Score based on how evenly it splits (closer to 50/50 is better)
        $total = $yesCount + $noCount;
        if ($total > 0) {
            $ratio = min($yesCount, $noCount) / $total;
            $score = $ratio * 1000; // Scale for comparison
            
            if ($score > $bestScore) {
                $bestScore = $score;
                $bestQuestion = $question;
            }
        }
    }
    
    if (!$bestQuestion && !empty($questions)) {
        $bestQuestion = $questions[0];
    }
    
    if (!$bestQuestion) {
        return makeGuess();
    }
    
    return [
        'type' => 'question',
        'id' => $bestQuestion['id'],
        'text' => $bestQuestion['question_text'],
        'remaining' => count($possiblePokemon)
    ];
}

function makeGuess() {
    global $pdo;
    
    $possiblePokemon = $_SESSION['possible_pokemon'] ?? [];
    
    if (empty($possiblePokemon)) {
        return ['type' => 'error', 'message' => 'Nenhum Pokémon encontrado'];
    }
    
    $pokemonId = $possiblePokemon[0];
    
    $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
    $stmt->execute([$pokemonId]);
    $pokemon = $stmt->fetch(PDO::FETCH_ASSOC);
    
    return [
        'type' => 'guess',
        'pokemon' => $pokemon['name'],
        'id' => $pokemonId,
        'remaining' => count($possiblePokemon)
    ];
}
?>
