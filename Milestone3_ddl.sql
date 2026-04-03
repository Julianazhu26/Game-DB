-- DROP TABLE NonDigitalMaterials;
-- DROP TABLE DevelopGames;
-- DROP TABLE Sells;
-- DROP TABLE Has;
-- DROP TABLE Requires;
-- DROP TABLE Provides;
-- DROP TABLE Hires;
-- DROP TABLE Rates;
-- DROP TABLE PlaySessions;
-- DROP TABLE Players;
-- DROP TABLE PlaySessionPlayers;
-- -- DROP TABLE Players2;
-- -- DROP TABLE Players1;
-- -- DROP TABLE Players3;
-- DROP TABLE Critics2;
-- DROP TABLE Critics1;
-- DROP TABLE Critics3;
-- DROP TABLE ExpansionsGames;
-- DROP TABLE Digital;
-- DROP TABLE NonDigital;
-- DROP TABLE Games;
-- DROP TABLE Materials;
-- DROP TABLE Platform2;
-- DROP TABLE Platform1;
-- DROP TABLE Platform3;
-- DROP TABLE VisualArtists;
-- DROP TABLE Developers CASCADE CONSTRAINTS;
DROP TABLE PlaySessionPlayers;
DROP TABLE NonDigitalMaterials;
DROP TABLE DevelopGames;
DROP TABLE Sells;
DROP TABLE Has;
DROP TABLE Requires;
DROP TABLE Provides;
DROP TABLE Hires;
DROP TABLE Rates;
DROP TABLE PlaySessions;
DROP TABLE ExpansionsGames;
DROP TABLE Digital;
DROP TABLE NonDigital;
DROP TABLE Critics2;
DROP TABLE Critics1;
DROP TABLE Platform2;
DROP TABLE Games;
DROP TABLE Players;
DROP TABLE Materials;
DROP TABLE Critics3;
DROP TABLE Platform1;
DROP TABLE Platform3;
DROP TABLE VisualArtists;
DROP TABLE Developers;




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
    title VARCHAR(255) UNIQUE,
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

CREATE TABLE Players (
    playerID VARCHAR(255) PRIMARY KEY,
    playerName VARCHAR(255),
    playerDOB DATE,
    playerSocial VARCHAR(255)
);


CREATE TABLE PlaySessions (
    sessionID VARCHAR(255),
    gameID VARCHAR(255),
    playerID VARCHAR(255),
    sessionLocation VARCHAR(255),
    sessionPlaytime INTEGER, 
    sessionDate DATE, 
    sessionScore INTEGER,
    PRIMARY KEY (sessionID),
    FOREIGN KEY (gameID) REFERENCES Games(gameID) ON DELETE CASCADE,
    FOREIGN KEY (playerID) REFERENCES Players(playerID)
);

-- CREATE TABLE Players1 (
--     sessionID VARCHAR(255),
--     playerID VARCHAR(255),
--     playerSocial VARCHAR(255), 
--     PRIMARY KEY (sessionID, playerID)
-- );

-- CREATE TABLE Players2 (
--     sessionID VARCHAR(255),
--     playerID VARCHAR(255),
--     playerDOB DATE, 
--     PRIMARY KEY (sessionID, playerID),
--     FOREIGN KEY (sessionID, playerID) REFERENCES Players1(sessionID, playerID) ON DELETE CASCADE
-- );

-- CREATE TABLE Players3 (
--     playerSocial VARCHAR(255),
--     playerDOB DATE,
--     playerName VARCHAR(255), 
--     PRIMARY KEY (playerSocial, playerDOB)
-- );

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
    FOREIGN KEY (gameID) REFERENCES Games(gameID) ON DELETE CASCADE,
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

CREATE TABLE PlaySessionPlayers (
    sessionID VARCHAR(255),
    playerID VARCHAR(255),
    PRIMARY KEY (sessionID, playerID),
    FOREIGN KEY (sessionID) REFERENCES PlaySessions(sessionID) ON DELETE CASCADE,
    FOREIGN KEY (playerID) REFERENCES Players(playerID) ON DELETE CASCADE
);

insert into Developers values('WildCards', '123 Vancouver', 100000, 2017);
insert into Developers values('StudioC', '301 Seoul', 200000, 2012);
insert into Developers values('Snails', '9012 SA', 30000, 2011);
insert into Developers values('AppleStudio', '321 Washington DC.', 100000000, 1998);
insert into Developers values('M2', '1441 Amsterdam.', 80000, 2001);

insert into VisualArtists values('Gala', TO_DATE('1998-04-01', 'YYYY-MM-DD'), '302-899-0129', 'Graphic Designer', 'Masters');
insert into VisualArtists values('PinkLady', TO_DATE('2002-01-21', 'YYYY-MM-DD'), '810-298-9903', 'Coloring', 'Bachelor');
insert into VisualArtists values('Fuji', TO_DATE('1987-12-12', 'YYYY-MM-DD'), '231-019-2990', 'Line Drawing', 'Masters');
insert into VisualArtists values('Honeycrisp', TO_DATE('2000-12-03', 'YYYY-MM-DD'), '785-633-0911', 'Photographer', 'HighSchool');
insert into VisualArtists values('RedDelicious', TO_DATE('1998-11-23', 'YYYY-MM-DD'), '610-442-3400', 'Graphic Designer', 'Bachelor');

