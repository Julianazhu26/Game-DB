const oracledb = require('oracledb');
const loadEnvFile = require('./utils/envUtil');

const envVariables = loadEnvFile('./.env');

// Database configuration setup. Ensure your .env file has the required database credentials.
const dbConfig = {
    user: envVariables.ORACLE_USER,
    password: envVariables.ORACLE_PASS,
    connectString: `${envVariables.ORACLE_HOST}:${envVariables.ORACLE_PORT}/${envVariables.ORACLE_DBNAME}`,
    poolMin: 1,
    poolMax: 3,
    poolIncrement: 1,
    poolTimeout: 60
};

// initialize connection pool
async function initializeConnectionPool() {
    try {
        await oracledb.createPool(dbConfig);
        console.log('Connection pool started');
    } catch (err) {
        console.error('Initialization error: ' + err.message);
    }
}

async function closePoolAndExit() {
    console.log('\nTerminating');
    try {
        await oracledb.getPool().close(10); // 10 seconds grace period for connections to finish
        console.log('Pool closed');
        process.exit(0);
    } catch (err) {
        console.error(err.message);
        process.exit(1);
    }
}

initializeConnectionPool();

process
    .once('SIGTERM', closePoolAndExit)
    .once('SIGINT', closePoolAndExit);


// ----------------------------------------------------------
// Wrapper to manage OracleDB actions, simplifying connection handling.
async function withOracleDB(action) {
    let connection;
    try {
        connection = await oracledb.getConnection(); // Gets a connection from the default pool 
        return await action(connection);
    } catch (err) {
        console.error(err);
        throw err;
    } finally {
        if (connection) {
            try {
                await connection.close();
            } catch (err) {
                console.error(err);
            }
        }
    }
}


// ----------------------------------------------------------
// Core functions for database operations
// Modify these functions, especially the SQL queries, based on your project's requirements and design.
async function testOracleConnection() {
    return await withOracleDB(async (connection) => {
        return true;
    }).catch(() => {
        return false;
    });
}

async function fetchDemotableFromDb() {
    return await withOracleDB(async (connection) => {
        // We changed DEMOTABLE to authors here!
        const result = await connection.execute('SELECT gameID, title, participantsNum, mechanics FROM Games');
        return result.rows;
    }).catch((err) => {
        console.error(err);
        return [];
    });
}

//insert for digital
async function fetchDigitalDb() {
    return await withOracleDB(async (connection) => {
        // SQL statement 
        const result = await connection.execute(`
            SELECT d.gameID, g.title
            FROM Digital d
            Join Games g ON d.gameID = g.gameID`);
        return result.rows;
    }).catch((err) => {
        console.error(err);
        return [];
    });
}

async function initiateDemotable() {
    return await withOracleDB(async (connection) => {
        try {
            await connection.execute(`DROP TABLE DEMOTABLE`);
        } catch(err) {
            console.log('Table might not exist, proceeding to create...');
        }

        // const result = await connection.execute(`
        //     CREATE TABLE DEMOTABLE (
        //         id NUMBER PRIMARY KEY,
        //         name VARCHAR2(20)
        //     )
        // `);
        return true;
    }).catch(() => {
        return false;
    });
}
//updated
async function insertDemotable(id, title, participants, mechanics) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `INSERT INTO Games (gameId, title, participantsNum, mechanics) VALUES (:gameId, :title, :participantsNum, :mechanics)`,
            { 
                gameId: id, 
                title: title, 
                participantsNum: participants, 
                mechanics: mechanics 
            },
            { autoCommit: true }
        );

        return result.rowsAffected && result.rowsAffected > 0;
    }).catch((err) => {
        //updated
        console.error(err);
        return false;
    });
}

