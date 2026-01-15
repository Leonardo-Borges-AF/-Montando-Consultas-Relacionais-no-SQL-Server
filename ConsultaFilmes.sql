--1
SELECT Nome, Ano FROM Filmes

--2 
SELECT Nome, Ano FROM Filmes
ORDER BY Ano

--3
SELECT * FROM Filmes
Where Nome = 'De Volta para o Futuro'

--4
SELECT * FROM Filmes
Where Ano = 1997

--5
SELECT * FROM Filmes
Where Ano > 2000

--6
SELECT * FROM Filmes
Where Duracao < 150 AND Duracao > 100
ORDER BY Duracao

--7
SELECT Ano,COUNT(*) as Quantidade FROM Filmes
GROUP BY Ano
ORDER BY Quantidade DESC

--8
SELECT PrimeiroNome, UltimoNome, Genero FROM Atores
WHERE Genero = 'M'

--9
SELECT PrimeiroNome, UltimoNome, Genero FROM Atores
WHERE Genero = 'F'
ORDER BY PrimeiroNome

--10
SELECT 
    Filmes.Nome AS NomeFilme,
    Generos.Genero AS GeneroFilme
FROM Filmes 
INNER JOIN FilmesGenero ON  Filmes.Id = FilmesGenero.IdFilme
INNER JOIN Generos ON Generos.Id = FilmesGenero.IdGenero;


--11
SELECT 
    Filmes.Nome AS NomeFilme,
    Generos.Genero AS GeneroFilme
FROM Filmes 
INNER JOIN FilmesGenero ON  Filmes.Id = FilmesGenero.IdFilme
INNER JOIN Generos ON Generos.Id = FilmesGenero.IdGenero
WHERE Generos.Genero = 'Mistério';

--12
SELECT 
    Filmes.Nome as NomeFilme,
    Atores.PrimeiroNome as PrimeiroNome,
    Atores.UltimoNome as UltimoNome,
    ElencoFilme.Papel as Papel
From Filmes
INNER JOIN ElencoFilme ON Filmes.Id = ElencoFilme.IdFilme
INNER JOIN Atores ON Atores.Id = ElencoFilme.IdAtor
