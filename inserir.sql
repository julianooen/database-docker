-- Script de inserção de dados para o banco Loja
-- Inserindo pelo menos 3 registros por tabela

USE Loja;

-- Inserção de dados na tabela Estado
INSERT INTO Estado (Nome, UF) VALUES
('São Paulo', 'SP'),
('Rio de Janeiro', 'RJ'),
('Minas Gerais', 'MG'),
('Paraná', 'PR');

-- Inserção de dados na tabela Municipio
INSERT INTO Municipio (Estado_ID, Nome, CodigoIBGE) VALUES
(1, 'São Paulo', 3550308),
(1, 'Campinas', 3509502),
(1, 'Santos', 3548500),
(2, 'Rio de Janeiro', 3304557),
(2, 'Niterói', 3303302),
(3, 'Belo Horizonte', 3106200),
(4, 'Curitiba', 4106902);

-- Inserção de dados na tabela Cliente
INSERT INTO Cliente (Nome, CPF, Celular, EndLogradouro, EndNumero, EndMunicipio, EndCEP, Municipio_ID) VALUES
('João Silva Santos', '12345678901', '99887766', 'Rua das Flores', '100', 1, '01234567', 1),
('Maria Oliveira Costa', '23456789012', '98776655', 'Avenida Paulista', '1500', 1, '01311000', 1),
('Carlos Eduardo Lima', '34567890123', '97665544', 'Rua Barão de Jaguara', '250', 2, '13015000', 2),
('Ana Paula Ferreira', '45678901234', '96554433', 'Rua XV de Novembro', '300', 7, '80020000', 7),
('Pedro Henrique Souza', '56789012345', '95443322', 'Avenida Atlântica', '2000', 4, '22021000', 4);

-- Inserção de dados na tabela ContaReceber
INSERT INTO ContaReceber (Cliente_ID, FaturaVenda, DataConta, DataVencimento, Valor, Situacao) VALUES
-- Contas registradas (não pagas - Situacao = 1)
(1, 1001, '2025-11-01', '2025-12-01', 1500.00, '1'),
(2, 1002, '2025-11-05', '2025-12-05', 2300.50, '1'),
(3, 1003, '2025-11-10', '2025-12-10', 980.75, '1'),
(4, 1004, '2025-11-15', '2025-12-15', 3200.00, '1'),

-- Contas canceladas (Situacao = 2)
(1, 1005, '2025-10-01', '2025-11-01', 500.00, '2'),
(5, 1006, '2025-10-10', '2025-11-10', 750.25, '2'),

-- Contas pagas (Situacao = 3)
(2, 1007, '2025-09-01', '2025-10-01', 1200.00, '3'),
(3, 1008, '2025-09-15', '2025-10-15', 890.50, '3'),
(4, 1009, '2025-09-20', '2025-10-20', 1650.00, '3'),
(5, 1010, '2025-10-05', '2025-11-05', 2100.75, '3');
