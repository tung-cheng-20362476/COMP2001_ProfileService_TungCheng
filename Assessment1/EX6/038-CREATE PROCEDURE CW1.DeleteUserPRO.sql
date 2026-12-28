CREATE PROCEDURE CW1.DeleteUserPRO(@Username VARCHAR(40)) AS BEGIN
    DELETE FROM CW1.Profile
    WHERE Username = @Username;
END;