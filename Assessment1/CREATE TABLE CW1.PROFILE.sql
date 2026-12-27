CREATE TABLE CW1.PROFILE(
    Username VARCHAR(40) NOT NULL,
    CONSTRAINT pk_Profile PRIMARY KEY (Username),
    FirstName VARCHAR(40) NOT NULL,
    LastName VARCHAR(40) NOT NULL,
    Email VARCHAR(128),
    Dob DATE,
    CONSTRAINT uni_Email UNIQUE (Email),
    CONSTRAINT ck_Email CHECK (Email LIKE '%@%.%'),
    CONSTRAINT ck_Dob CHECK (Dob <= getdate())
);