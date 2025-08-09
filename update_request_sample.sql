SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [pokequeue].[update_poke_request_with_sample](
    @id INT,
    @status NVARCHAR(255),
    @url NVARCHAR(1000),
    @sample_size INT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE pokequeue.requests 
    SET id_status = (SELECT id FROM pokequeue.status WHERE description = @status),
        [url] = @url,
        SampleSize = @sample_size,
        updated = GETDATE()
    WHERE id = @id;
    
    SELECT 1 as completed;
END;
GO
