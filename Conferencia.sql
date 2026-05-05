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

SELECT NomeInst 
FROM instituicao 
WHERE Localizacao = "Rio de Janeiro";

SELECT Email 
FROM Autor 
WHERE NomeAutor = "B. A. Ribeiro-Neto";

SELECT sessao.CodSes, artigo.Titulo 
FROM sessao 
JOIN artigo ON sessao.CodSes = artigo.Codses 
WHERE sessao.CodSes = 97;

SELECT setor.NomeSetor, instituicao.NomeInst 
FROM setor 
JOIN instituicao ON setor.CodInst = instituicao.CodInst 
WHERE instituicao.Sigla = "UFMG";

SELECT artigo.Titulo, autor.NomeAutor
FROM artigo 
JOIN autoria ON artigo.CodArt = autoria.CodArt 
JOIN autor ON autor.CodAutor = autoria.CodAutor
WHERE autor.CodAutor = 129;

SELECT autor.NomeAutor,setor.CodSetor ,setor.NomeSetor 
FROM autor
JOIN setor ON autor.CodSetor = Setor.CodSetor
WHERE setor.CodSetor = 97;

SELECT sessao.CodSes, sessao.DenoSes, COUNT(*) AS qntArt
FROM sessao
JOIN artigo ON sessao.CodSes = artigo.CodSes
GROUP BY sessao.CodSes;

SELECT sessao.CodSes, sessao.DenoSes, COUNT(*) AS qntArt
FROM sessao
JOIN artigo ON sessao.CodSes = artigo.CodSes
GROUP BY sessao.CodSes
HAVING qntArt>2;

SELECT autor.CodAutor, autor.NomeAutor, COUNT(*) AS qntPubli
FROM autor
JOIN autoria ON autor.CodAutor = autoria.CodAutor
GROUP BY autoria.CodAutor;

SELECT autor.CodAutor, autor.NomeAutor, COUNT(*) AS qntPubli
FROM autor
JOIN autoria ON autor.CodAutor = autoria.CodAutor
GROUP BY autoria.CodAutor
HAVING qntPubli>1;

SELECT artigo.CodArt, artigo.Titulo, COUNT(*) AS qntAutor
FROM artigo
JOIN autoria ON artigo.CodArt = autoria.CodArt
JOIN autor ON  autor.CodAutor = autoria.CodAutor
GROUP BY artigo.CodArt, artigo.Titulo;

SELECT artigo.CodArt, artigo.Titulo, COUNT(*) AS qntAutor
FROM artigo
JOIN autoria ON artigo.CodArt = autoria.CodArt
JOIN autor ON autoria.CodAutor = autor.CodAutor
GROUP BY artigo.CodArt, artigo.Titulo
HAVING qntAutor>2
ORDER BY 3 ASC;