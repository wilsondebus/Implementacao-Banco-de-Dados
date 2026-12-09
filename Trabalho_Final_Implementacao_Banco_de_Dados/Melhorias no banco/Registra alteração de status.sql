USE museutrezemaio2;

-- Verifica a distribuição dos status
SELECT status, COUNT(*) AS quantidade
FROM item_acervo
GROUP BY status;

-- Seleciona um item ativo para o teste
SELECT id_item_acervo, titulo, status
FROM item_acervo
WHERE status = 'Ativo'
ORDER BY id_item_acervo
LIMIT 1;

START TRANSACTION;

-- Seleciona um item ativo
SET @id_item = (
    SELECT id_item_acervo
    FROM item_acervo
    WHERE status = 'Ativo'
    ORDER BY id_item_acervo
    LIMIT 1
);

-- Situação anterior
SELECT id_item_acervo, titulo, status
FROM item_acervo
WHERE id_item_acervo = @id_item;

-- Altera o status
UPDATE item_acervo
SET status = 'Restauração'
WHERE id_item_acervo = @id_item;

-- Situação posterior
SELECT id_item_acervo, titulo, status
FROM item_acervo
WHERE id_item_acervo = @id_item;

-- Desfaz a alteração
ROLLBACK;

CREATE TABLE auditoria_acervo (
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    id_item_acervo INT NOT NULL,
    status_anterior VARCHAR(255) NOT NULL,
    status_novo VARCHAR(255) NOT NULL,
    data_alteracao DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP,
    usuario_responsavel VARCHAR(255) NOT NULL
) ENGINE = InnoDB;

DELIMITER $$

CREATE TRIGGER trg_auditoria_acervo
AFTER UPDATE ON item_acervo
FOR EACH ROW
BEGIN

    IF OLD.status <> NEW.status THEN

        INSERT INTO auditoria_acervo (
            id_item_acervo,
            status_anterior,
            status_novo,
            usuario_responsavel
        )
        VALUES (
            NEW.id_item_acervo,
            OLD.status,
            NEW.status,
            USER()
        );

    END IF;

END$$

DELIMITER ;

START TRANSACTION;

SET @id_item = (
    SELECT id_item_acervo
    FROM item_acervo
    WHERE status = 'Ativo'
    ORDER BY id_item_acervo
    LIMIT 1
);

UPDATE item_acervo
SET status = 'Restauração'
WHERE id_item_acervo = @id_item;

SELECT *
FROM auditoria_acervo
WHERE id_item_acervo = @id_item;

ROLLBACK;

START TRANSACTION;

-- Verifica a quantidade de registros antes
SELECT COUNT(*) AS quantidade_antes
FROM auditoria_acervo;

-- Atualiza o item sem modificar seu status
UPDATE item_acervo
SET status = status
WHERE id_item_acervo = 1;

-- Verifica a quantidade de registros depois
SELECT COUNT(*) AS quantidade_depois
FROM auditoria_acervo;

ROLLBACK;

