CREATE DATABASE pokemon_akinator;
USE pokemon_akinator;

CREATE TABLE pokemon (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    type1 VARCHAR(20) NOT NULL,
    type2 VARCHAR(20),
    generation INT DEFAULT 3,
    is_starter BOOLEAN DEFAULT FALSE,
    is_legendary BOOLEAN DEFAULT FALSE,
    evolution_stage INT DEFAULT 1
);

CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text VARCHAR(255) NOT NULL,
    category VARCHAR(50) NOT NULL
);

CREATE TABLE pokemon_answers (
    pokemon_id INT,
    question_id INT,
    answer ENUM('yes', 'no') NOT NULL,
    PRIMARY KEY (pokemon_id, question_id),
    FOREIGN KEY (pokemon_id) REFERENCES pokemon(id),
    FOREIGN KEY (question_id) REFERENCES questions(id)
);

-- Insert all 3rd generation Pokémon (252-386)
INSERT INTO pokemon (id, name, type1, type2, is_starter, is_legendary, evolution_stage) VALUES
(252, 'Treecko', 'Grass', NULL, TRUE, FALSE, 1),
(253, 'Grovyle', 'Grass', NULL, FALSE, FALSE, 2),
(254, 'Sceptile', 'Grass', NULL, FALSE, FALSE, 3),
(255, 'Torchic', 'Fire', NULL, TRUE, FALSE, 1),
(256, 'Combusken', 'Fire', 'Fighting', FALSE, FALSE, 2),
(257, 'Blaziken', 'Fire', 'Fighting', FALSE, FALSE, 3),
(258, 'Mudkip', 'Water', NULL, TRUE, FALSE, 1),
(259, 'Marshtomp', 'Water', 'Ground', FALSE, FALSE, 2),
(260, 'Swampert', 'Water', 'Ground', FALSE, FALSE, 3),
(261, 'Poochyena', 'Dark', NULL, FALSE, FALSE, 1),
(262, 'Mightyena', 'Dark', NULL, FALSE, FALSE, 2),
(263, 'Zigzagoon', 'Normal', NULL, FALSE, FALSE, 1),
(264, 'Linoone', 'Normal', NULL, FALSE, FALSE, 2),
(265, 'Wurmple', 'Bug', NULL, FALSE, FALSE, 1),
(266, 'Silcoon', 'Bug', NULL, FALSE, FALSE, 2),
(267, 'Beautifly', 'Bug', 'Flying', FALSE, FALSE, 3),
(268, 'Cascoon', 'Bug', NULL, FALSE, FALSE, 2),
(269, 'Dustox', 'Bug', 'Poison', FALSE, FALSE, 3),
(270, 'Lotad', 'Water', 'Grass', FALSE, FALSE, 1),
(271, 'Lombre', 'Water', 'Grass', FALSE, FALSE, 2),
(272, 'Ludicolo', 'Water', 'Grass', FALSE, FALSE, 3),
(273, 'Seedot', 'Grass', NULL, FALSE, FALSE, 1),
(274, 'Nuzleaf', 'Grass', 'Dark', FALSE, FALSE, 2),
(275, 'Shiftry', 'Grass', 'Dark', FALSE, FALSE, 3),
(276, 'Taillow', 'Normal', 'Flying', FALSE, FALSE, 1),
(277, 'Swellow', 'Normal', 'Flying', FALSE, FALSE, 2),
(278, 'Wingull', 'Water', 'Flying', FALSE, FALSE, 1),
(279, 'Pelipper', 'Water', 'Flying', FALSE, FALSE, 2),
(280, 'Ralts', 'Psychic', 'Fairy', FALSE, FALSE, 1),
(281, 'Kirlia', 'Psychic', 'Fairy', FALSE, FALSE, 2),
(282, 'Gardevoir', 'Psychic', 'Fairy', FALSE, FALSE, 3),
(283, 'Surskit', 'Bug', 'Water', FALSE, FALSE, 1),
(284, 'Masquerain', 'Bug', 'Flying', FALSE, FALSE, 2),
(285, 'Shroomish', 'Grass', NULL, FALSE, FALSE, 1),
(286, 'Breloom', 'Grass', 'Fighting', FALSE, FALSE, 2),
(287, 'Slakoth', 'Normal', NULL, FALSE, FALSE, 1),
(288, 'Vigoroth', 'Normal', NULL, FALSE, FALSE, 2),
(289, 'Slaking', 'Normal', NULL, FALSE, FALSE, 3),
(290, 'Nincada', 'Bug', 'Ground', FALSE, FALSE, 1),
(291, 'Ninjask', 'Bug', 'Flying', FALSE, FALSE, 2),
(292, 'Shedinja', 'Bug', 'Ghost', FALSE, FALSE, 2),
(293, 'Whismur', 'Normal', NULL, FALSE, FALSE, 1),
(294, 'Loudred', 'Normal', NULL, FALSE, FALSE, 2),
(295, 'Exploud', 'Normal', NULL, FALSE, FALSE, 3),
(296, 'Makuhita', 'Fighting', NULL, FALSE, FALSE, 1),
(297, 'Hariyama', 'Fighting', NULL, FALSE, FALSE, 2),
(298, 'Azurill', 'Normal', 'Fairy', FALSE, FALSE, 1),
(299, 'Nosepass', 'Rock', NULL, FALSE, FALSE, 1),
(300, 'Skitty', 'Normal', NULL, FALSE, FALSE, 1),
(301, 'Delcatty', 'Normal', NULL, FALSE, FALSE, 2),
(302, 'Sableye', 'Dark', 'Ghost', FALSE, FALSE, 1),
(303, 'Mawile', 'Steel', 'Fairy', FALSE, FALSE, 1),
(304, 'Aron', 'Steel', 'Rock', FALSE, FALSE, 1),
(305, 'Lairon', 'Steel', 'Rock', FALSE, FALSE, 2),
(306, 'Aggron', 'Steel', 'Rock', FALSE, FALSE, 3),
(307, 'Meditite', 'Fighting', 'Psychic', FALSE, FALSE, 1),
(308, 'Medicham', 'Fighting', 'Psychic', FALSE, FALSE, 2),
(309, 'Electrike', 'Electric', NULL, FALSE, FALSE, 1),
(310, 'Manectric', 'Electric', NULL, FALSE, FALSE, 2),
(311, 'Plusle', 'Electric', NULL, FALSE, FALSE, 1),
(312, 'Minun', 'Electric', NULL, FALSE, FALSE, 1),
(313, 'Volbeat', 'Bug', NULL, FALSE, FALSE, 1),
(314, 'Illumise', 'Bug', NULL, FALSE, FALSE, 1),
(315, 'Roselia', 'Grass', 'Poison', FALSE, FALSE, 1),
(316, 'Gulpin', 'Poison', NULL, FALSE, FALSE, 1),
(317, 'Swalot', 'Poison', NULL, FALSE, FALSE, 2),
(318, 'Carvanha', 'Water', 'Dark', FALSE, FALSE, 1),
(319, 'Sharpedo', 'Water', 'Dark', FALSE, FALSE, 2),
(320, 'Wailmer', 'Water', NULL, FALSE, FALSE, 1),
(321, 'Wailord', 'Water', NULL, FALSE, FALSE, 2),
(322, 'Numel', 'Fire', 'Ground', FALSE, FALSE, 1),
(323, 'Camerupt', 'Fire', 'Ground', FALSE, FALSE, 2),
(324, 'Torkoal', 'Fire', NULL, FALSE, FALSE, 1),
(325, 'Spoink', 'Psychic', NULL, FALSE, FALSE, 1),
(326, 'Grumpig', 'Psychic', NULL, FALSE, FALSE, 2),
(327, 'Spinda', 'Normal', NULL, FALSE, FALSE, 1),
(328, 'Trapinch', 'Ground', NULL, FALSE, FALSE, 1),
(329, 'Vibrava', 'Ground', 'Dragon', FALSE, FALSE, 2),
(330, 'Flygon', 'Ground', 'Dragon', FALSE, FALSE, 3),
(331, 'Cacnea', 'Grass', NULL, FALSE, FALSE, 1),
(332, 'Cacturne', 'Grass', 'Dark', FALSE, FALSE, 2),
(333, 'Swablu', 'Normal', 'Flying', FALSE, FALSE, 1),
(334, 'Altaria', 'Dragon', 'Flying', FALSE, FALSE, 2),
(335, 'Zangoose', 'Normal', NULL, FALSE, FALSE, 1),
(336, 'Seviper', 'Poison', NULL, FALSE, FALSE, 1),
(337, 'Lunatone', 'Rock', 'Psychic', FALSE, FALSE, 1),
(338, 'Solrock', 'Rock', 'Psychic', FALSE, FALSE, 1),
(339, 'Barboach', 'Water', 'Ground', FALSE, FALSE, 1),
(340, 'Whiscash', 'Water', 'Ground', FALSE, FALSE, 2),
(341, 'Corphish', 'Water', NULL, FALSE, FALSE, 1),
(342, 'Crawdaunt', 'Water', 'Dark', FALSE, FALSE, 2),
(343, 'Baltoy', 'Ground', 'Psychic', FALSE, FALSE, 1),
(344, 'Claydol', 'Ground', 'Psychic', FALSE, FALSE, 2),
(345, 'Lileep', 'Rock', 'Grass', FALSE, FALSE, 1),
(346, 'Cradily', 'Rock', 'Grass', FALSE, FALSE, 2),
(347, 'Anorith', 'Rock', 'Bug', FALSE, FALSE, 1),
(348, 'Armaldo', 'Rock', 'Bug', FALSE, FALSE, 2),
(349, 'Feebas', 'Water', NULL, FALSE, FALSE, 1),
(350, 'Milotic', 'Water', NULL, FALSE, FALSE, 2),
(351, 'Castform', 'Normal', NULL, FALSE, FALSE, 1),
(352, 'Kecleon', 'Normal', NULL, FALSE, FALSE, 1),
(353, 'Shuppet', 'Ghost', NULL, FALSE, FALSE, 1),
(354, 'Banette', 'Ghost', NULL, FALSE, FALSE, 2),
(355, 'Duskull', 'Ghost', NULL, FALSE, FALSE, 1),
(356, 'Dusclops', 'Ghost', NULL, FALSE, FALSE, 2),
(357, 'Tropius', 'Grass', 'Flying', FALSE, FALSE, 1),
(358, 'Chimecho', 'Psychic', NULL, FALSE, FALSE, 1),
(359, 'Absol', 'Dark', NULL, FALSE, FALSE, 1),
(360, 'Wynaut', 'Psychic', NULL, FALSE, FALSE, 1),
(361, 'Snorunt', 'Ice', NULL, FALSE, FALSE, 1),
(362, 'Glalie', 'Ice', NULL, FALSE, FALSE, 2),
(363, 'Spheal', 'Ice', 'Water', FALSE, FALSE, 1),
(364, 'Sealeo', 'Ice', 'Water', FALSE, FALSE, 2),
(365, 'Walrein', 'Ice', 'Water', FALSE, FALSE, 3),
(366, 'Clamperl', 'Water', NULL, FALSE, FALSE, 1),
(367, 'Huntail', 'Water', NULL, FALSE, FALSE, 2),
(368, 'Gorebyss', 'Water', NULL, FALSE, FALSE, 2),
(369, 'Relicanth', 'Water', 'Rock', FALSE, FALSE, 1),
(370, 'Luvdisc', 'Water', NULL, FALSE, FALSE, 1),
(371, 'Bagon', 'Dragon', NULL, FALSE, FALSE, 1),
(372, 'Shelgon', 'Dragon', NULL, FALSE, FALSE, 2),
(373, 'Salamence', 'Dragon', 'Flying', FALSE, FALSE, 3),
(374, 'Beldum', 'Steel', 'Psychic', FALSE, FALSE, 1),
(375, 'Metang', 'Steel', 'Psychic', FALSE, FALSE, 2),
(376, 'Metagross', 'Steel', 'Psychic', FALSE, FALSE, 3),
(377, 'Regirock', 'Rock', NULL, FALSE, TRUE, 1),
(378, 'Regice', 'Ice', NULL, FALSE, TRUE, 1),
(379, 'Registeel', 'Steel', NULL, FALSE, TRUE, 1),
(380, 'Latias', 'Dragon', 'Psychic', FALSE, TRUE, 1),
(381, 'Latios', 'Dragon', 'Psychic', FALSE, TRUE, 1),
(382, 'Kyogre', 'Water', NULL, FALSE, TRUE, 1),
(383, 'Groudon', 'Ground', NULL, FALSE, TRUE, 1),
(384, 'Rayquaza', 'Dragon', 'Flying', FALSE, TRUE, 1),
(385, 'Jirachi', 'Steel', 'Psychic', FALSE, TRUE, 1),
(386, 'Deoxys', 'Psychic', NULL, FALSE, TRUE, 1);