//insertion for digital
async function insertDigital(gameId) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `INSERT INTO Digital (gameID) VALUES (:gameID)`,
            { gameID: gameId },
            { autoCommit: true }
        );
        //note: add on same line
        return { success: true, message: `'${gameId}' added successfully!`};
    }).catch((err) => {
        //updated
        return { success: false, message: "Game ID does not exist in Games yet."};
        // console.error("Error:", err.message);

        // foreign key does not exist 
        // if (err.errorNum == 2291) {
        //     //note: use `` 
        //     return {success: false, message: `The Game ID '${gameId}' does not exist in the Game Table yet.`};
            
        // }
    });
}

//insert player table
async function fetchPlayers() {
    return await withOracleDB(async (connection) => {

        const result = await connection.execute('SELECT playerID, playerName, playerDOB, playerSocial FROM Players');
        return result.rows;
    }).catch((err) => {
        console.error(err);
        return [];
    });
}

async function updateNameDemotable(id, change) {
    return await withOracleDB(async (connection) => {
        const set = [];
        const attr = {id};
        if (change.title) {
            set.push("title = :title");
            attr.title = change.title;
        }

        if (change.participantsNum != null && change.participantsNum !== "") {
            set.push("participantsNum = :participantsNum");
            attr.participantsNum = Number(change.participantsNum);
        }

        if (change.mechanics) {
            set.push("mechanics = :mechanics");
            attr.mechanics= change.mechanics;
        }
        
        if (set.length === 0) 
            return false; // no updates

        const query = `UPDATE Games SET ${set.join(', ')} where gameID=:id`;

        const result = await connection.execute(
            query, attr, {autoCommit: true}
        );

        return result.rowsAffected && result.rowsAffected > 0;
    }).catch((err) => {
        //updated
        console.error(err);
        return false;
    });
}

async function countDemotable() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT Count(*) FROM Games');
        return result.rows[0][0];
    }).catch((err) => {
        //updated
        console.error(err);
        return -1;
    });
}

//delete 
async function deleteGame(id) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `DELETE FROM Games where gameID = :id`,
            {id: id},
            { autoCommit: true }
        );

        return result.rowsAffected && result.rowsAffected > 0;
    }).catch((err) => {
        //updated
        console.error(err);
        return false;
    });
    
}

//projection
async function projectGame(attributes) {
    return await withOracleDB(async (connection) => {

        // put it back together 
        const names = attributes.join(',');
        
        const result = await connection.execute(
            `SELECT ${names} FROM Games`,
            // {id: id},
            // { autoCommit: true }
        );

        return result.rows;
    }).catch((err) => {
        //updated
        console.error(err);
        return false;
    });
    
}

//selection
async function selectGames(searchConditions) {
    return await withOracleDB(async (connection) => {
    const vars = {};
    const where = [];
    useConditions = searchConditions.filter(c => c.value && c.value.trim() !== "");
    useConditions.forEach((cond, k) => {
        const key = `val${k}`;
        where.push(`${cond.attr} ${cond.op} :${key}`);

        if (cond.attr === "participantsNum") {
            vars[key] = Number(cond.value);
        } else {
            vars[key] = cond.op === "LIKE"
            ? `%${cond.value}%` : cond.value;
        }

        if (k !== useConditions.length-1 && cond.logic) {
            where.push(cond.logic);
        }
    });

    let query =  "SELECT * FROM Games";
    if (where.length > 0) {
        query += " WHERE " + where.join(" ");
    }
    console.log(query, vars);

    const result = await connection.execute(query, vars);
    return result.rows;
    }).catch((err) => {
        //updated
        console.error(err);
        return false;
    });
    
}

async function joinExpansion(attr, op, filter) {
    return await withOracleDB(async (connection) => {
        const key = "val";
        const vars = {};
        // if (!attr) throw new Error("undefined attr");
        if (attr.includes("releaseYear")) {
            vars[key] = Number(filter);
        } else {
            vars[key]= op === "LIKE" ? `%${filter}%` : filter;
        }
        const query = `SELECT g.gameID, g.title, g.participantsNum, g.mechanics, 
        e.versionName, e.releaseYear, e.expansionprice, e.expansionRating
            FROM Games g
            JOIN ExpansionsGames e ON g.gameID = e.gameID
            WHERE ${attr} ${op} :${key}`;

        const result = await connection.execute(query,vars);
        return result.rows;
    }).catch((err) => {
        console.error(err);
        return false;
    });
}

