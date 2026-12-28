CREATE TRIGGER CW1.CreateUserTri ON CW1.PROFILE
AFTER INSERT
AS BEGIN
    INSERT INTO CW1.CREATEPROFILELOG (Username, FirstName, LastName, Email, Dob)
    SELECT Username, FirstName, LastName, Email, Dob
    FROM inserted;
END;