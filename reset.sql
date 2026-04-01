DROP TABLE NonDigitalMaterials;
DROP TABLE DevelopGames;
DROP TABLE Sells;
DROP TABLE Has;
DROP TABLE Requires;
DROP TABLE Provides;
DROP TABLE Hires;
DROP TABLE Rates;
DROP TABLE Players2;
DROP TABLE Players1;
DROP TABLE Players3;
DROP TABLE PlaySessions;
DROP TABLE Critics2;
DROP TABLE Critics1;
DROP TABLE Critics3;
DROP TABLE ExpansionsGames;
DROP TABLE Digital;
DROP TABLE NonDigital;
DROP TABLE Games;
DROP TABLE Materials;
DROP TABLE Platform2;
DROP TABLE Platform1;
DROP TABLE Platform3;
DROP TABLE VisualArtists;
DROP TABLE Developers CASCADE CONSTRAINTS;

CREATE TABLE Developers (
    devName VARCHAR(255),
    devLocation VARCHAR(255),
    companyValue INTEGER, 
    yearFounded INTEGER, 
    PRIMARY KEY (devName)
);

CREATE TABLE VisualArtists (
    aName VARCHAR(255),
    aDOB DATE,
    artistPhoneNum VARCHAR(255), 
    roles VARCHAR(255), 
    education VARCHAR(255),
    PRIMARY KEY (aName, artistPhoneNum)
);

CREATE TABLE Games (
    gameID VARCHAR(255),
    title VARCHAR(255),
    participantsNum INTEGER, 
    mechanics VARCHAR(255), 
    PRIMARY KEY (gameID)
);

CREATE TABLE ExpansionsGames (
    gameID VARCHAR(255),
    versionName VARCHAR(255),
    releaseYear INTEGER, 
    expansionPrice FLOAT, 
    expansionRating INTEGER,
    PRIMARY KEY (gameID, versionName),
    FOREIGN KEY (gameID) REFERENCES Games(gameID) ON DELETE CASCADE
);

CREATE TABLE Digital (
    gameID VARCHAR(255),
    PRIMARY KEY (gameID),
    FOREIGN KEY (gameID) REFERENCES Games(gameID) ON DELETE CASCADE
);

CREATE TABLE NonDigital (
    gameID VARCHAR(255),
    PRIMARY KEY (gameID),
    FOREIGN KEY (gameID) REFERENCES Games(gameID) ON DELETE CASCADE
);

CREATE TABLE Platform1 (
    platformName VARCHAR(255),
    customerSupport INTEGER,
    PRIMARY KEY (platformName)
);

CREATE TABLE Platform2 (
    platformName VARCHAR(255),
    platformRegion VARCHAR(255),
    PRIMARY KEY (platformName), 
    FOREIGN KEY (platformName) REFERENCES Platform1(platformName)
);

CREATE TABLE Platform3 (
    customerSupport INTEGER,
    platformRegion VARCHAR(255),
    PRIMARY KEY (customerSupport)
);

CREATE TABLE Materials (
    materialID VARCHAR(255),
    materialNum INTEGER,
    materialProducer INTEGER,
    componentType VARCHAR(255),
    materialPrice FLOAT,
    PRIMARY KEY (materialID, materialProducer)
);

CREATE TABLE Critics3(
    criticRating VARCHAR(255),
    criticName VARCHAR(255),
    PRIMARY KEY (criticRating)
);

CREATE TABLE Critics1 (
    socialMediaHandle VARCHAR(255),
    criticRating VARCHAR(255),
    PRIMARY KEY (socialMediaHandle), 
    FOREIGN KEY (criticRating) REFERENCES Critics3(criticRating)
);

CREATE TABLE Critics2 (
    socialMediaHandle VARCHAR(255),
    ageRestriction INTEGER,
    PRIMARY KEY (socialMediaHandle), 
    FOREIGN KEY (socialMediaHandle) REFERENCES Critics1(socialMediaHandle)
);

