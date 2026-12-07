CREATE DATABASE IF NOT EXISTS academia_db;
USE academia_db;

CREATE TABLE aluno (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20),
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE servicos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    valor FLOAT NOT NULL
);

CREATE TABLE matricula (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_servicos INT NOT NULL,
    data_matricula DATE NOT NULL,
    data_validade DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_matricula_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id),
    CONSTRAINT fk_matricula_servicos FOREIGN KEY (id_servicos) REFERENCES servicos(id)
);

CREATE TABLE pagamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT NOT NULL,
    data_pagamento DATETIME NOT NULL,
    valor FLOAT NOT NULL,
    forma VARCHAR(40) NOT NULL,
    status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_pagamento_matricula FOREIGN KEY (id_matricula) REFERENCES matricula(id)
);

CREATE TABLE roleta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    localizacao VARCHAR(100) NOT NULL,
    status VARCHAR(30) NOT NULL
);

CREATE TABLE registra_acesso (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_roleta INT NOT NULL,
    data_entrada DATETIME NOT NULL,
    data_saida DATETIME NULL,
    CONSTRAINT fk_acesso_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id),
    CONSTRAINT fk_acesso_roleta FOREIGN KEY (id_roleta) REFERENCES roleta(id)
);

CREATE TABLE avaliacao_fisica (
    id INT AUTO_INCREMENT PRIMARY KEY,
    data_agendamento DATETIME NOT NULL,
    peso FLOAT,
    altura FLOAT,
    percentual_gordura INT,
    observacoes VARCHAR(255),
    id_aluno INT NOT NULL,
    CONSTRAINT fk_avaliacao_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id)
);

CREATE TABLE serie_musculacao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    objetivo VARCHAR(120),
    descricao INT,
    CONSTRAINT fk_serie_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id)
);