CREATE VIEW CW1.ProfileView AS
SELECT Profile.Username, Profile.Email, Preference.Units,
       SavedTrails.TrailID, Trails.TrailDifficulty, Trails.TrailLength_km, Trails.TrailTime_Min
FROM CW1.Profile, CW1.Preference, CW1.Trails, CW1.SavedTrails
WHERE CW1.Preference.Username = CW1.Profile.Username
AND CW1.SavedTrails.Username = CW1.Profile.Username
AND CW1.SavedTrails.TrailID = CW1.Trails.TrailID;