




CREATE TABLE Developers (
	devName VARCHAR,
	devLocation VARCHAR,
	companyValue INTEGER, 
	yearFounded INTEGER, 
	PRIMARY KEY (devName)) 


CREATE TABLE VisualArtists (
	aName VARCHAR,
	aDOB INTEGER,
	artistPhoneNum INTEGER, 
	roles VARCHAR, 
	education VARCHAR,
	PRIMARY KEY (aName, artistPhoneNum)) 

CREATE TABLE ExpansionsGames (
	gameID  INTEGER,
	versionName VARCHAR,
	releaseYear INTEGER, 
	expansionPrice INTEGER, 
	expansionRating INTEGER,
	PRIMARY KEY (gameID, versionName),
	FOREIGN KEY (gameID) 
REFERENCES Games
ON DELETE CASCADE)

CREATE TABLE Games (
	gameID  INTEGER,
	title VARCHAR,
	participantsNum  INTEGER, 
	mechanics VARCHAR, 
	PRIMARY KEY (gameID)) 


CREATE TABLE Digital (
	gameID  INTEGER,
	PRIMARY KEY (gameID),
	FOREIGN KEY (gameID) REFERENCES Games (gameID)
)


CREATE TABLE NonDigital (
	gameID  INTEGER,
	PRIMARY KEY (gameID),
	FOREIGN KEY (gameID) REFERENCES Games (gameID)
) 




CREATE TABLE Platform1 (
	platformName VARCHAR,
	customerSupport INTEGER,
	PRIMARY KEY (platformName)) 

CREATE TABLE Platform2 (
	platformName VARCHAR,
	platformRegion VARCHAR,
	PRIMARY KEY (platformName), 
	FOREIGN KEY (platformName) 
REFERENCES Platform1)

CREATE TABLE Platform3 (
	customerSupport INTEGER,
	platformRegion VARCHAR,
	PRIMARY KEY (customerSupport)) 


CREATE TABLE Materials (
	materialID INTEGER,
	materialNum INTEGER,
	materialProducer INTEGER,
	componentType VARCHAR,
	materialPrice INTEGER,
	PRIMARY KEY (materialID, materialProducer)) 

CREATE TABLE Critics1 (
	socialMediaHandle VARCHAR,
	criticRating VARCHAR,
	PRIMARY KEY (socialMediaHandle), 
	FOREIGN KEY (criticRating)
		REFERENCES Critics3)

CREATE TABLE Critics2 (
	socialMediaHandle VARCHAR,
	ageRestriction INTEGER,
	PRIMARY KEY (socialMediaHandle), 
	FOREIGN KEY (socialMediaHandle)
		REFERENCES Critics1)



CREATE TABLE Critics3(
	criticRating VARCHAR,
	criticName VARCHAR,
	PRIMARY KEY (criticRating)) 


CREATE TABLE PlaySessions (
	sessionID  INTEGER,
	sessionLocation VARCHAR,
	sessionPlaytime INTEGER, 
	sessionDate INTEGER, 
	sessionScore INTEGER,
	PRIMARY KEY (sessionID)) 

CREATE TABLE Players1 (
	sessionID  INTEGER,
	playerID INTEGER,
	playerSocial INTEGER, 
	PRIMARY KEY (sessionID, playerID))

CREATE TABLE Players2 (
	sessionID  INTEGER,
	playerID INTEGER,
	playerDOB INTEGER, 
	PRIMARY KEY (sessionID, playerID),
	FOREIGN KEY (sessionID, playerID) 
REFERENCES Players1
ON DELETE CASCADE)

CREATE TABLE Players3 (
	playerSocial  VARCHAR,
	playerDOB INTEGER,
	playerName VARCHAR, 
	PRIMARY KEY (playerSocial, playerDOB))


CREATE TABLE Rates (
	gameID  INTEGER,
	socialMediaHandle VARCHAR,
	PRIMARY KEY (gameID, socialMediaHandle),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (socialMediaHandle) 
REFERENCES Critics) 

CREATE TABLE Hires (
	devName  INTEGER,
	aName VARCHAR,
	artistPhoneNum INTEGER, 
	PRIMARY KEY (devName, aName, artistPhoneNum),
	FOREIGN KEY (devName) 
REFERENCES Developers, 
FOREIGN KEY (aName) 
REFERENCES VisualArtists,
FOREIGN KEY (artistPhoneNum) 
REFERENCES VisualArtists) 

