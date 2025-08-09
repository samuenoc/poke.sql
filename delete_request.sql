SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- 2. Crear el nuevo procedimiento
CREATE PROCEDURE [pokequeue].[delete_poke_request](
    @id int
)
AS
SET NOCOUNT ON;

-- Variables para almacenar la información
DECLARE @found_id int, @found_type nvarchar(255), @found_url nvarchar(1000), @found_status nvarchar(255);
DECLARE @delete_count int;

-- Verificar que el registro existe y obtener su información
SELECT 
    @found_id = r.id,
    @found_type = r.[type],
    @found_url = r.[url],
    @found_status = s.description
FROM pokequeue.requests r
INNER JOIN pokequeue.status s ON r.id_status = s.id
WHERE r.id = @id;

-- Si no se encontró el registro
IF @found_id IS NULL
BEGIN
    SELECT 
        NULL as id,
        NULL as [type], 
        NULL as [url],
        NULL as status,
        -1 as result, 
        'Request not found' as message;
    RETURN;
END

-- Eliminar el registro
DELETE FROM pokequeue.requests WHERE id = @id;
SET @delete_count = @@ROWCOUNT;

-- Devolver resultado unificado
SELECT 
    @found_id as id,
    @found_type as [type],
    @found_url as [url], 
    @found_status as status,
    CASE WHEN @delete_count > 0 THEN 1 ELSE 0 END as result,
    CASE WHEN @delete_count > 0 THEN 'Request deleted successfully' ELSE 'Failed to delete request' END as message;
GO
