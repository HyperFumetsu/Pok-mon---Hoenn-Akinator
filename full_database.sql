DROP TABLE IF EXISTS pokemon_answers;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS pokemon;

CREATE TABLE pokemon (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    type1 TEXT NOT NULL,
    type2 TEXT,
    is_starter INTEGER DEFAULT 0,
    is_legendary INTEGER DEFAULT 0,
    evolution_stage INTEGER DEFAULT 1
);

CREATE TABLE questions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    question_text TEXT NOT NULL,
    category TEXT NOT NULL
);

CREATE TABLE pokemon_answers (
    pokemon_id INTEGER,
    question_id INTEGER,
    answer TEXT NOT NULL CHECK(answer IN ('yes', 'no')),
    PRIMARY KEY (pokemon_id, question_id),
    FOREIGN KEY (pokemon_id) REFERENCES pokemon(id),
    FOREIGN KEY (question_id) REFERENCES questions(id)
);

-- All 135 3rd generation Pokémon
INSERT INTO pokemon (id, name, type1, type2, is_starter, is_legendary, evolution_stage) VALUES
(252, 'Treecko', 'Grass', NULL, 1, 0, 1),
(253, 'Grovyle', 'Grass', NULL, 0, 0, 2),
(254, 'Sceptile', 'Grass', NULL, 0, 0, 3),
(255, 'Torchic', 'Fire', NULL, 1, 0, 1),
(256, 'Combusken', 'Fire', 'Fighting', 0, 0, 2),
(257, 'Blaziken', 'Fire', 'Fighting', 0, 0, 3),
(258, 'Mudkip', 'Water', NULL, 1, 0, 1),
(259, 'Marshtomp', 'Water', 'Ground', 0, 0, 2),
(260, 'Swampert', 'Water', 'Ground', 0, 0, 3),
(261, 'Poochyena', 'Dark', NULL, 0, 0, 1),
(262, 'Mightyena', 'Dark', NULL, 0, 0, 2),
(263, 'Zigzagoon', 'Normal', NULL, 0, 0, 1),
(264, 'Linoone', 'Normal', NULL, 0, 0, 2),
(265, 'Wurmple', 'Bug', NULL, 0, 0, 1),
(266, 'Silcoon', 'Bug', NULL, 0, 0, 2),
(267, 'Beautifly', 'Bug', 'Flying', 0, 0, 3),
(268, 'Cascoon', 'Bug', NULL, 0, 0, 2),
(269, 'Dustox', 'Bug', 'Poison', 0, 0, 3),
(270, 'Lotad', 'Water', 'Grass', 0, 0, 1),
(271, 'Lombre', 'Water', 'Grass', 0, 0, 2),
(272, 'Ludicolo', 'Water', 'Grass', 0, 0, 3),
(273, 'Seedot', 'Grass', NULL, 0, 0, 1),
(274, 'Nuzleaf', 'Grass', 'Dark', 0, 0, 2),
(275, 'Shiftry', 'Grass', 'Dark', 0, 0, 3),
(276, 'Taillow', 'Normal', 'Flying', 0, 0, 1),
(277, 'Swellow', 'Normal', 'Flying', 0, 0, 2),
(278, 'Wingull', 'Water', 'Flying', 0, 0, 1),
(279, 'Pelipper', 'Water', 'Flying', 0, 0, 2),
(280, 'Ralts', 'Psychic', 'Fairy', 0, 0, 1),
(281, 'Kirlia', 'Psychic', 'Fairy', 0, 0, 2),
(282, 'Gardevoir', 'Psychic', 'Fairy', 0, 0, 3),
(283, 'Surskit', 'Bug', 'Water', 0, 0, 1),
(284, 'Masquerain', 'Bug', 'Flying', 0, 0, 2),
(285, 'Shroomish', 'Grass', NULL, 0, 0, 1),
(286, 'Breloom', 'Grass', 'Fighting', 0, 0, 2),
(287, 'Slakoth', 'Normal', NULL, 0, 0, 1),
(288, 'Vigoroth', 'Normal', NULL, 0, 0, 2),
(289, 'Slaking', 'Normal', NULL, 0, 0, 3),
(290, 'Nincada', 'Bug', 'Ground', 0, 0, 1),
(291, 'Ninjask', 'Bug', 'Flying', 0, 0, 2),
(292, 'Shedinja', 'Bug', 'Ghost', 0, 0, 2),
(293, 'Whismur', 'Normal', NULL, 0, 0, 1),
(294, 'Loudred', 'Normal', NULL, 0, 0, 2),
(295, 'Exploud', 'Normal', NULL, 0, 0, 3),
(296, 'Makuhita', 'Fighting', NULL, 0, 0, 1),
(297, 'Hariyama', 'Fighting', NULL, 0, 0, 2),
(298, 'Azurill', 'Normal', 'Fairy', 0, 0, 1),
(299, 'Nosepass', 'Rock', NULL, 0, 0, 1),
(300, 'Skitty', 'Normal', NULL, 0, 0, 1),
(301, 'Delcatty', 'Normal', NULL, 0, 0, 2),
(302, 'Sableye', 'Dark', 'Ghost', 0, 0, 1),
(303, 'Mawile', 'Steel', 'Fairy', 0, 0, 1),
(304, 'Aron', 'Steel', 'Rock', 0, 0, 1),
(305, 'Lairon', 'Steel', 'Rock', 0, 0, 2),
(306, 'Aggron', 'Steel', 'Rock', 0, 0, 3),
(307, 'Meditite', 'Fighting', 'Psychic', 0, 0, 1),
(308, 'Medicham', 'Fighting', 'Psychic', 0, 0, 2),
(309, 'Electrike', 'Electric', NULL, 0, 0, 1),
(310, 'Manectric', 'Electric', NULL, 0, 0, 2),
(311, 'Plusle', 'Electric', NULL, 0, 0, 1),
(312, 'Minun', 'Electric', NULL, 0, 0, 1),
(313, 'Volbeat', 'Bug', NULL, 0, 0, 1),
(314, 'Illumise', 'Bug', NULL, 0, 0, 1),
(315, 'Roselia', 'Grass', 'Poison', 0, 0, 1),
(316, 'Gulpin', 'Poison', NULL, 0, 0, 1),
(317, 'Swalot', 'Poison', NULL, 0, 0, 2),
(318, 'Carvanha', 'Water', 'Dark', 0, 0, 1),
(319, 'Sharpedo', 'Water', 'Dark', 0, 0, 2),
(320, 'Wailmer', 'Water', NULL, 0, 0, 1),
(321, 'Wailord', 'Water', NULL, 0, 0, 2),
(322, 'Numel', 'Fire', 'Ground', 0, 0, 1),
(323, 'Camerupt', 'Fire', 'Ground', 0, 0, 2),
(324, 'Torkoal', 'Fire', NULL, 0, 0, 1),
(325, 'Spoink', 'Psychic', NULL, 0, 0, 1),
(326, 'Grumpig', 'Psychic', NULL, 0, 0, 2),
(327, 'Spinda', 'Normal', NULL, 0, 0, 1),
(328, 'Trapinch', 'Ground', NULL, 0, 0, 1),
(329, 'Vibrava', 'Ground', 'Dragon', 0, 0, 2),
(330, 'Flygon', 'Ground', 'Dragon', 0, 0, 3),
(331, 'Cacnea', 'Grass', NULL, 0, 0, 1),
(332, 'Cacturne', 'Grass', 'Dark', 0, 0, 2),
(333, 'Swablu', 'Normal', 'Flying', 0, 0, 1),
(334, 'Altaria', 'Dragon', 'Flying', 0, 0, 2),
(335, 'Zangoose', 'Normal', NULL, 0, 0, 1),
(336, 'Seviper', 'Poison', NULL, 0, 0, 1),
(337, 'Lunatone', 'Rock', 'Psychic', 0, 0, 1),
(338, 'Solrock', 'Rock', 'Psychic', 0, 0, 1),
(339, 'Barboach', 'Water', 'Ground', 0, 0, 1),
(340, 'Whiscash', 'Water', 'Ground', 0, 0, 2),
(341, 'Corphish', 'Water', NULL, 0, 0, 1),
(342, 'Crawdaunt', 'Water', 'Dark', 0, 0, 2),
(343, 'Baltoy', 'Ground', 'Psychic', 0, 0, 1),
(344, 'Claydol', 'Ground', 'Psychic', 0, 0, 2),
(345, 'Lileep', 'Rock', 'Grass', 0, 0, 1),
(346, 'Cradily', 'Rock', 'Grass', 0, 0, 2),
(347, 'Anorith', 'Rock', 'Bug', 0, 0, 1),
(348, 'Armaldo', 'Rock', 'Bug', 0, 0, 2),
(349, 'Feebas', 'Water', NULL, 0, 0, 1),
(350, 'Milotic', 'Water', NULL, 0, 0, 2),
(351, 'Castform', 'Normal', NULL, 0, 0, 1),
(352, 'Kecleon', 'Normal', NULL, 0, 0, 1),
(353, 'Shuppet', 'Ghost', NULL, 0, 0, 1),
(354, 'Banette', 'Ghost', NULL, 0, 0, 2),
(355, 'Duskull', 'Ghost', NULL, 0, 0, 1),
(356, 'Dusclops', 'Ghost', NULL, 0, 0, 2),
(357, 'Tropius', 'Grass', 'Flying', 0, 0, 1),
(358, 'Chimecho', 'Psychic', NULL, 0, 0, 1),
(359, 'Absol', 'Dark', NULL, 0, 0, 1),
(360, 'Wynaut', 'Psychic', NULL, 0, 0, 1),
(361, 'Snorunt', 'Ice', NULL, 0, 0, 1),
(362, 'Glalie', 'Ice', NULL, 0, 0, 2),
(363, 'Spheal', 'Ice', 'Water', 0, 0, 1),
(364, 'Sealeo', 'Ice', 'Water', 0, 0, 2),
(365, 'Walrein', 'Ice', 'Water', 0, 0, 3),
(366, 'Clamperl', 'Water', NULL, 0, 0, 1),
(367, 'Huntail', 'Water', NULL, 0, 0, 2),
(368, 'Gorebyss', 'Water', NULL, 0, 0, 2),
(369, 'Relicanth', 'Water', 'Rock', 0, 0, 1),
(370, 'Luvdisc', 'Water', NULL, 0, 0, 1),
(371, 'Bagon', 'Dragon', NULL, 0, 0, 1),
(372, 'Shelgon', 'Dragon', NULL, 0, 0, 2),
(373, 'Salamence', 'Dragon', 'Flying', 0, 0, 3),
(374, 'Beldum', 'Steel', 'Psychic', 0, 0, 1),
(375, 'Metang', 'Steel', 'Psychic', 0, 0, 2),
(376, 'Metagross', 'Steel', 'Psychic', 0, 0, 3),
(377, 'Regirock', 'Rock', NULL, 0, 1, 1),
(378, 'Regice', 'Ice', NULL, 0, 1, 1),
(379, 'Registeel', 'Steel', NULL, 0, 1, 1),
(380, 'Latias', 'Dragon', 'Psychic', 0, 1, 1),
(381, 'Latios', 'Dragon', 'Psychic', 0, 1, 1),
(382, 'Kyogre', 'Water', NULL, 0, 1, 1),
(383, 'Groudon', 'Ground', NULL, 0, 1, 1),
(384, 'Rayquaza', 'Dragon', 'Flying', 0, 1, 1),
(385, 'Jirachi', 'Steel', 'Psychic', 0, 1, 1),
(386, 'Deoxys', 'Psychic', NULL, 0, 1, 1);

