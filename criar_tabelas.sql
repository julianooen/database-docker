-- Criação do banco de dados Loja
-- Modelo físico baseado no DER fornecido

USE Loja;

-- Tabela Estado
CREATE TABLE Estado (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    UF CHAR(2) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela Municipio
CREATE TABLE Municipio (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Estado_ID INT NOT NULL,
    Nome VARCHAR(80) NOT NULL,
    CodigoIBGE INT NOT NULL,
    CONSTRAINT FK_Municipio_Estado FOREIGN KEY (Estado_ID) REFERENCES Estado(ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela Cliente
CREATE TABLE Cliente (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(80) NOT NULL,
    CPF CHAR(11) NOT NULL UNIQUE,
    Celular CHAR(8) NOT NULL,
    EndLogradouro VARCHAR(100) NOT NULL,
    EndNumero VARCHAR(10) NOT NULL,
    EndMunicipio INT NOT NULL,
    EndCEP CHAR(8) NOT NULL,
    Municipio_ID INT NOT NULL,
    CONSTRAINT FK_Cliente_Municipio FOREIGN KEY (Municipio_ID) REFERENCES Municipio(ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela ContaReceber
CREATE TABLE ContaReceber (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Cliente_ID INT NOT NULL,
    FaturaVenda INT NOT NULL,
    DataConta DATE NOT NULL,
    DataVencimento DATE NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    Situacao ENUM('1', '2', '3') NOT NULL COMMENT '1 = Conta registrada, 2 = Conta cancelada, 3 = Conta paga',
    CONSTRAINT FK_ContaReceber_Cliente FOREIGN KEY (Cliente_ID) REFERENCES Cliente(ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Índices adicionais para melhorar performance
CREATE INDEX idx_cliente_municipio ON Cliente(Municipio_ID);
CREATE INDEX idx_municipio_estado ON Municipio(Estado_ID);
CREATE INDEX idx_contareceber_cliente ON ContaReceber(Cliente_ID);
CREATE INDEX idx_contareceber_situacao ON ContaReceber(Situacao);
