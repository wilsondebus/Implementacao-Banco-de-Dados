USE museutrezemaio2;

SELECT
    i.id_item_acervo,
    i.titulo,
    i.tipo,
    i.idioma,
    i.status,
    i.localizacao_acervo,
    e.nome AS editora,
    COUNT(ex.id_exemplar) AS total_exemplares,
    SUM(CASE WHEN ex.ativo = 1 THEN 1 ELSE 0 END)
        AS exemplares_ativos,
    SUM(CASE WHEN ex.ativo = 0 THEN 1 ELSE 0 END)
        AS exemplares_inativos
FROM item_acervo i
LEFT JOIN editora e
    ON i.id_editora = e.id_editora
LEFT JOIN exemplar ex
    ON i.id_item_acervo = ex.id_acervo
GROUP BY
    i.id_item_acervo,
    i.titulo,
    i.tipo,
    i.idioma,
    i.status,
    i.localizacao_acervo,
    e.nome;
    
    
CREATE VIEW vw_consulta_acervo AS

SELECT
    i.id_item_acervo,
    i.titulo,
    i.tipo,
    i.idioma,
    i.status,
    i.localizacao_acervo,
    e.nome AS editora,
    COUNT(ex.id_exemplar) AS total_exemplares,
    SUM(CASE WHEN ex.ativo = 1 THEN 1 ELSE 0 END)
        AS exemplares_ativos,
    SUM(CASE WHEN ex.ativo = 0 THEN 1 ELSE 0 END)
        AS exemplares_inativos
FROM item_acervo i
LEFT JOIN editora e
    ON i.id_editora = e.id_editora
LEFT JOIN exemplar ex
    ON i.id_item_acervo = ex.id_acervo
GROUP BY
    i.id_item_acervo,
    i.titulo,
    i.tipo,
    i.idioma,
    i.status,
    i.localizacao_acervo,
    e.nome;
    
    SELECT * FROM vw_consulta_acervo;