-- Strategic questions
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
('Pode evoluir?', 'evolution'),
('É uma primeira evolução?', 'evolution');

-- Generate all answers automatically
INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 1, CASE WHEN p.is_starter = 1 THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 2, CASE WHEN p.is_legendary = 1 THEN 'yes' ELSE 'no' END FROM pokemon p;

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
SELECT p.id, 21, CASE WHEN p.evolution_stage = 3 OR (p.evolution_stage = 2 AND p.id IN (262,264,267,269,272,275,277,279,282,284,286,289,291,292,295,297,301,308,310,317,319,321,323,326,330,332,334,340,342,344,346,348,350,354,356,362,365,367,368,373,376)) OR (p.evolution_stage = 1 AND p.id IN (298,299,302,303,311,312,313,314,315,324,327,335,336,337,338,351,352,357,358,359,360,369,370,377,378,379,380,381,382,383,384,385,386)) THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 22, CASE WHEN p.evolution_stage < 3 AND p.id NOT IN (298,299,302,303,311,312,313,314,315,324,327,335,336,337,338,351,352,357,358,359,360,369,370,377,378,379,380,381,382,383,384,385,386,262,264,267,269,272,275,277,279,282,284,286,289,291,292,295,297,301,308,310,317,319,321,323,326,330,332,334,340,342,344,346,348,350,354,356,362,365,367,368,373,376) THEN 'yes' ELSE 'no' END FROM pokemon p;

INSERT INTO pokemon_answers (pokemon_id, question_id, answer)
SELECT p.id, 23, CASE WHEN p.evolution_stage = 1 THEN 'yes' ELSE 'no' END FROM pokemon p;
