SELECT 
    T.ID_Trabalho AS ID,
    T.Titulo,
    -- A função GROUP_CONCAT é específica do MySQL e concatena os nomes.
    -- O ORDER BY dentro dela garante que Orientadores (maior Tipo_Participacao) 
    -- apareçam antes dos Autores.
    GROUP_CONCAT(
        P.Nome_Pessoa
        ORDER BY TP.Tipo_Participacao DESC, P.Nome_Pessoa ASC
        SEPARATOR ', '
    ) AS 'Autores e Orientadores',
    S.Nome_Sessao
FROM Trabalhos T
JOIN Sessoes S 
    ON T.ID_Sessao = S.ID_Sessao
JOIN Trabalho_Pessoa TP 
    ON T.ID_Trabalho = TP.ID_Trabalho
JOIN Pessoas P 
    ON TP.ID_Pessoa = P.ID_Pessoa
WHERE S.ID_Centro = (
    -- Subconsulta para obter o ID do Centro de Ciências Matemáticas e da Natureza diretamente
    SELECT ID_Centro
    FROM Centros
    WHERE Nome_Centro = 'Centro de Ciências Matemáticas e da Natureza'
)
GROUP BY 
    T.ID_Trabalho, 
    T.Titulo, 
    S.Nome_Sessao
ORDER BY 
    S.Nome_Sessao, 
    T.ID_Trabalho;
