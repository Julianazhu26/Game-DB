

CREATE TABLE Developers (
	devName VARCHAR,
	devLocation VARCHAR,
	companyValue INTEGER, 
	yearFounded INTEGER, 
	PRIMARY KEY (devName)) 


CREATE TABLE VisualArtists (
	aName VARCHAR,
	aDOB DATE,
	artistPhoneNum VARCHAR, 
	roles VARCHAR, 
	education VARCHAR,
	PRIMARY KEY (aName, artistPhoneNum)) 

CREATE TABLE Games (
	gameID  VARCHAR,
	title VARCHAR,
	participantsNum  INTEGER, 
	mechanics VARCHAR, 
	PRIMARY KEY (gameID)) 


CREATE TABLE ExpansionsGames (
	gameID  VARCHAR,
	versionName VARCHAR,
	releaseYear INTEGER, 
	expansionPrice FLOAT, 
	expansionRating INTEGER,
	PRIMARY KEY (gameID, versionName),
	FOREIGN KEY (gameID) 
REFERENCES Games
ON DELETE CASCADE)


CREATE TABLE Digital (
	gameID  VARCHAR,
	PRIMARY KEY (gameID),
	FOREIGN KEY (gameID) REFERENCES Games (gameID)
)


CREATE TABLE NonDigital (
	gameID  VARCHAR,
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
	materialID VARCHAR,
	materialNum INTEGER,
	materialProducer INTEGER,
	componentType VARCHAR,
	materialPrice FLOAT,
	PRIMARY KEY (materialID, materialProducer)) 

CREATE TABLE Critics3(
	criticRating VARCHAR,
	criticName VARCHAR,
	PRIMARY KEY (criticRating)) 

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




CREATE TABLE PlaySessions (
	sessionID  VARCHAR,
	sessionLocation VARCHAR,
	sessionPlaytime INTEGER, 
	sessionDate DATE, 
	sessionScore INTEGER,
	PRIMARY KEY (sessionID)) 

CREATE TABLE Players1 (
	sessionID  VARCHAR,
	playerID VARCHAR,
	playerSocial VARCHAR, 
	PRIMARY KEY (sessionID, playerID))

CREATE TABLE Players2 (
	sessionID  VARCHAR,
	playerID VARCHAR,
	playerDOB DATE, 
	PRIMARY KEY (sessionID, playerID),
	FOREIGN KEY (sessionID, playerID) 
REFERENCES Players1
ON DELETE CASCADE)

CREATE TABLE Players3 (
	playerSocial  VARCHAR,
	playerDOB DATE,
	playerName VARCHAR, 
	PRIMARY KEY (playerSocial, playerDOB))


CREATE TABLE Rates (
	gameID  VARCHAR,
	socialMediaHandle VARCHAR,
	PRIMARY KEY (gameID, socialMediaHandle),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (socialMediaHandle) 
REFERENCES Critics1) 

CREATE TABLE Hires (
	devName  VARCHAR,
	aName VARCHAR,
	artistPhoneNum VARCHAR, 
	PRIMARY KEY (devName, aName, artistPhoneNum),
	FOREIGN KEY (devName) 
REFERENCES Developers, 
FOREIGN KEY (aName, artistPhoneNum) 
REFERENCES VisualArtists(aName, artistPhoneNum)) 

CREATE TABLE Provides (
	gameID  VARCHAR,
	platformName VARCHAR,
	PRIMARY KEY (gameID, platformName),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (platformName) 
REFERENCES Platform1) 

CREATE TABLE Requires (
	gameID  VARCHAR,
	materialID VARCHAR,
	materialProducer INTEGER, 
	PRIMARY KEY (gameID, materialID, materialProducer),
	FOREIGN KEY (gameID) 
REFERENCES Games, 
FOREIGN KEY (materialID, materialProducer) 
REFERENCES Materials(materialID, materialProducer)) 

CREATE TABLE Has (
	gameID  VARCHAR,
	sessionID VARCHAR,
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
REFERENCES Platform1) 

CREATE TABLE DevelopGames (
	gameID  VARCHAR,
	devName VARCHAR,
	title  VARCHAR,	
participantsNum INTEGER,
	mechanics VARCHAR, 
	PRIMARY KEY (gameID),
	FOREIGN KEY (devName) 
REFERENCES Developers) 

CREATE TABLE NonDigitalMaterials (
	gameID  VARCHAR,
	materialID VARCHAR,
	materialProducer INTEGER,	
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
values('Gala', '1998-04-01', '302-899-0129', 'Graphic Designer', 'Masters');

insert into VisualArtists 
values('PinkLady', '2002-01-21', '810-298-9903', 'Coloring', 'Bachelor');

insert into VisualArtists 
values('Fuji', '1987-12-12', '231-019-2990', 'Line Drawing', 'Masters');

insert into VisualArtists 
values('Honeycrisp', '2000-12-03', '785-633-0911', 'Photographer', 'HighSchool');

insert into VisualArtists 
values('RedDelicious', '1998-11-23','610-442-3400', 'Graphic Designer', 'Bachelor');

insert into Games 
values
('1000-234-1234', 'Monopoly', 8, 'Roll-and-Move'),
('1001-234-5678', 'Valorant', 10, 'FPS'),
('1002-234-1234', 'Chess', 2, 'Strategy board game'),
('1003-234-1234', 'Scrabble', 4, 'Word game'),
('1004-234-5678', 'CS:GO', 10, 'FPS');

insert into ExpansionsGames 
values('1000-234-1234', 'Picnic Version', 2018, 18.50, 8);

insert into ExpansionsGames 
values('1001-234-5678', 'Carnival Version', 2011, 10.99, 10);

insert into ExpansionsGames 
values('1002-234-1234', 'Marshmallow', 2012, 9.99, 7);

insert into ExpansionsGames 
values('1003-234-1234', 'Panda Version', 2014, 24.00, 5);

insert into ExpansionsGames 
values('1004-234-5678', 'Conda Version', 2011, 17.99, 4);

insert into Digital 
values('1001-234-5678'), ('1004-234-5678');

insert into NonDigital 
values('1000-234-1234'), ('1003-234-1234'), ('1002-234-1234');

insert into Platform1
values('Steam', 1234567890), ('Epic Games', 2134559012);
	

insert into Platform2
values('Steam', 'North America'), ('Epic Games', 'Europe');

insert into Platform3
values(1234567890, 'North America'),(2134559012, 'Europe');

insert into Materials
values('987-654', 50, 12345678, 'Plastic', 80.00),
	('999-123', 32, 203912341, 'Wood', 50.99);

insert into Critics3
values('Excellent game with amazing visuals!', 'Positive Penny'), 
	('Needs optimization, way too costly and lags a lot.', 'Negative John');

insert into Critics1
values('myAccount1', 'Excellent game with amazing visuals!'),
	('myAccount2', 'Needs optimization, way too costly and lags a lot.');

insert into Critics2
values('myAccount1', 18), ('myAccount2', 16);


insert into PlaySessions
values('1234-5678-1234', 'Vancouver', 136, '2026-01-04', 30);

insert into Players1
values('1234-5678-1234', '574883TGC', 'gamergame32');

insert into Players2
values('1234-5678-1234', '574883TGC', '2004-03-20');

insert into Players3
values('gamergame32', '2004-03-20', 'John Smith');