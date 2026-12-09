-- Verifica assuntos duplicados para um mesmo item
SELECT id_item_acervo, id_assunto, COUNT(*) AS quantidade
FROM item_acervo_assunto
GROUP BY id_item_acervo, id_assunto
HAVING COUNT(*) > 1;

-- Verifica colaboradores duplicados para um mesmo item
SELECT id_item_acervo, id_colaborador, COUNT(*) AS quantidade
FROM item_acervo_colaborador
GROUP BY id_item_acervo, id_colaborador
HAVING COUNT(*) > 1;

START TRANSACTION;

-- Seleciona um relacionamento que já existe
SET @id_item = (
    SELECT id_item_acervo
    FROM item_acervo_assunto
    LIMIT 1
);

SET @id_assunto = (
    SELECT id_assunto
    FROM item_acervo_assunto
    WHERE id_item_acervo = @id_item
    LIMIT 1
);

-- Tenta inserir o mesmo relacionamento novamente
INSERT INTO item_acervo_assunto
    (id_item_acervo, id_assunto)
VALUES
    (@id_item, @id_assunto);

-- Verifica a duplicidade
SELECT *
FROM item_acervo_assunto
WHERE id_item_acervo = @id_item
AND id_assunto = @id_assunto;

-- Desfaz a inserção de teste
ROLLBACK;

-- Impede relacionamentos duplicados entre itens e assuntos
ALTER TABLE item_acervo_assunto
ADD CONSTRAINT uq_item_assunto
UNIQUE (id_item_acervo, id_assunto);

-- Impede relacionamentos duplicados entre itens e colaboradores
ALTER TABLE item_acervo_colaborador
ADD CONSTRAINT uq_item_colaborador
UNIQUE (id_item_acervo, id_colaborador);