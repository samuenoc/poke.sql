SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [pokequeue].[get_poke_request_with_sample](
    @request_id INT
)
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        r.id,
        r.[type],
        r.[url],
        r.SampleSize,
        s.description as status,
        r.created,
        r.updated
    FROM pokequeue.requests r
    INNER JOIN pokequeue.status s ON r.id_status = s.id
    WHERE r.id = @request_id;
END;
GO
