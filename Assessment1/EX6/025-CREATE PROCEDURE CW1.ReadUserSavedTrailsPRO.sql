CREATE PROCEDURE CW1.ReadUserSavedTrailsPRO(@Username AS VARCHAR(40)) AS BEGIN
    SELECT Profile.Username,Profile.FirstName, Profile.LastName, Profile.Email, Profile.Dob, SavedTrails.TrailID
    FROM CW1.Profile, CW1.SavedTrails
    WHERE Profile.Username = @Username AND SavedTrails.Username = @Username
END;