-- Insert strategic questions
INSERT INTO questions (question_text, category) VALUES
('É um Pokémon inicial?', 'starter'),
('É um Pokémon lendário?', 'legendary'),
('Tem tipo Fogo?', 'type'),
('Tem tipo Água?', 'type'),
('Tem tipo Grama?', 'type'),
('Tem tipo Elétrico?', 'type'),
('Tem tipo Psíquico?', 'type'),
('Tem tipo Aço?', 'type'),
('Tem tipo Dragão?', 'type'),
('Tem tipo Fantasma?', 'type'),
('Tem tipo Sombrio?', 'type'),
('Tem tipo Gelo?', 'type'),
('Tem tipo Lutador?', 'type'),
('Tem tipo Inseto?', 'type'),
('Tem tipo Voador?', 'type'),
('Tem tipo Venenoso?', 'type'),
('Tem tipo Terrestre?', 'type'),
('Tem tipo Pedra?', 'type'),
('Tem tipo Normal?', 'type'),
('Tem tipo Fada?', 'type'),
('É a evolução final?', 'evolution'),
('Evolui para outro Pokémon?', 'evolution'),
('É uma primeira evolução?', 'evolution');

-- Generate answers for all Pokémon
INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 1, CASE WHEN p.is_starter THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 2, CASE WHEN p.is_legendary THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 3, CASE WHEN p.type1 = 'Fire' OR p.type2 = 'Fire' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 4, CASE WHEN p.type1 = 'Water' OR p.type2 = 'Water' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 5, CASE WHEN p.type1 = 'Grass' OR p.type2 = 'Grass' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 6, CASE WHEN p.type1 = 'Electric' OR p.type2 = 'Electric' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 7, CASE WHEN p.type1 = 'Psychic' OR p.type2 = 'Psychic' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 8, CASE WHEN p.type1 = 'Steel' OR p.type2 = 'Steel' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 9, CASE WHEN p.type1 = 'Dragon' OR p.type2 = 'Dragon' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 10, CASE WHEN p.type1 = 'Ghost' OR p.type2 = 'Ghost' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 11, CASE WHEN p.type1 = 'Dark' OR p.type2 = 'Dark' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 12, CASE WHEN p.type1 = 'Ice' OR p.type2 = 'Ice' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 13, CASE WHEN p.type1 = 'Fighting' OR p.type2 = 'Fighting' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 14, CASE WHEN p.type1 = 'Bug' OR p.type2 = 'Bug' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 15, CASE WHEN p.type1 = 'Flying' OR p.type2 = 'Flying' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 16, CASE WHEN p.type1 = 'Poison' OR p.type2 = 'Poison' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 17, CASE WHEN p.type1 = 'Ground' OR p.type2 = 'Ground' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 18, CASE WHEN p.type1 = 'Rock' OR p.type2 = 'Rock' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 19, CASE WHEN p.type1 = 'Normal' OR p.type2 = 'Normal' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 20, CASE WHEN p.type1 = 'Fairy' OR p.type2 = 'Fairy' THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 21, CASE WHEN p.evolution_stage = 3 OR (p.evolution_stage = 2 AND p.id NOT IN (253,256,259,266,268,271,274,281,284,288,291,294,305,329,372,375)) OR (p.evolution_stage = 1 AND p.id NOT IN (SELECT DISTINCT p2.id FROM pokemon p2 WHERE EXISTS (SELECT 1 FROM pokemon p3 WHERE p3.evolution_stage > p2.evolution_stage AND SUBSTRING(p3.name, 1, 3) = SUBSTRING(p2.name, 1, 3)))) THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 22, CASE WHEN p.evolution_stage < 3 AND p.id IN (252,253,255,256,258,259,261,263,265,266,268,270,271,273,274,276,278,280,281,283,285,287,288,290,293,294,296,298,304,305,307,309,316,318,320,322,325,328,329,331,333,339,341,343,345,347,349,353,355,361,363,364,366,371,372,374,375) THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 23, CASE WHEN p.evolution_stage = 1 THEN 'yes' ELSE 'no' END FROM pokemon p;
