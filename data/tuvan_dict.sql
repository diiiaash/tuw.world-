-- 1. Таблица словаря
CREATE TABLE words (
    id INTEGER PRIMARY KEY,
    word TEXT NOT NULL,
    definition TEXT,
    explanation TEXT,
    audio_file TEXT
);

-- Вставь сюда данные из твоего файла (пример ниже, добавь остальные по аналогии)
INSERT INTO words (word, definition, explanation, audio_file) VALUES
('Аң', 'зверь / араатан аң-хищный зверь / аң изи-звериный след.', 'Тайгада аңнар халчып турар - В тайге бегают звери.', '../media/гс1.mp3'),
('Аазадаш', 'бичии када ажыттына хона бээр – приоткрываться ненадолго.', 'Өгнүң эжии аазадаш кылынды.', '../media/гс2.mp3'),
('Аазакчы', 'кандыг-бир чүвени бээр азы кылыр бооп аазаан кижи – тот, кто обещает или обещал.', 'Ыяш чарып бээр болган аазакчым үнгеш, чиде берди…', '../media/гс3.mp3');
-- ... здесь добавь остальные INSERT INTO words ...

-- 2. Таблица викторины (перевод)
CREATE TABLE quiz_translation (
    id INTEGER PRIMARY KEY,
    question TEXT NOT NULL,
    answer_correct TEXT NOT NULL,
    answer_wrong TEXT NOT NULL
);

INSERT INTO quiz_translation (question, answer_correct, answer_wrong) VALUES
('А вы знаете, как правильно переводится слово ОВАЛААР?', 'сваливать грудой', 'ссылать в село'),
('А вы знаете, как правильно переводится слово ИВИ?', 'олень', 'бык');
-- ... добавь остальные вопросы ...

-- 3. Таблица викторины (картинки)
CREATE TABLE quiz_picture (
    id INTEGER PRIMARY KEY,
    question TEXT NOT NULL,
    image1 TEXT,
    image2 TEXT,
    image3 TEXT,
    answer TEXT NOT NULL,
    hint TEXT
);

INSERT INTO quiz_picture (question, image1, image2, image3, answer, hint) VALUES
('Что объединяет эти картинки?', '../media/кажаа1.jfif', '../media/кажаа2.jfif', '../media/кажаа3.jfif', 'кажаа', 'Это то, куда загоняют скот');
-- ... добавь остальные вопросы ...