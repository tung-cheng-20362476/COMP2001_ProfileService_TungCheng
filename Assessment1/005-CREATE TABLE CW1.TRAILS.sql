CREATE TABLE CW1.TRAILS (
    TrailID VARCHAR(64) NOT NULL,
    CONSTRAINT pk_Trails PRIMARY KEY (TrailID),
    TrailTime_Min INT NOT NULL,
    TrailLength_Cm BIGINT NOT NULL,
    TrailDifficulty VARCHAR(8) NOT NULL,
    TrailDestination VARCHAR(128) NOT NULL,
    CONSTRAINT ck_TrailDifficulty CHECK (TrailDifficulty IN ('Easy', 'Moderate', 'Hard')),
    CONSTRAINT ck_TrailTime CHECK (TrailTime_Min BETWEEN 1 AND 525600),
    CONSTRAINT ck_TrailLength CHECK (TrailLength_Cm BETWEEN 1 AND 3000000000)
);