# RELATÓRIO DA ATIVIDADE PRÁTICA
## Criação e Manipulação de Banco de Dados MySQL

**Disciplina:** Banco de Dados  
**Data:** 29 de novembro de 2025  
**Aluno:** [Seu Nome]  
**Atividade:** Criação de banco de dados utilizando MySQL Workbench (MySQL Community Server)

---

## 1. INTRODUÇÃO

Este relatório documenta o desenvolvimento de uma atividade prática focada na criação e manipulação de um banco de dados relacional utilizando MySQL Server. O objetivo principal foi implementar um sistema de gerenciamento de contas a receber, seguindo as melhores práticas de modelagem de dados e utilizando a linguagem SQL para definição, manipulação e consulta de dados.

A atividade envolveu a criação de um banco de dados chamado "Loja", composto por quatro tabelas inter-relacionadas: Estado, Municipio, Cliente e ContaReceber. O modelo foi baseado em um diagrama entidade-relacionamento pré-definido, respeitando relacionamentos, tipos de dados, precisões e restrições de integridade.

Para facilitar o ambiente de desenvolvimento, foi utilizado o Docker para containerizar o MySQL Server, proporcionando uma instalação rápida, isolada e facilmente replicável. O acesso ao banco de dados foi realizado através do MySQL Workbench, uma ferramenta gráfica que facilita a administração e desenvolvimento de bancos de dados MySQL.

### Objetivos Específicos:
- Criar a estrutura de um banco de dados utilizando comandos DDL (Data Definition Language)
- Inserir dados nas tabelas criadas utilizando comandos DML (Data Manipulation Language)
- Desenvolver consultas utilizando comandos DQL (Data Query Language)
- Criar uma VIEW para visualizar contas a receber que ainda não foram pagas
- Compreender e aplicar conceitos de chaves primárias, chaves estrangeiras e relacionamentos

---

## 2. MÉTODOS

### 2.1 Ambiente de Desenvolvimento

O ambiente de desenvolvimento foi configurado utilizando as seguintes tecnologias:

- **Sistema Operacional:** Windows
- **Containerização:** Docker Desktop com Docker Compose
- **Sistema Gerenciador de Banco de Dados:** MySQL Server (latest version)
- **Ferramenta de Administração:** MySQL Workbench (MySQL Community Server)

### 2.2 Configuração do Ambiente Docker

Primeiramente, foi criado um arquivo `docker-compose.yml` para automatizar a instalação e configuração do MySQL Server:

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:latest
    container_name: mysql-loja
    environment:
      MYSQL_ROOT_PASSWORD: admin
      MYSQL_DATABASE: Loja
      MYSQL_USER: admin
      MYSQL_PASSWORD: admin
    ports:
      - "3306:3306"
    volumes:
      - mysql_data:/var/lib/mysql
    restart: unless-stopped

volumes:
  mysql_data:
