# Banco de Dados Loja - Atividade Prática

## Descrição do Projeto
Implementação completa de um sistema de banco de dados para gestão de contas a receber, utilizando MySQL Server através do Docker.

## Estrutura do Banco de Dados

### Tabelas Criadas:
1. **Estado** - Armazena os estados brasileiros
2. **Municipio** - Armazena municípios vinculados aos estados
3. **Cliente** - Cadastro de clientes com dados pessoais e endereço
4. **ContaReceber** - Registro de contas a receber dos clientes

### Relacionamentos:
- Cliente → Municipio (FK: Municipio_ID)
- Municipio → Estado (FK: Estado_ID)
- ContaReceber → Cliente (FK: Cliente_ID)

## Arquivos Criados

### 1. `docker-compose.yml`
Configuração do Docker com MySQL Server:
- **Banco de dados:** Loja
- **Usuário:** admin
- **Senha:** admin
- **Porta:** 3306

### 2. `criar_tabelas.sql`
Script DDL com:
- Criação de todas as 4 tabelas
- Chaves primárias com AUTO_INCREMENT
- Chaves estrangeiras com constraints
- Índices para otimização de consultas
- Campo Situacao como ENUM (1, 2, 3)

### 3. `inserir.sql`
Script DML com inserção de dados:
- 4 estados
- 7 municípios
- 5 clientes
- 10 contas a receber (4 não pagas, 2 canceladas, 4 pagas)

### 4. `consulta.sql`
Script DQL com:
- VIEW `vw_ContasNaoPagas` que retorna contas com Situacao = 1
- Informações: ID da conta, Nome e CPF do cliente, Data de vencimento e Valor
- Status adicional: Vencida, Vence Hoje ou A Vencer
- Consulta adicional com totalizadores por cliente

## Como Executar

### Passo 1: Iniciar o Docker
```powershell
docker-compose up -d
```

### Passo 2: Conectar ao MySQL Workbench
- **Host:** localhost
- **Porta:** 3306
- **Usuário:** admin
- **Senha:** admin
- **Database:** Loja

### Passo 3: Executar os Scripts na Ordem
1. Executar `criar_tabelas.sql` - Cria a estrutura
2. Executar `inserir.sql` - Popula as tabelas
3. Executar `consulta.sql` - Cria a VIEW e consulta os dados

## Requisitos Atendidos

✅ Banco de dados criado via Docker Compose  
✅ Estrutura baseada no diagrama entidade-relacionamento fornecido  
✅ Chaves primárias com AUTO_INCREMENT  
✅ Relacionamentos e chaves estrangeiras implementados  
✅ Campo Situacao como ENUM com valores 1, 2 e 3  
✅ Restrições de NOT NULL aplicadas  
✅ Pelo menos 3 registros inseridos em cada tabela  
✅ VIEW criada para consultar contas não pagas (Situacao = 1)  
✅ VIEW retorna: ID da conta, Nome e CPF do cliente, Data de vencimento e Valor

## Observações

- O campo `Situacao` foi implementado como ENUM para garantir integridade dos dados
- Índices foram criados nas chaves estrangeiras para melhorar performance
- A VIEW inclui informações extras como status de vencimento e dias de atraso
- O script de inserção contém dados variados para demonstrar diferentes situações de contas

---
**Data:** 29 de novembro de 2025  
**Sistema:** MySQL Server via Docker  
**Ferramenta:** MySQL Workbench (MySQL Community Server)
