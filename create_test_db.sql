CREATE TABLE pokemon (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    type1 TEXT NOT NULL,
    type2 TEXT,
    generation INTEGER DEFAULT 3,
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

-- Insert sample Pokémon for testing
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
(380, 'Latias', 'Dragon', 'Psychic', 0, 1, 1),
(381, 'Latios', 'Dragon', 'Psychic', 0, 1, 1);

-- Insert test questions
INSERT INTO questions (question_text, category) VALUES
('É um Pokémon inicial?', 'starter'),
('É um Pokémon lendário?', 'legendary'),
('Tem tipo Fogo?', 'type'),
('Tem tipo Água?', 'type'),
('Tem tipo Grama?', 'type'),
('Tem tipo Psíquico?', 'type'),
('Tem tipo Dragão?', 'type'),
('É a evolução final?', 'evolution');

-- Insert answers
INSERT INTO pokemon_answers (pokemon_id, question_id, answer) VALUES
-- Treecko line
(252, 1, 'yes'), (252, 2, 'no'), (252, 3, 'no'), (252, 4, 'no'), (252, 5, 'yes'), (252, 6, 'no'), (252, 7, 'no'), (252, 8, 'no'),
(253, 1, 'no'), (253, 2, 'no'), (253, 3, 'no'), (253, 4, 'no'), (253, 5, 'yes'), (253, 6, 'no'), (253, 7, 'no'), (253, 8, 'no'),
(254, 1, 'no'), (254, 2, 'no'), (254, 3, 'no'), (254, 4, 'no'), (254, 5, 'yes'), (254, 6, 'no'), (254, 7, 'no'), (254, 8, 'yes'),
-- Torchic line
(255, 1, 'yes'), (255, 2, 'no'), (255, 3, 'yes'), (255, 4, 'no'), (255, 5, 'no'), (255, 6, 'no'), (255, 7, 'no'), (255, 8, 'no'),
(256, 1, 'no'), (256, 2, 'no'), (256, 3, 'yes'), (256, 4, 'no'), (256, 5, 'no'), (256, 6, 'no'), (256, 7, 'no'), (256, 8, 'no'),
(257, 1, 'no'), (257, 2, 'no'), (257, 3, 'yes'), (257, 4, 'no'), (257, 5, 'no'), (257, 6, 'no'), (257, 7, 'no'), (257, 8, 'yes'),
-- Mudkip line
(258, 1, 'yes'), (258, 2, 'no'), (258, 3, 'no'), (258, 4, 'yes'), (258, 5, 'no'), (258, 6, 'no'), (258, 7, 'no'), (258, 8, 'no'),
(259, 1, 'no'), (259, 2, 'no'), (259, 3, 'no'), (259, 4, 'yes'), (259, 5, 'no'), (259, 6, 'no'), (259, 7, 'no'), (259, 8, 'no'),
(260, 1, 'no'), (260, 2, 'no'), (260, 3, 'no'), (260, 4, 'yes'), (260, 5, 'no'), (260, 6, 'no'), (260, 7, 'no'), (260, 8, 'yes'),
-- Legendaries
(380, 1, 'no'), (380, 2, 'yes'), (380, 3, 'no'), (380, 4, 'no'), (380, 5, 'no'), (380, 6, 'yes'), (380, 7, 'yes'), (380, 8, 'yes'),
(381, 1, 'no'), (381, 2, 'yes'), (381, 3, 'no'), (381, 4, 'no'), (381, 5, 'no'), (381, 6, 'yes'), (381, 7, 'yes'), (381, 8, 'yes');
