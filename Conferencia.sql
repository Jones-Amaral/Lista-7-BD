CREATE DATABASE conferencia;
USE conferencia;

CREATE TABLE sessao(
    CodSes INT NOT NULL,
    DenoSes VARCHAR(40),
    PRIMARY KEY (CodSes)
);

CREATE TABLE instituicao (
    CodInst INT NOT NULL,
    NomeInst VARCHAR(100),
    Sigla VARCHAR(10),
    Localizacao VARCHAR(20),
    PRIMARY KEY (CodInst)
);

CREATE TABLE setor (
    CodInst INT NOT NULL,
    CodSetor INT NOT NULL,
    NomeSetor VARCHAR(40),
    Endereco VARCHAR(100),
    PRIMARY KEY (CodInst, CodSetor), 
    FOREIGN KEY (CodInst) REFERENCES instituicao(CodInst) ON UPDATE CASCADE
);

CREATE TABLE artigo(
    CodArt INT NOT NULL,
    Titulo VARCHAR(100),
    CodSes INT NOT NULL,
    PRIMARY KEY (CodArt),
    FOREIGN KEY (CodSes) REFERENCES sessao(CodSes) ON UPDATE CASCADE
);

CREATE TABLE autor(
    CodAutor INT NOT NULL,
    NomeAutor VARCHAR(40),
    Email VARCHAR(40),
    CodInst INT NOT NULL,
    CodSetor INT NOT NULL,
    PRIMARY KEY (CodAutor),
    FOREIGN KEY (CodInst, CodSetor) REFERENCES setor(CodInst, CodSetor) ON UPDATE CASCADE
);

CREATE TABLE autoria(
    CodArt INT NOT NULL,
    CodAutor INT NOT NULL,
    Ordem INT,
    PRIMARY KEY (CodArt, CodAutor),
    FOREIGN KEY (CodArt) REFERENCES artigo(CodArt) ON UPDATE CASCADE,
    FOREIGN KEY (CodAutor) REFERENCES autor(CodAutor) ON UPDATE CASCADE
);

SELECT NomeInst FROM instituicao WHERE Localizacao = "Rio de Janeiro";
