CREATE DATABASE sistema_creche CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE sistema_creche;

CREATE TABLE alunos (
    id                      INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo           VARCHAR(120),
    foto                    VARCHAR(255),
    data_nascimento         DATE,
    naturalidade            VARCHAR(80),
    sexo                    VARCHAR(20),
    rg                      VARCHAR(30),
    cpf                     VARCHAR(20),
    certidao_nascimento     VARCHAR(60),
    rua                     VARCHAR(150),
    numero                  VARCHAR(10),
    bairro                  VARCHAR(80),
    cidade                  VARCHAR(80),
    cep                     VARCHAR(10),
    tipo_sanguineo          VARCHAR(5),
    alergias                TEXT,
    doencas_cronicas        TEXT,
    observacoes_importantes TEXT,
    numero_matricula        VARCHAR(30),
    turma                   VARCHAR(20),
    serie                   VARCHAR(20),
    ano_letivo              VARCHAR(10),
    relatorio_descritivo    TEXT,
    necessidades_especiais  TEXT,
    comportamento           TEXT,
    data_cadastro           TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE responsaveis (
    id                  INT AUTO_INCREMENT PRIMARY KEY,
    nome_responsavel    VARCHAR(120),
    parentesco          VARCHAR(30),
    telefone_1          VARCHAR(20),
    telefone_2          VARCHAR(20),
    endereco_completo   VARCHAR(255),
    rg                  VARCHAR(30),
    cpf                 VARCHAR(20)
);

CREATE TABLE aluno_responsavel (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno        INT,
    id_responsavel  INT,
    FOREIGN KEY (id_aluno)       REFERENCES alunos(id),
    FOREIGN KEY (id_responsavel) REFERENCES responsaveis(id)
);