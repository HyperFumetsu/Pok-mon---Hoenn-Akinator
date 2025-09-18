<?php
require_once 'config.php';

echo "🔮 POKÉMON AKINATOR - JOGUE AGORA!\n";
echo "=================================\n\n";

session_start();

// Load all Pokémon
$stmt = $pdo->query("SELECT id FROM pokemon ORDER BY id");
$_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
$_SESSION['asked_questions'] = [];

echo "Pense em um destes Pokémon:\n";
$stmt = $pdo->query("SELECT name FROM pokemon ORDER BY name");
$pokemon_list = $stmt->fetchAll(PDO::FETCH_COLUMN);
echo implode(", ", $pokemon_list) . "\n\n";

echo "Pressione ENTER quando estiver pronto...";
fgets(STDIN);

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
    
    echo "\n🤔 Pergunta $questionCount: " . $question['question_text'] . "\n";
    echo "📊 Pokémon restantes: " . count($_SESSION['possible_pokemon']) . "\n";
    echo "💭 Digite 'sim' ou 'nao': ";
    
    $answer = strtolower(trim(fgets(STDIN)));
    $answer = ($answer === 'sim' || $answer === 's') ? 'yes' : 'no';
    
    echo "✅ Você respondeu: " . ($answer === 'yes' ? 'SIM' : 'NÃO') . "\n";
    
    // Filter Pokémon
    $_SESSION['asked_questions'][] = $question['id'];
    
    $possiblePokemon = $_SESSION['possible_pokemon'];
    if (!empty($possiblePokemon)) {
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
}

// Make guess
echo "\n" . str_repeat("=", 40) . "\n";
if (!empty($_SESSION['possible_pokemon'])) {
    $pokemonId = $_SESSION['possible_pokemon'][0];
    
    $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
    $stmt->execute([$pokemonId]);
    $pokemon = $stmt->fetch(PDO::FETCH_ASSOC);
    
    echo "🎯 EU ACHO QUE É: " . strtoupper($pokemon['name']) . "!\n";
    echo "🤞 Acertei? (sim/nao): ";
    
    $correct = strtolower(trim(fgets(STDIN)));
    if ($correct === 'sim' || $correct === 's') {
        echo "\n🎉 YEEEESS! Consegui adivinhar em $questionCount perguntas!\n";
        echo "🧠 Meu algoritmo funcionou perfeitamente!\n";
    } else {
        echo "\n😅 Poxa! Dessa vez você me pegou!\n";
        echo "🤔 Em qual Pokémon você estava pensando?\n";
        if (count($_SESSION['possible_pokemon']) > 1) {
            echo "🔍 Outras possibilidades eram: ";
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
    echo "❌ Hmm... não consegui encontrar nenhum Pokémon!\n";
    echo "🤔 Você respondeu todas as perguntas corretamente?\n";
}

echo "\n🔮 Obrigado por jogar o Pokémon Akinator!\n";
echo "🌟 Quer jogar novamente? Execute: php play_game.php\n";
?>