async function playtimeCalc(group) {
    return await withOracleDB(async (connection) => {
        let query = "";
        if (group === "player") {
            query = `SELECT p.playerName,
                        MIN(s.sessionPlaytime) as minTime,
                        AVG(s.sessionPlaytime) as avgTime,
                        MAX(s.sessionPlaytime) as maxtime
                    FROM Players p
                    JOIN PlaySessions s ON s.playerID = p.playerID
                    GROUP BY p.playerName`;

            
        } else if (group === "game") {
            query = `SELECT g.title,
                        MIN(s.sessionPlaytime) as minTime,
                        AVG(s.sessionPlaytime) as avgTime,
                        MAX(s.sessionPlaytime) as maxtime
                    FROM Games g
                    JOIN PlaySessions s ON s.gameID = g.gameID
                    GROUP BY g.title`;
        } else {
            throw new Error("Invalid entry");
        }
        const result = await connection.execute(query);
        return result.rows;
    }).catch((err) => {
        console.error(err);
        return false;
    });
}

// aggregation with having(doing this on average playtime)
async function havingAvgPlaytime(avgTime) {
    return await withOracleDB(async (connection) => {
        // let query = "";

        const result = await connection.execute(`
            SELECT g.title, MIN(sessionPlaytime),  AVG(s.sessionPlaytime), MAX(sessionPlaytime)
            FROM Games g
            INNER JOIN PlaySessions s ON g.gameID = s.gameID
            GROUP BY g.title
            HAVING AVG(s.sessionPlaytime) > :avgTime`,
            { avgTime: Number(avgTime) }
        
        );

        return result.rows;
    }).catch((err) => {
        console.error("Error in filtering", err);
        return false;
    });
}

//nest aggregation with group by 
async function nestedAgg() {
    return await withOracleDB(async (connection) => {
        // let query = "";

        const result = await connection.execute(`
            SELECT g.title, AVG(s.sessionPlaytime)
            FROM GAMES g
            JOIN PlaySessions s ON g.gameID = s.gameID
            GROUP BY g.title
            HAVING AVG(s.sessionPlaytime) = (
                    SELECT MAX(AVG(s2.sessionPlaytime))
                    FROM PlaySessions s2
                    GROUP BY s2.gameID)`
        
        );

        return result.rows;
    }).catch((err) => {
        console.error("Error in filtering", err);
        return false;
    });
}

// division
async function division() {
    return await withOracleDB(async (connection) => {

        const result = await connection.execute(`
            SELECT p.playerID, p.playerName
            FROM Players p
            WHERE NOT EXISTS (
                SELECT g.gameID
                FROM Games g
                WHERE NOT EXISTS (
                    SELECT 1
                    FROM PlaySessions s
                    WHERE p.playerID = s.playerID
                    AND s.gameID = g.gameID)
                    )`
        
        );

        return result.rows;
    }).catch((err) => {
        console.error("Error in division", err);
        return false;
    });
}





module.exports = {
    testOracleConnection,
    fetchDemotableFromDb,
    initiateDemotable, 
    insertDemotable, 
    updateNameDemotable, 
    countDemotable,

    //updated ones
    insertDigital,
    fetchDigitalDb,
    //delete
    deleteGame,
    //projection
    projectGame,
    //selection
    selectGames,
    //join
    joinExpansion,
    //group by aggregation
    fetchPlayers,
    playtimeCalc,
    //having aggregation
    havingAvgPlaytime,
    //nested aggregation
    nestedAgg,
    division
};