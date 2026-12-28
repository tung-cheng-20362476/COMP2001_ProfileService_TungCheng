CREATE PROCEDURE CW1.CreateUserProfile(@Username AS VARCHAR(40)) AS BEGIN
    INSERT INTO CW1.Profile (Username)
    VALUES (@Username);
END;