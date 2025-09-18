<?php
require_once 'config_test.php';

echo "🔮 POKÉMON AKINATOR - SIMULAÇÃO DE JOGO\n";
echo "=====================================\n\n";

// Start session
session_start();

// Load all Pokémon
$stmt = $pdo->query("SELECT id FROM pokemon ORDER BY id");
$_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
$_SESSION['asked_questions'] = [];

echo "Pokémon carregados: " . count($_SESSION['possible_pokemon']) . "\n";
echo "Pense em um Pokémon da lista: Treecko, Grovyle, Sceptile, Torchic, Combusken, Blaziken, Mudkip, Marshtomp, Swampert, Latias, Latios\n\n";

$questionCount = 0;

while (count($_SESSION['possible_pokemon']) > 1 && $questionCount < 10) {
    $questionCount++;
    
    // Get next question
    $askedQuestions = $_SESSION['asked_questions'];
    $questionQuery = "SELECT id, question_text FROM questions";
    if (!empty($askedQuestions)) {
        $placeholders = str_repeat('?,', count($askedQuestions) - 1) . '?';
        $questionQuery .= " WHERE id NOT IN ($placeholders)";
    }
    $questionQuery .= " LIMIT 1";
    
    $stmt = $pdo->prepare($questionQuery);
    if (!empty($askedQuestions)) {
        $stmt->execute($askedQuestions);
    } else {
        $stmt->execute();
    }
    
    $question = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$question) break;
    
    echo "Pergunta $questionCount: " . $question['question_text'] . "\n";
    echo "Pokémon restantes: " . count($_SESSION['possible_pokemon']) . "\n";
    echo "Digite 'sim' ou 'nao': ";
    
    $answer = trim(fgets(STDIN));
    $answer = ($answer === 'sim' || $answer === 's') ? 'yes' : 'no';
    
    echo "Você respondeu: " . ($answer === 'yes' ? 'SIM' : 'NÃO') . "\n\n";
    
    // Filter Pokémon
    $_SESSION['asked_questions'][] = $question['id'];
    
    $possiblePokemon = $_SESSION['possible_pokemon'];
    $placeholders = str_repeat('?,', count($possiblePokemon) - 1) . '?';
    $stmt = $pdo->prepare("
        SELECT pokemon_id 
        FROM pokemon_answers 
        WHERE question_id = ? AND answer = ? AND pokemon_id IN ($placeholders)
    ");
    
    $params = array_merge([$question['id'], $answer], $possiblePokemon);
    $stmt->execute($params);
    
    $_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
}

// Make guess
if (!empty($_SESSION['possible_pokemon'])) {
    $pokemonId = $_SESSION['possible_pokemon'][0];
    
    $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
    $stmt->execute([$pokemonId]);
    $pokemon = $stmt->fetch(PDO::FETCH_ASSOC);
    
    echo "🎯 MEU PALPITE: " . $pokemon['name'] . "!\n";
    echo "Acertei? (sim/nao): ";
    
    $correct = trim(fgets(STDIN));
    if ($correct === 'sim' || $correct === 's') {
        echo "🎉 Ótimo! Consegui adivinhar em $questionCount perguntas!\n";
    } else {
        echo "😅 Ops! Dessa vez você me pegou!\n";
        if (count($_SESSION['possible_pokemon']) > 1) {
            echo "Outras possibilidades eram: ";
            foreach (array_slice($_SESSION['possible_pokemon'], 1, 3) as $id) {
                $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
                $stmt->execute([$id]);
                $name = $stmt->fetch(PDO::FETCH_ASSOC)['name'];
                echo "$name ";
            }
            echo "\n";
        }
    }
} else {
    echo "❌ Não consegui encontrar nenhum Pokémon que corresponda às suas respostas!\n";
}

echo "\nObrigado por jogar! 🔮\n";
?>
