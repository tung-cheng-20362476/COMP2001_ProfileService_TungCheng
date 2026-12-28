CREATE TABLE CW1.PREFERENCE (
    PrefID VARCHAR(8) NOT NULL,
    CONSTRAINT pk_Preference PRIMARY KEY (PrefID),
    Username VARCHAR(40) NOT NULL,
    Language VARCHAR(20) NOT NULL,
    Units VARCHAR(8) NOT NULL,
    ATPref VARCHAR(5) NOT NULL,
    Location VARCHAR(20) NOT NULL,
    CONSTRAINT uni_Preference_Username UNIQUE (Username),
    CONSTRAINT ck_PrefID CHECK (PrefID LIKE '[A-Z][A-Z][0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT fk_Preference_Username FOREIGN KEY (Username) REFERENCES CW1.PROFILE(Username) ON UPDATE CASCADE
);