CREATE TABLE Provides (
	gameID  INTEGER,
	platformName VARCHAR,
	PRIMARY KEY (gameID, platformName),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (platformName) 
REFERENCES Platforms) 

CREATE TABLE Requires (
	gameID  INTEGER,
	materialID INTEGER,
	materialProducer VARCHAR, 
	PRIMARY KEY (gameID, materialID, materialProducer),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (materialID, materialProducer) 
REFERENCES Materials(materialID, materialProducer)) 

CREATE TABLE Has (
	gameID  INTEGER,
	sessionID INTEGER,
	PRIMARY KEY (gameID, sessionID),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (sessionID) 
REFERENCES PlaySessions) 

CREATE TABLE Sells (
	devName  VARCHAR,
	platformName VARCHAR,
	PRIMARY KEY (devName, platformName),
	FOREIGN KEY (devName) 
REFERENCES Developers, 
FOREIGN KEY (platformName) 
REFERENCES Platforms) 

CREATE TABLE DevelopGames (
	gameID  INTEGER,
	devName VARCHAR,
	title  VARCHAR,	
participantsNum INTEGER,
	mechanics VARCHAR, 
	PRIMARY KEY (gameID),
	FOREIGN KEY (devName) 
REFERENCES Developers) 

CREATE TABLE NonDigitalMaterials (
	gameID  INTEGER,
	materialID INTEGER,
	materialProducer VARCHAR,	
	PRIMARY KEY (gameID, materialID, materialProducer),
	FOREIGN KEY (gameID) 
REFERENCES NonDigital, 
FOREIGN KEY (materialID, materialProducer) 
REFERENCES Materials(materialID, materialProducer)) 


insert into Developers 
values('WildCards', '123 Vancouver', 100000, 2017);

insert into Developers 
values('StudioC', '301 Seoul', 200000, 2012);

insert into Developers 
values('Snails', '9012 SA', 30000, 2011);

insert into Developers 
values('AppleStudio', '321 Washington DC.', 100000000, 1998);

insert into Developers 
values('M2', '1441 Amsterdam.', 80000, 2001);

insert into VisualArtists 
values('Gala', 04011998, 3028990129, 'Graphic Designer', 'Masters');

insert into VisualArtists 
values('PinkLady', 01212002, 8102989903, 'Coloring', 'Bachelor');

insert into VisualArtists 
values('Fuji', 12121987, 2310192990, 'Line Drawing', 'Masters');

insert into VisualArtists 
values('Honeycrisp', 03122000, 7856330911, 'Photographer', 'HighSchool');

insert into VisualArtists 
values('RedDelicious', 11231998, 6104423400, 'Graphic Designer', 'Bachelor');

insert into ExpansionsGames 
values('203-12', 'Picnic Version', 2018, 18, 8);

insert into ExpansionsGames 
values('102-09', 'Carnival Version', 2011, 10, 10);

insert into ExpansionsGames 
values('020-10', 'Marshmallow', 2012, 9, 7);

insert into ExpansionsGames 
values('918-11', 'Panda Version', 2014, 24, 5);

insert into ExpansionsGames 
values('234-91', 'Conda Version', 2011, 17, 4);

insert into Games 
values('1000-234-1234', 'Monopoly', 8, 'mechanics');
values('1001-234-5678', 'Valorant', 10, 'mechanics');
values('1002-234-1234', 'Chess', 2, 'mechanics');
values('1003-234-1234', 'Scrabble', 4, 'mechanics');
values('1004-234-5678', 'CS:G0', 10, 'mechanics');

insert into Digital 
values('1001-234-5678')

insert into NonDigital 
values('1000-234-1234')

insert into Platform1
values('Steam', 1234567890)

insert into Platform2
values('Steam', 'North America')

insert into Platform3
values(1234567890, 'North America')

insert into Materials
values('987-654', 50, 12345678, 'Plastic', 80)

insert into Critics1
values('myAccount1', 'Excellent game with amazing visuals!')

insert into Critics2
values('myAccount1', 18)

insert into Critics3
values('Excellent game with amazing visuals!', 'Positive Penny')

insert into PlaySessions
values('1234-5678-1234', 'Vancouver', 136, '2026-01-04', 30)

insert into Players1
values('1234-5678-1234', '574883TGC', 'gamergame32')

insert into Players2
values('1234-5678-1234', '574883TGC', '2004-03-20')

insert into Players3
values('gamergame32', '2004-03-20', 'John Smith')