CREATE TABLE PlaySessions (
    sessionID VARCHAR(255),
    sessionLocation VARCHAR(255),
    sessionPlaytime INTEGER, 
    sessionDate DATE, 
    sessionScore INTEGER,
    PRIMARY KEY (sessionID)
);

CREATE TABLE Players1 (
    sessionID VARCHAR(255),
    playerID VARCHAR(255),
    playerSocial VARCHAR(255), 
    PRIMARY KEY (sessionID, playerID)
);

CREATE TABLE Players2 (
    sessionID VARCHAR(255),
    playerID VARCHAR(255),
    playerDOB DATE, 
    PRIMARY KEY (sessionID, playerID),
    FOREIGN KEY (sessionID, playerID) REFERENCES Players1(sessionID, playerID) ON DELETE CASCADE
);

CREATE TABLE Players3 (
    playerSocial VARCHAR(255),
    playerDOB DATE,
    playerName VARCHAR(255), 
    PRIMARY KEY (playerSocial, playerDOB)
);

CREATE TABLE Rates (
    gameID VARCHAR(255),
    socialMediaHandle VARCHAR(255),
    PRIMARY KEY (gameID, socialMediaHandle),
    FOREIGN KEY (gameID) REFERENCES Games(gameID), 
    FOREIGN KEY (socialMediaHandle) REFERENCES Critics1(socialMediaHandle)
);

CREATE TABLE Hires (
    devName VARCHAR(255),
    aName VARCHAR(255),
    artistPhoneNum VARCHAR(255), 
    PRIMARY KEY (devName, aName, artistPhoneNum),
    FOREIGN KEY (devName) REFERENCES Developers(devName), 
    FOREIGN KEY (aName, artistPhoneNum) REFERENCES VisualArtists(aName, artistPhoneNum)
);

CREATE TABLE Provides (
    gameID VARCHAR(255),
    platformName VARCHAR(255),
    PRIMARY KEY (gameID, platformName),
    FOREIGN KEY (gameID) REFERENCES Games(gameID), 
    FOREIGN KEY (platformName) REFERENCES Platform1(platformName)
);

CREATE TABLE Requires (
    gameID VARCHAR(255),
    materialID VARCHAR(255),
    materialProducer INTEGER, 
    PRIMARY KEY (gameID, materialID, materialProducer),
    FOREIGN KEY (gameID) REFERENCES Games(gameID), 
    FOREIGN KEY (materialID, materialProducer) REFERENCES Materials(materialID, materialProducer)
);

CREATE TABLE Has (
    gameID VARCHAR(255),
    sessionID VARCHAR(255),
    PRIMARY KEY (gameID, sessionID),
    FOREIGN KEY (gameID) REFERENCES Games(gameID), 
    FOREIGN KEY (sessionID) REFERENCES PlaySessions(sessionID)
);

CREATE TABLE Sells (
    devName VARCHAR(255),
    platformName VARCHAR(255),
    PRIMARY KEY (devName, platformName),
    FOREIGN KEY (devName) REFERENCES Developers(devName), 
    FOREIGN KEY (platformName) REFERENCES Platform1(platformName)
);

CREATE TABLE DevelopGames (
    gameID VARCHAR(255),
    devName VARCHAR(255),
    title VARCHAR(255), 
    participantsNum INTEGER,
    mechanics VARCHAR(255), 
    PRIMARY KEY (gameID),
    FOREIGN KEY (devName) REFERENCES Developers(devName)
);

CREATE TABLE NonDigitalMaterials (
    gameID VARCHAR(255),
    materialID VARCHAR(255),
    materialProducer INTEGER,   
    PRIMARY KEY (gameID, materialID, materialProducer),
    FOREIGN KEY (gameID) REFERENCES NonDigital(gameID), 
    FOREIGN KEY (materialID, materialProducer) REFERENCES Materials(materialID, materialProducer)
);