insert into Games values('1000-234-1234', 'Monopoly', 8, 'Strategy board game');
insert into Games values('1001-234-5678', 'Valorant', 10, 'FPS');
insert into Games values('1002-234-1234', 'Chess', 2, 'Strategy board game');
insert into Games values('1003-234-1234', 'Scrabble', 4, 'Word game');
insert into Games values('1004-234-5678', 'CS:GO', 10, 'FPS');
insert into Games values ('1005-234-5678', 'Among Us', 15, 'Social');
insert into Games values ('1006-234-5678', 'The Sims 4', 1, 'Simulation');
insert into Games values ('1007-234-5678', 'Elden Ring', 1, 'RPG');
insert into Games values ('1008-234-5678', 'Minecraft', 100, 'Sandbox');
insert into Games values ('1009-234-5678', 'League of Legends', 10, 'MOBA');
insert into Games values ('1010-234-5678', 'Genshin Impact', 4, 'RPG');
insert into Games values ('1011-234-5678', 'Star Wars Jedi: Survivor', 1, 'Adventure');


insert into ExpansionsGames values('1000-234-1234', 'Picnic Version', 2018, 18.50, 8);
insert into ExpansionsGames values('1001-234-5678', 'Carnival Version', 2011, 10.99, 10);
insert into ExpansionsGames values('1002-234-1234', 'Marshmallow', 2012, 9.99, 7);
insert into ExpansionsGames values('1003-234-1234', 'Panda Version', 2014, 24.00, 5);
insert into ExpansionsGames values('1004-234-5678', 'Conda Version', 2011, 17.99, 4);

insert into Digital values('1001-234-5678');
insert into Digital values('1004-234-5678');

insert into NonDigital values('1000-234-1234');
insert into NonDigital values('1003-234-1234');
insert into NonDigital values('1002-234-1234');

insert into Platform1 values('Steam', 1234567890);
insert into Platform1 values('Epic Games', 2134559012);

insert into Platform2 values('Steam', 'North America');
insert into Platform2 values('Epic Games', 'Europe');

insert into Platform3 values(1234567890, 'North America');
insert into Platform3 values(2134559012, 'Europe');

insert into Materials values('987-654', 50, 12345678, 'Plastic', 80.00);
insert into Materials values('999-123', 32, 203912341, 'Wood', 50.99);

insert into Critics3 values('Excellent game with amazing visuals!', 'Positive Penny');
insert into Critics3 values('Needs optimization, way too costly and lags a lot.', 'Negative John');

insert into Critics1 values('myAccount1', 'Excellent game with amazing visuals!');
insert into Critics1 values('myAccount2', 'Needs optimization, way too costly and lags a lot.');

insert into Critics2 values('myAccount1', 18);
insert into Critics2 values('myAccount2', 16);


insert into Players values('574883TGC', 'John Smith', TO_DATE('2005-01-01', 'YYYY-MM-DD'), 'gamergame32');
insert into Players values('659831TGC', 'Jane Smith', TO_DATE('2002-04-19', 'YYYY-MM-DD'), 'mygameacc11');

insert into PlaySessions values('1234-5678-1234', '1004-234-5678', '574883TGC', 'Vancouver', 136, TO_DATE('2026-01-04', 'YYYY-MM-DD'), 30);
insert into PlaySessions values('4567-5678-9999', '1004-234-5678', '659831TGC', 'Chilliwack', 81, TO_DATE('2026-01-05', 'YYYY-MM-DD'), 10);
insert into PlaySessions values('7777-1832-6498', '1001-234-5678', '574883TGC', 'Vancouver', 119, TO_DATE('2026-01-05', 'YYYY-MM-DD'), 33);
insert into PlaySessions values('1235-5678-1234', '1007-234-5678', '659831TGC', 'Richmond', 280, TO_DATE('2026-03-12', 'YYYY-MM-DD'), 4200);
insert into PlaySessions values('1236-5678-1234', '1005-234-5678', '659831TGC', 'Shanghai', 30, TO_DATE('2026-03-21', 'YYYY-MM-DD'), 8);
insert into PlaySessions values('1237-5678-1234', '1005-234-5678', '574883TGC', 'Seoul', 20, TO_DATE('2026-03-20', 'YYYY-MM-DD'), 5);
insert into PlaySessions values('1238-5678-1234', '1008-234-5678', '574883TGC', 'Burnaby', 150, TO_DATE('2026-03-15', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1239-5678-1234', '1008-234-5678', '659831TGC', 'Online', 420, TO_DATE('2026-03-18', 'YYYY-MM-DD'), 0);

insert into PlaySessions values('1240-5678-1234', '1000-234-1234', '574883TGC', 'Vancouver', 109, TO_DATE('2026-02-15', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1241-5678-1234', '1002-234-1234', '574883TGC', 'Seattle', 109, TO_DATE('2026-01-06', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1242-5678-1234', '1003-234-1234', '574883TGC', 'Seattle', 109, TO_DATE('2026-01-07', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1243-5678-1234', '1004-234-5678', '574883TGC', 'Toronto', 109, TO_DATE('2026-03-04', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1244-5678-1234', '1006-234-5678', '574883TGC', 'Online', 109, TO_DATE('2026-03-06', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1245-5678-1234', '1007-234-5678', '574883TGC', 'Online', 109, TO_DATE('2026-03-07', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1246-5678-1234', '1009-234-5678', '574883TGC', 'Montreal', 109, TO_DATE('2026-03-11', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1247-5678-1234', '1010-234-5678', '574883TGC', 'Richmond', 109, TO_DATE('2026-03-07', 'YYYY-MM-DD'), 0);
insert into PlaySessions values('1248-5678-1234', '1011-234-5678', '574883TGC', 'Online', 109, TO_DATE('2026-03-07', 'YYYY-MM-DD'), 0);

-- insert into Players1 values('1234-5678-1234', '574883TGC', 'gamergame32');

-- insert into Players2 values('1234-5678-1234', '574883TGC', TO_DATE('2004-03-20', 'YYYY-MM-DD'));

-- insert into Players3 values('gamergame32', TO_DATE('2004-03-20', 'YYYY-MM-DD'), 'John Smith');