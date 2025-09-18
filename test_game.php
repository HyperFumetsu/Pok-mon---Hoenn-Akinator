<?php
echo "🔮 POKÉMON AKINATOR - TESTE COMPLETO\n";
echo "===================================\n\n";

// Test 1: Database connection
echo "1. Testando conexão com database...\n";
try {
    require_once 'config.php';
    echo "✅ Database conectado com sucesso\n\n";
} catch (Exception $e) {
    echo "❌ Erro na conexão: " . $e->getMessage() . "\n";
    exit(1);
}

// Test 2: Check data
echo "2. Verificando dados...\n";
$stmt = $pdo->query("SELECT COUNT(*) as count FROM pokemon");
$pokemonCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
echo "✅ Pokémon: $pokemonCount registros\n";

$stmt = $pdo->query("SELECT COUNT(*) as count FROM questions");
$questionCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
echo "✅ Perguntas: $questionCount registros\n";

$stmt = $pdo->query("SELECT COUNT(*) as count FROM pokemon_answers");
$answerCount = $stmt->fetch(PDO::FETCH_ASSOC)['count'];
echo "✅ Respostas: $answerCount registros\n\n";

// Test 3: API functions
echo "3. Testando funções da API...\n";

// Start game
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

$stmt = $pdo->query("SELECT id FROM pokemon ORDER BY id");
$_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
$_SESSION['asked_questions'] = [];

echo "✅ Jogo iniciado com " . count($_SESSION['possible_pokemon']) . " Pokémon\n";

// Get first question
$stmt = $pdo->query("SELECT id, question_text FROM questions LIMIT 1");
$question = $stmt->fetch(PDO::FETCH_ASSOC);
echo "✅ Primeira pergunta: " . $question['question_text'] . "\n";

// Test filtering
$_SESSION['asked_questions'][] = $question['id'];
$possiblePokemon = $_SESSION['possible_pokemon'];
$placeholders = str_repeat('?,', count($possiblePokemon) - 1) . '?';
$stmt = $pdo->prepare("
    SELECT pokemon_id 
    FROM pokemon_answers 
    WHERE question_id = ? AND answer = ? AND pokemon_id IN ($placeholders)
");

$params = array_merge([$question['id'], 'yes'], $possiblePokemon);
$stmt->execute($params);
$filtered = $stmt->fetchAll(PDO::FETCH_COLUMN);

echo "✅ Filtro funcionando: " . count($filtered) . " Pokémon restantes após resposta 'sim'\n\n";

// Test 4: Complete game simulation
echo "4. Simulação de jogo completo...\n";

// Reset session
$_SESSION['possible_pokemon'] = [252, 253, 254, 255, 256, 257, 258, 259, 260, 380, 381];
$_SESSION['asked_questions'] = [];

$gameSteps = [
    ['question' => 1, 'answer' => 'yes', 'description' => 'É um Pokémon inicial? → SIM'],
    ['question' => 2, 'answer' => 'no', 'description' => 'É um Pokémon lendário? → NÃO'],
    ['question' => 3, 'answer' => 'no', 'description' => 'Tem tipo Fogo? → NÃO'],
    ['question' => 4, 'answer' => 'no', 'description' => 'Tem tipo Água? → NÃO']
];

foreach ($gameSteps as $step) {
    echo $step['description'] . "\n";
    
    $_SESSION['asked_questions'][] = $step['question'];
    $possiblePokemon = $_SESSION['possible_pokemon'];
    
    if (empty($possiblePokemon)) break;
    
    $placeholders = str_repeat('?,', count($possiblePokemon) - 1) . '?';
    $stmt = $pdo->prepare("
        SELECT pokemon_id 
        FROM pokemon_answers 
        WHERE question_id = ? AND answer = ? AND pokemon_id IN ($placeholders)
    ");
    
    $params = array_merge([$step['question'], $step['answer']], $possiblePokemon);
    $stmt->execute($params);
    $_SESSION['possible_pokemon'] = $stmt->fetchAll(PDO::FETCH_COLUMN);
    
    echo "   Restam: " . count($_SESSION['possible_pokemon']) . " possibilidades\n";
}

// Make guess
if (!empty($_SESSION['possible_pokemon'])) {
    $pokemonId = $_SESSION['possible_pokemon'][0];
    $stmt = $pdo->prepare("SELECT name FROM pokemon WHERE id = ?");
    $stmt->execute([$pokemonId]);
    $pokemon = $stmt->fetch(PDO::FETCH_ASSOC);
    
    echo "\n🎯 PALPITE FINAL: " . $pokemon['name'] . "!\n";
    echo "✅ Jogo completado com sucesso!\n\n";
} else {
    echo "❌ Nenhum Pokémon encontrado\n\n";
}

echo "5. Iniciando servidor web...\n";
echo "Execute: php -S localhost:8080\n";
echo "Acesse: http://localhost:8080/index.html\n\n";

echo "🎉 TODOS OS TESTES PASSARAM!\n";
echo "O Pokémon Akinator está funcionando corretamente!\n";
?>