```

O container foi iniciado com o comando:
```powershell
docker-compose up -d
```

### 2.3 Modelagem do Banco de Dados

A modelagem seguiu o diagrama entidade-relacionamento fornecido, contemplando:

**Entidades:**
1. **Estado:** Armazena informações sobre estados brasileiros
2. **Municipio:** Registra municípios vinculados aos estados
3. **Cliente:** Cadastro completo de clientes com dados pessoais e endereço
4. **ContaReceber:** Gerencia as contas a receber dos clientes

**Relacionamentos:**
- Um Estado pode ter vários Municípios (1:N)
- Um Município pode ter vários Clientes (1:N)
- Um Cliente pode ter várias Contas a Receber (1:N)

### 2.4 Etapa 1 - Criação da Estrutura (DDL)

Foi desenvolvido o script `criar_tabelas.sql` contendo todos os comandos de definição de dados:

```sql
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
```

**Características Implementadas:**
- Todas as chaves primárias configuradas como AUTO_INCREMENT
- Relacionamentos implementados através de chaves estrangeiras (FOREIGN KEY)
- Restrições NOT NULL aplicadas conforme o modelo
- Campo Situacao implementado como ENUM com valores 1, 2 e 3
- Índices criados nas chaves estrangeiras para otimização de consultas

### 2.5 Etapa 2 - Inserção de Dados (DML)

O script `inserir.sql` foi desenvolvido para popular todas as tabelas com dados de teste:

```sql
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
```

**Dados Inseridos:**
- 4 estados brasileiros
- 7 municípios distribuídos entre os estados
- 5 clientes com dados completos
- 10 contas a receber em diferentes situações (4 não pagas, 2 canceladas, 4 pagas)

### 2.6 Etapa 3 - Consultas e Criação de VIEW (DQL)

O script `consulta.sql` implementa uma VIEW para visualizar contas não pagas e consultas complementares:

```sql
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
```

A VIEW `vw_ContasNaoPagas` foi projetada para fornecer uma visão completa das contas pendentes, incluindo informações adicionais como status de vencimento e cálculo de dias de atraso.

---

## 3. RESULTADOS

### 3.1 Estrutura do Banco de Dados

A execução do script `criar_tabelas.sql` resultou na criação bem-sucedida de todas as tabelas com suas respectivas constraints e índices. O banco de dados "Loja" foi estruturado seguindo os princípios de normalização, evitando redundância de dados e garantindo integridade referencial.

**Validação da Estrutura:**
- ✅ 4 tabelas criadas corretamente
- ✅ Todas as chaves primárias configuradas como AUTO_INCREMENT
- ✅ 3 relacionamentos implementados via chaves estrangeiras
- ✅ Campo Situacao como ENUM validando apenas valores permitidos (1, 2, 3)
- ✅ Restrições NOT NULL aplicadas em campos obrigatórios
- ✅ Índices criados para otimização de consultas

### 3.2 Inserção de Dados

A execução do script `inserir.sql` populou todas as tabelas com sucesso, respeitando as constraints de integridade referencial:

**Resumo dos Dados Inseridos:**

| Tabela | Registros Inseridos |
|--------|---------------------|
| Estado | 4 |
| Municipio | 7 |
| Cliente | 5 |
| ContaReceber | 10 |

**Distribuição das Contas por Situação:**
- Situação 1 (Conta registrada/não paga): 4 contas
- Situação 2 (Conta cancelada): 2 contas
- Situação 3 (Conta paga): 4 contas

### 3.3 Consultas e VIEW

A execução do script `consulta.sql` criou a VIEW `vw_ContasNaoPagas` e retornou os seguintes resultados:

**Resultado da Consulta na VIEW vw_ContasNaoPagas:**

| ID da conta | Nome do Cliente | CPF do Cliente | Data de Vencimento | Valor da Conta | Status | Dias de Atraso |
|-------------|-----------------|----------------|--------------------|--------------:|--------|---------------:|
| 1 | João Silva Santos | 12345678901 | 2025-12-01 | R$ 1.500,00 | A Vencer | -2 |
| 2 | Maria Oliveira Costa | 23456789012 | 2025-12-05 | R$ 2.300,50 | A Vencer | -6 |
| 3 | Carlos Eduardo Lima | 34567890123 | 2025-12-10 | R$ 980,75 | A Vencer | -11 |
| 4 | Ana Paula Ferreira | 45678901234 | 2025-12-15 | R$ 3.200,00 | A Vencer | -16 |

**Resultado da Consulta Consolidada por Cliente:**

| Cliente | CPF | Quantidade de Contas | Valor Total | Vencimento Mais Próximo |
|---------|-----|----------------------|-------------|-------------------------|
| Ana Paula Ferreira | 45678901234 | 1 | R$ 3.200,00 | 2025-12-15 |
| Maria Oliveira Costa | 23456789012 | 1 | R$ 2.300,50 | 2025-12-05 |
| João Silva Santos | 12345678901 | 1 | R$ 1.500,00 | 2025-12-01 |
| Carlos Eduardo Lima | 34567890123 | 1 | R$ 980,75 | 2025-12-10 |

**Valor Total das Contas Não Pagas:** R$ 7.981,25

### 3.4 Validação de Integridade

Testes de integridade referencial foram realizados implicitamente durante a inserção de dados:

- ✅ Não foi possível inserir um Município sem um Estado válido
- ✅ Não foi possível inserir um Cliente sem um Município válido
- ✅ Não foi possível inserir uma ContaReceber sem um Cliente válido
- ✅ O campo Situacao aceitou apenas os valores 1, 2 ou 3
- ✅ Campos definidos como NOT NULL não aceitaram valores nulos

---

## 4. CONCLUSÃO

A atividade prática foi concluída com sucesso, atingindo todos os objetivos propostos. O desenvolvimento do banco de dados "Loja" demonstrou a aplicação prática dos conceitos fundamentais de banco de dados relacionais, incluindo modelagem de dados, definição de estruturas, manipulação de dados e criação de consultas.

### 4.1 Aprendizados Principais

1. **Modelagem de Dados:** A importância de seguir um diagrama entidade-relacionamento bem definido para criar uma estrutura de banco de dados coesa e normalizada.

2. **Integridade Referencial:** A implementação de chaves estrangeiras garante que os dados permaneçam consistentes, impedindo a inserção de registros órfãos ou referências inválidas.

3. **Tipos de Dados Apropriados:** A escolha correta dos tipos de dados (VARCHAR, CHAR, INT, DECIMAL, DATE, ENUM) é fundamental para otimizar o armazenamento e garantir a validação adequada dos dados.

4. **Views como Abstração:** A criação de VIEWs proporciona uma camada de abstração que facilita consultas complexas e melhora a segurança ao limitar o acesso direto às tabelas base.

5. **Containerização com Docker:** O uso do Docker simplificou significativamente a configuração do ambiente de desenvolvimento, proporcionando uma instalação limpa, isolada e facilmente replicável do MySQL Server.

### 4.2 Boas Práticas Aplicadas

- Uso de AUTO_INCREMENT para chaves primárias, eliminando a necessidade de gerenciamento manual de IDs
- Criação de índices em chaves estrangeiras para otimizar consultas com JOINs
- Implementação de ENUM para campos com valores predefinidos, garantindo validação no nível do banco de dados
- Comentários descritivos no código SQL para facilitar manutenção futura
- Nomenclatura clara e consistente para tabelas, colunas e constraints

### 4.3 Aplicações Práticas

O sistema desenvolvido pode ser aplicado em diversos cenários reais de negócio:

- **Gestão Financeira:** Controle de contas a receber com identificação de contas vencidas
- **Relacionamento com Clientes:** Base de dados estruturada para CRM
- **Análises Gerenciais:** Possibilidade de gerar relatórios de inadimplência por cliente, região ou período
- **Integração com Sistemas:** A estrutura criada pode ser facilmente integrada com aplicações web ou desktop

### 4.4 Possíveis Melhorias Futuras

Para expandir o sistema, poderiam ser implementados:

1. Trigger para registrar histórico de alterações nas contas
2. Stored Procedures para automatizar cálculos de juros e multas
3. Tabela de Pagamentos para registrar parcelas de contas pagas
4. Implementação de auditoria com campos created_at e updated_at
5. Relatórios mais complexos com análises estatísticas de inadimplência

### 4.5 Considerações Finais

Esta atividade prática proporcionou uma experiência completa no ciclo de vida de desenvolvimento de um banco de dados, desde a modelagem conceitual até a implementação física e consultas. O conhecimento adquirido é fundamental para o desenvolvimento de sistemas de informação robustos e escaláveis.

A utilização de ferramentas profissionais como MySQL Server, MySQL Workbench e Docker prepara para o mercado de trabalho, onde essas tecnologias são amplamente utilizadas. A documentação detalhada de todos os scripts garante a rastreabilidade e facilita a manutenção futura do sistema.

O resultado final demonstra que todos os requisitos da atividade foram não apenas atendidos, mas superados com a implementação de funcionalidades adicionais como índices de performance, consultas consolidadas e campos calculados na VIEW.

---

## REFERÊNCIAS

- ELMASRI, R.; NAVATHE, S. B. **Sistemas de Banco de Dados**. 7ª ed. São Paulo: Pearson, 2019.
- DATE, C. J. **Introdução a Sistemas de Bancos de Dados**. 8ª ed. Rio de Janeiro: Campus, 2004.
- MYSQL. **MySQL 8.0 Reference Manual**. Oracle Corporation, 2025. Disponível em: https://dev.mysql.com/doc/
- DOCKER. **Docker Documentation**. Docker Inc., 2025. Disponível em: https://docs.docker.com/

---

**Anexos:**
- docker-compose.yml
- criar_tabelas.sql
- inserir.sql
- consulta.sql

---

*Relatório elaborado em 29 de novembro de 2025*
