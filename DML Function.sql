CREATE FUNCTION dbo.TraducirFrasePorFragmento (
    @FraseOriginal NVARCHAR(MAX),
    @Separador CHAR(1),
    @IdIdiomaDestino INT
)
RETURNS TABLE
AS
RETURN
(
    WITH Fragmentos AS (
        SELECT 
            value AS Fragmento,
            ordinal
        FROM 
            STRING_SPLIT(@FraseOriginal, @Separador, 1)
    )
    SELECT 
        STRING_AGG(
            ISNULL(T.Texto, F.Fragmento), 
            @Separador
        ) WITHIN GROUP (ORDER BY F.ordinal) AS FraseTraducida
    FROM 
        Fragmentos AS F
    LEFT JOIN 
        Frase AS FES ON F.Fragmento = FES.Texto
    LEFT JOIN 
        Traduccion AS T 
        ON FES.Id = T.IdFrase 
        AND T.IdIdioma = @IdIdiomaDestino
);
GO

-- Ejemplo de uso, de la frase Hola mundo al idioma ingles (3)

SELECT 
    FraseTraducida
FROM 
    dbo.TraducirFrasePorFragmento('Hola Mundo', ' ', 3);