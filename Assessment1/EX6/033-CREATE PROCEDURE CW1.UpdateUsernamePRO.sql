CREATE PROCEDURE CW1.UpdateUsernamePRO(@OldUsername VARCHAR(40), @NewUsername VARCHAR(40)) AS BEGIN
    UPDATE CW1.Profile
    SET Username = @NewUsername
    WHERE Username = @OldUsername;
END;