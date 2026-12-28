SELECT Profile.Username,Profile.FirstName, Profile.LastName, Profile.Email, Profile.Dob, SavedTrails.TrailID
    FROM CW1.Profile, CW1.SavedTrails
    WHERE Profile.Username = SavedTrails.Username