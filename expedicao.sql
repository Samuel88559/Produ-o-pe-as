-- Geração de Modelo físico
-- Sql ANSI 2003 - brModelo.



CREATE TABLE funcionario (
numero NUMERIC(10) PRIMARY KEY,
salario DECIMAL(10,2),
telefone VARCHAR(10)
)

CREATE TABLE deposito (
numero NUMERIC(10) PRIMARY KEY,
endereco VARCHAR(10)
)

CREATE TABLE departamento (
numero NUMERIC(10) PRIMARY KEY,
setor VARCHAR(10)
)

CREATE TABLE projeto (
numero NUMERIC(10) PRIMARY KEY,
orcamento DECIMAL(10,2)
)

CREATE TABLE fornecedor (
numero NUMERIC(10) PRIMARY KEY,
endereco VARCHAR(10)
)

CREATE TABLE peca (
peso NUMERIC(10),
numero NUMERIC(10) PRIMARY KEY,
cor VARCHAR(10)
)

CREATE TABLE planeja (
numero_funcionario NUMERIC(10),
numero_projeto NUMERIC(10),
data_inicio DATETIME,
horas_trabalhadas DATETIME,
FOREIGN KEY(numero_funcionario) REFERENCES funcionario (numero),
FOREIGN KEY(numero_projeto) REFERENCES projeto (numero)
)

CREATE TABLE desenvolve (
numero_projeto NUMERIC(10),
numero_fornecedor NUMERIC(10),
FOREIGN KEY(numero_projeto) REFERENCES fornecedor (numero),
FOREIGN KEY(numero_fornecedor) REFERENCES projeto (numero)
)

CREATE TABLE atende (
numero_projeto NUMERIC(10),
numero_peca NUMERIC(10),
FOREIGN KEY(numero_projeto) REFERENCES projeto (numero),
FOREIGN KEY(numero_peca) REFERENCES peca (numero)
)

CREATE TABLE fornece (
numero_fornecedor NUMERIC(10),
numero_peca NUMERIC(10),
FOREIGN KEY(numero_fornecedor) REFERENCES fornecedor (numero),
FOREIGN KEY(numero_peca) REFERENCES peca (numero)
)

CREATE TABLE contem (
numero_peca NUMERIC(10),
numero_deposito NUMERIC(10),
FOREIGN KEY(numero_peca) REFERENCES peca (numero),
FOREIGN KEY(numero_deposito) REFERENCES deposito (numero)
)

