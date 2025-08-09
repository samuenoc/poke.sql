SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [pokequeue].[create_poke_request](
    @type NVARCHAR(255),
    @sample_size INT = NULL  -- Parámetro opcional
)
AS 
SET NOCOUNT ON;

INSERT INTO pokequeue.requests(
    [type],
    [url],
    id_status,
    SampleSize
) VALUES(
    @type,
    '',
    (SELECT id FROM pokequeue.status WHERE description = 'sent'),
    @sample_size
);

-- Mantener tu estilo original
SELECT MAX(id) as id FROM pokequeue.requests;
GO
