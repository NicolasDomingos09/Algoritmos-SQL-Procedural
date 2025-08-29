CREATE DATABASE Algoritmos;
Use Algoritmos;

-- a) Fazer um algoritmo que leia 1 número e mostre se são múltiplos de 2,3,5 ou nenhum deles
DECLARE @numero INT;
DECLARE @multiplo BIT;
SET @numero = 13;
SET @multiplo = 0;

IF (@numero % 2 = 0)
    BEGIN
        SET @multiplo = 1
        PRINT ('Múltiplo de 2')
    END

IF (@numero % 3 = 0)
    BEGIN
        SET @multiplo = 1
        PRINT ('Múltiplo de 3')
    END

IF (@numero % 5 = 0)
    BEGIN
        SET @multiplo = 1
        PRINT ('Múltiplo de 5')
    END

IF (@multiplo = 0)
    BEGIN
        PRINT ('Não é múltiplo de nenhum deles')
    END

-- b) Fazer um algoritmo que leia 3 números e mostre o maior e o menor

DECLARE @numero1 INT
DECLARE @numero2 INT
DECLARE @numero3 INT
DECLARE @maior   INT
DECLARE @menor   INT

SET @numero1 = 1
SET @numero2 = 3
SET @numero3 = 16

SET @maior = @numero1
SET @menor = @numero1

IF (@numero2 > @maior)
    BEGIN
        SET @maior = @numero2
    END

IF (@numero2 < @menor)
    BEGIN
        SET @menor = @numero2
    END

IF (@numero3 > @maior)
    BEGIN
        SET @maior = @numero3
    END

IF (@numero3 < @menor)
    BEGIN
        SET @menor = @numero3
    END

PRINT ('Menor: ' + CAST(@menor AS VARCHAR(100)))
PRINT ('Maior: ' + CAST(@maior AS VARCHAR(100)))

-- c) Fazer um algoritmo que calcule os 15 primeiros termos da série 1,1,2,3,5,8,13,21,...
-- E calcule a soma dos 15 termos

DECLARE @termo1 INT
DECLARE @termo2 INT
DECLARE @result INT
DECLARE @soma   INT
DECLARE @cta    INT

SET @termo1 = 0
SET @termo2 = 1
SET @cta = 0
SET @soma = 0

WHILE(@cta < 15)
    BEGIN
        SET @result = @termo1 + @termo2
        SET @termo2 = @termo1
        SET @termo1 = @result
        SET @soma += @result
        PRINT (@result)
        SET @cta = @cta + 1
    END

PRINT ('Soma: ' + CAST(@soma AS VARCHAR(100)))

-- d) Fazer um algoritmo que separa uma frase, colocando todas as letras em maiúsculo e em
-- minúsculo (Usar funções UPPER e LOWER)

DECLARE @frase  VARCHAR(100)
DECLARE @format VARCHAR(100)
DECLARE @cta    INT

SET @cta = 1
SET @frase = 'Abelha'
SET @format = ''

WHILE (@cta <= LEN(@frase))
    BEGIN
        IF (@cta % 2 = 0)
            BEGIN
                SET @format = @format + LOWER(SUBSTRING(@frase, @cta, 1))
            END
        ELSE
            BEGIN
                SET @format = @format + UPPER(SUBSTRING(@frase, @cta, 1))
            END
        SET @cta += 1
    END

PRINT (@format)

-- e) Fazer um algoritmo que inverta uma palavra (Usar a função SUBSTRING)

DECLARE @frase  VARCHAR(100)
DECLARE @format VARCHAR(100)
DECLARE @cta    INT

SET @frase = 'Abelha'
SET @cta = LEN(@frase)
SET @format = ''

WHILE (@cta >= 1)
    BEGIN
        SET @format = @format + SUBSTRING(@frase, @cta, 1)
        SET @cta -= 1
    END

PRINT (@format)

-- f) Considerando a tabela abaixo, gere uma massa de dados, com 100 registros, para fins de teste
-- com as regras estabelecidas (Não usar constraints na criação da tabela)

CREATE TABLE Computador
(
    ID      INT           NOT NULL,
    Marca   VARCHAR(40)   NOT NULL,
    QtdRAM  INT           NOT NULL,
    TipoHD  VARCHAR(10)   NOT NULL,
    QtdHD   INT           NOT NULL,
    FreqCPU DECIMAL(7, 2) NOT NULL
        PRIMARY KEY (ID)
)

DECLARE @id INT = 10001;
DECLARE @ram INT;
DECLARE @tipoHD VARCHAR(10);
DECLARE @qtdHD INT;
DECLARE @freq DECIMAL(7, 2);

WHILE (@id < 10101)
    BEGIN
        SET @ram = CASE CAST(RAND() * 4 AS INT)
                       WHEN 0 THEN 2
                       WHEN 1 THEN 4
                       WHEN 2 THEN 8
                       ELSE 16
            END;

        SET @tipoHD = CASE @id % 3
                          WHEN 0 THEN 'HDD'
                          WHEN 1 THEN 'SSD'
                          ELSE 'M2 NVME'
            END;

        -- QTD HD
        IF @tipoHD = 'HDD'
            SET @qtdHD = CASE CAST(RAND() * 3 AS INT)
                             WHEN 0 THEN 500
                             WHEN 1 THEN 1000
                             ELSE 2000
                END;
        ELSE
            SET @qtdHD = CASE CAST(RAND() * 3 AS INT)
                             WHEN 0 THEN 128
                             WHEN 1 THEN 256
                             ELSE 512
                END;

        -- Frequência CPU entre 1.70 e 3.20
        SET @freq = CAST(1.70 + (RAND() * (3.20 - 1.70)) AS DECIMAL(7, 2));

        INSERT INTO Computador (ID, Marca, QtdRAM, TipoHD, QtdHD, FreqCPU)
        VALUES (@id, CONCAT('Marca ', @id - 10000), @ram, @tipoHD, @qtdHD, @freq);

        SET @id = @id + 1;
    END;

SELECT *
FROM Computador