-- Script de consulta para contas a receber não pagas
-- VIEW que retorna contas com Situacao = 1 (Conta registrada)

USE Loja;

-- Criação da VIEW para contas não pagas
CREATE OR REPLACE VIEW vw_ContasNaoPagas AS
SELECT 
    cr.ID AS 'ID da conta a receber',
    c.Nome AS 'Nome do Cliente',
    c.CPF AS 'CPF do Cliente',
    cr.DataVencimento AS 'Data de vencimento da conta',
    cr.Valor AS 'Valor da conta',
    CASE 
        WHEN cr.DataVencimento < CURDATE() THEN 'Vencida'
        WHEN cr.DataVencimento = CURDATE() THEN 'Vence Hoje'
        ELSE 'A Vencer'
    END AS 'Status',
    DATEDIFF(CURDATE(), cr.DataVencimento) AS 'Dias de atraso'
FROM 
    ContaReceber cr
    INNER JOIN Cliente c ON cr.Cliente_ID = c.ID
WHERE 
    cr.Situacao = '1'
ORDER BY 
    cr.DataVencimento ASC;

-- Consulta usando a VIEW criada
SELECT * FROM vw_ContasNaoPagas;

-- Consulta adicional: Total de contas não pagas por cliente
SELECT 
    c.Nome AS 'Cliente',
    c.CPF,
    COUNT(cr.ID) AS 'Quantidade de contas',
    SUM(cr.Valor) AS 'Valor total',
    MIN(cr.DataVencimento) AS 'Vencimento mais próximo'
FROM 
    ContaReceber cr
    INNER JOIN Cliente c ON cr.Cliente_ID = c.ID
WHERE 
    cr.Situacao = '1'
GROUP BY 
    c.ID, c.Nome, c.CPF
ORDER BY 
    SUM(cr.Valor) DESC;
