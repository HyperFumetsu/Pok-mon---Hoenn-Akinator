<?php
require_once 'config.php';

echo "🔮 POKÉMON AKINATOR - TERCEIRA GERAÇÃO COMPLETA!\n";
echo "===============================================\n\n";

session_start();

// Load all 135 Pokémon
$stmt = $pdo->query("SELECT id FROM pokemon ORDER BY id");
$_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
$_SESSION['asked_questions'] = [];

echo "🌟 Agora com TODOS os 135 Pokémon da 3ª geração!\n";
echo "📋 Alguns exemplos: Treecko, Blaziken, Rayquaza, Metagross, Gardevoir...\n\n";

echo "💭 Pense em qualquer Pokémon da região de Hoenn (#252-386)\n";
echo "⚡ Pressione ENTER quando estiver pronto...";
fgets(STDIN);

$questionCount = 0;
$maxQuestions = 15;

while (count($_SESSION['possible_pokemon']) > 3 && $questionCount < $maxQuestions) {
    $questionCount++;
    
    // Get best question using improved algorithm
    $askedQuestions = $_SESSION['asked_questions'];
    $possiblePokemon = $_SESSION['possible_pokemon'];
    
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
    
    // Find question that splits most evenly
    foreach ($questions as $question) {
        $placeholders = str_repeat('?,', count($possiblePokemon) - 1) . '?';
        
        // Count YES answers
        $stmt = $pdo->prepare("
            SELECT COUNT(*) as count
            FROM pokemon_answers 
            WHERE question_id = ? AND answer = 'yes' AND pokemon_id IN ($placeholders)
        ");
        $params = array_merge([$question['id']], $possiblePokemon);
        $stmt->execute($params);
        $yesCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
        
        // Count NO answers
        $stmt = $pdo->prepare("
            SELECT COUNT(*) as count
            FROM pokemon_answers 
            WHERE question_id = ? AND answer = 'no' AND pokemon_id IN ($placeholders)
        ");
        $stmt->execute($params);
        $noCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
        
        $total = $yesCount + $noCount;
        if ($total > 0) {
            $ratio = min($yesCount, $noCount) / $total;
            if ($ratio > $bestScore) {
                $bestScore = $ratio;
                $bestQuestion = $question;
            }
        }
    }
    
    if (!$bestQuestion && !empty($questions)) {
        $bestQuestion = $questions[0];
    }
    
    if (!$bestQuestion) break;
    
    echo "\n🤔 Pergunta $questionCount: " . $bestQuestion['question_text'] . "\n";
    echo "📊 Pokémon restantes: " . count($_SESSION['possible_pokemon']) . "\n";
    echo "💭 Digite 'sim' ou 'nao': ";
    
    $answer = strtolower(trim(fgets(STDIN)));
    $answer = ($answer === 'sim' || $answer === 's') ? 'yes' : 'no';
    
    echo "✅ Você respondeu: " . ($answer === 'yes' ? 'SIM' : 'NÃO') . "\n";
    
    // Filter Pokémon
    $_SESSION['asked_questions'][] = $bestQuestion['id'];
    
    $placeholders = str_repeat('?,', count($possiblePokemon) - 1) . '?';
    $stmt = $pdo->prepare("
        SELECT pokemon_id 
        FROM pokemon_answers 
        WHERE question_id = ? AND answer = ? AND pokemon_id IN ($placeholders)
    ");
    
    $params = array_merge([$bestQuestion['id'], $answer], $possiblePokemon);
    $stmt->execute($params);
    
    $_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
}

// Make guess
echo "\n" . str_repeat("=", 50) . "\n";
if (!empty($_SESSION['possible_pokemon'])) {
    $pokemonId = $_SESSION['possible_pokemon'][0];
    
    $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
    $stmt->execute([$pokemonId]);
    $pokemon = $stmt->fetch(PDO::FETCH_ASSOC);
    
    echo "🎯 EU ACHO QUE É: " . strtoupper($pokemon['name']) . "!\n";
    
    if (count($_SESSION['possible_pokemon']) > 1) {
        echo "🔍 (Outras " . (count($_SESSION['possible_pokemon']) - 1) . " possibilidades restantes)\n";
    }
    
    echo "🤞 Acertei? (sim/nao): ";
    
    $correct = strtolower(trim(fgets(STDIN)));
    if ($correct === 'sim' || $correct === 's') {
        echo "\n🎉 FANTÁSTICO! Consegui adivinhar em $questionCount perguntas!\n";
        echo "🧠 Meu algoritmo dominou os 135 Pokémon da 3ª geração!\n";
        echo "⭐ Eficiência: " . round((15 - $questionCount) / 15 * 100) . "%\n";
    } else {
        echo "\n😅 Que desafio! Você me pegou dessa vez!\n";
        echo "🤔 Em qual Pokémon você estava pensando?\n";
        
        if (count($_SESSION['possible_pokemon']) > 1) {
            echo "🔍 Minhas outras suspeitas eram:\n";
            foreach (array_slice($_SESSION['possible_pokemon'], 1, 5) as $id) {
                $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
                $stmt->execute([$id]);
                $name = $stmt->fetch(PDO::FETCH_ASSOC)['name'];
                echo "   • $name\n";
            }
        }
    }
} else {
    echo "❌ Impossível! Não encontrei nenhum Pokémon!\n";
    echo "🤔 Tem certeza que é da 3ª geração (Hoenn)?\n";
}

echo "\n🔮 Obrigado por testar o Pokémon Akinator completo!\n";
echo "🌟 Com 135 Pokémon, 23 perguntas e 3.105 combinações!\n";
echo "🎮 Jogue novamente: php play_full_game.php\n";
?>
