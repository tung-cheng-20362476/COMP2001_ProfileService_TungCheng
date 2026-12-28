CREATE TABLE CW1.TRAILS (
    TrailID VARCHAR(64) NOT NULL,
    CONSTRAINT pk_Trails PRIMARY KEY (TrailID),
    TrailTime_Min INT NOT NULL,
    TrailLength_km DECIMAL(6,1) NOT NULL,
    TrailDifficulty VARCHAR(8) NOT NULL,
    TrailDestination VARCHAR(128) NOT NULL,
    CONSTRAINT ck_TrailDifficulty CHECK (TrailDifficulty IN ('Easy', 'Moderate', 'Hard')),
    CONSTRAINT ck_TrailTime CHECK (TrailTime_Min BETWEEN 1 AND 525600),
    CONSTRAINT ck_TrailLength CHECK (TrailLength_km BETWEEN 0.1 AND 30000.0)
);