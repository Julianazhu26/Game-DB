/*
 * These functions below are for various webpage functionalities. 
 * Each function serves to process data on the frontend:
 *      - Before sending requests to the backend.
 *      - After receiving responses from the backend.
 * 
 * To tailor them to your specific needs,
 * adjust or expand these functions to match both your 
 *   backend endpoints 
 * and 
 *   HTML structure.
 * 
 */

// FRONTEND!!!!!!! 


// This function checks the database connection and updates its status on the frontend.
async function checkDbConnection() {
    const statusElem = document.getElementById('dbStatus');
    const loadingGifElem = document.getElementById('loadingGif');

    const response = await fetch('/check-db-connection', {
        method: "GET"
    });

    // Hide the loading GIF once the response is received.
    loadingGifElem.style.display = 'none';
    // Display the statusElem's text in the placeholder.
    statusElem.style.display = 'inline';

    response.text()
    .then((text) => {
        statusElem.textContent = text;
    })
    .catch((error) => {
        statusElem.textContent = 'connection timed out';  // Adjust error handling if required.
    });
}

// Fetches data from the demotable and displays it.
async function fetchAndDisplayUsers() {
    const tableElement = document.getElementById('demotable');
    const tableBody = tableElement.querySelector('tbody');

    const response = await fetch('/demotable', {
        method: 'GET'
    });

    const responseData = await response.json();
    const demotableContent = responseData.data;

    // Always clear old, already fetched data before new fetching process.
    if (tableBody) {
        tableBody.innerHTML = '';
    }

    demotableContent.forEach(user => {
        const row = tableBody.insertRow();
        user.forEach((field, index) => {
            const cell = row.insertCell(index);
            cell.textContent = field;
        });
    });
}

//fetch for digital table
async function fetchDigitalTable() {
    const tableElement = document.getElementById('digitalTable');
    const tableBody = tableElement.querySelector('tbody');

    const response = await fetch('/digital-table');
    const responseData = await response.json();
    const demotableContent = responseData.data;

    // Always clear old, already fetched data before new fetching process.
    if (tableBody) {
        tableBody.innerHTML = '';
    }

    demotableContent.forEach(user => {
        const row = tableBody.insertRow();
        user.forEach((field, index) => {
            const cell = row.insertCell(index);
            cell.textContent = field;
        });
    });
}


// This function resets or initializes the demotable.
async function resetDemotable() {
    const response = await fetch("/initiate-demotable", {
        method: 'POST'
    });
    const responseData = await response.json();

    if (responseData.success) {
        const messageElement = document.getElementById('resetResultMsg');
        messageElement.textContent = "demotable initiated successfully!";
        fetchTableData();
    } else {
        alert("Error initiating table!");
    }
}

// Inserts new records into the demotable.
async function insertDemotable(event) {
    event.preventDefault();

    // added values according to html
    const idValue = document.getElementById('insertId').value;
    const titleValue = document.getElementById('insertTitle').value;
    const participantsValue = document.getElementById('insertParticipants').value;
    const mechanicsValue = document.getElementById('insertMechanics').value;

    const response = await fetch('/insert-demotable', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },

        //updated 
        body: JSON.stringify({
            id: idValue,
            title: titleValue,
            participants: participantsValue,
            mechanics: mechanicsValue
        })
    });

    const responseData = await response.json();
    const messageElement = document.getElementById('insertResultMsg');

    if (responseData.success) {
        messageElement.textContent = "Data inserted successfully!";
        fetchTableData();
    } else {
        messageElement.textContent = "Error inserting data, please check that the game ID or title doesn't already exist!";
    }
}

// insertion for digital 
async function insertDigital(event) {
    event.preventDefault();

    // added values according to html
    const idValue = document.getElementById('insertDigitalID').value;
    

    const response = await fetch('/insert-digital', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },

        //updated 
        body: JSON.stringify({
            gameId: idValue
        })
    });

    const responseData = await response.json();
    const messageElement = document.getElementById('insertDigitalResultMsg');

    
    if (responseData.success) {
        messageElement.textContent = "Data inserted successfully!";
        fetchTableData();
    } else {
        messageElement.textContent = "Error inserting data!";
    }
}

// Updates names in the demotable.
async function updateNameDemotable(event) {
    event.preventDefault();

    //updated 
    const gameID = document.getElementById('updateGameID').value;
    const newTitle = document.getElementById('updateNewTitle').value || null;
    const newParNum = document.getElementById('updateParNum').value || null;
    const newMech = document.getElementById('updateMechanics').value || null;

    const response = await fetch('/update-name-demotable', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            //updated
            id: gameID,
            title: newTitle,
            participantsNum: newParNum,
            mechanics: newMech
        })
    });

    const responseData = await response.json();
    const messageElement = document.getElementById('updateNameResultMsg');

    if (responseData.success) {
        messageElement.textContent = "Game updated successfully!";
        messageElement.style.color = "green";
        fetchTableData();
    } else {
        messageElement.textContent = "Error updating game!";
        messageElement.style.color = "red";
    }
}

// Counts rows in the demotable.
// Modify the function accordingly if using different aggregate functions or procedures.
async function countDemotable() {
    
    
    const response = await fetch("/count-demotable", {
        method: 'GET'
    });

    const responseData = await response.json();
    const messageElement = document.getElementById('countResultMsg');

    if (responseData.success) {
        const tupleCount = responseData.count;
        messageElement.textContent = `You have ${tupleCount} Games!`;
    } else {
        alert("Error in count games!");
    }
}

//delete
async function deleteGame(event) {
    event.preventDefault();

     // get id 
    const idDelete = document.getElementById('deleteGameID').value;

    const response = await fetch("/delete-game", {
        method: 'DELETE',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            id: idDelete
        })
    });

    const responseData = await response.json();
    const messageElement = document.getElementById('deleteGameResultMsg');

    if (responseData.success) {
        // const tupleCount = responseData.count;
        messageElement.textContent = `This game has been deleted!`;
        fetchTableData();
    } else {
        messageElement.textContent = "Error deleting game! Are you sure this game ID exists?";
    }
}

//projection 
async function projectGame(event) {
    event.preventDefault();

     // get the attributes to project 
    const attributes = document.getElementById('projectionAttributes').value;

    const array = attributes.split(',');
    const table = [];

    // loop for cleaning up the input table for later 
    for(let i = 0; i < array.length; i++){
        table.push(array[i].trim());
    }

    //communication 
    const response = await fetch("/project-game", {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            attributes: table
        })
    });

    //response 
    const responseData = await response.json();
    // const messageElement = document.getElementById('deleteGameResultMsg');
    // selected attributes to include
    const newA = document.getElementById("projectionColumns");
    const newB = document.querySelector("#projectionTable tbody");
    const messageElement = document.getElementById("projectionResultMsg");

    //make the game table empty 
    newA.innerHTML = "";
    newB.innerHTML = "";


    //result 
    if (responseData.success) {
        // const tupleCount = responseData.count;
        
        //build table when successfully selected certain attributes
        for(let a = 0; a < table.length; a++) {
            const th = document.createElement("th");
            th.textContent = table[a];
            newA.appendChild(th);
        }

        //create new rows 
        for(let b = 0; b < responseData.data.length; b++) {
            const rowInfo = responseData.data[b];
            const info = newB.insertRow();

            //fill the correct info 
            for(let c = 0; c < rowInfo.length; c++) {
                const box = info.insertCell();
                box.textContent = rowInfo[c];
        }
        }
        

        //success message
        messageElement.textContent = `Attributes successfully selected!`;
        // fetchTableData();
    } else {
        messageElement.textContent = "Error selecting attributes! ";
    }
}

// helper function for selection
function addCondition() {
    const filt = document.getElementById("filters");
    const div = document.createElement('div');
    div.className = "filter-row";
    div.innerHTML = `
        <br>
        <select class = "attr">
            <option value = "title"> Title </option>
            <option value = "participantsNum"> Participants </option>
            <option value = "mechanics"> Mechanics </option>
        </select>

        <select class = "op">
            <option value="="> = </option>
            <option value="<"> < </option>
            <option value=">"> > </option>
            <option value="LIKE"> Like </option>
        </select>
        
        <input class = "value" type = "text" placeholder = "Enter attribute value">
        <select class = "logic">
            <option value = "AND"> + AND </option>
            <option value = "OR"> + OR </option>
        </select>`;
        filt.appendChild(div);
}

// function to clear filters and return whole table
function clearFilter() {
    const filt = document.getElementById("filters");
    filt.innerHTML = "";
    fetchTableData();

    const messageElement = document.getElementById("selectionResultMsg");
    messageElement.textContent = "Filters cleared!";
}

async function selectGames() {
    const rows = document.querySelectorAll("#filters .filter-row");

    const searchConditions = [];

    rows.forEach((row, index) => {
        const value = row.querySelector('.value').value.trim();
        if (!value) return;
        const attr = row.querySelector('.attr').value;
        const op = row.querySelector('.op').value;
        const logic = index < rows.length - 1 ? row.querySelector('.logic').value : null;

        searchConditions.push({
            attr, op, value, logic
        });
    });

    const response = await fetch("/select-game", {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            searchConditions
        })
    });

    const responseData = await response.json();
    const table = document.querySelector("#demotable tbody");
    table.innerHTML = "";
    const messageElement = document.getElementById("selectionResultMsg");
    if (responseData.success) {
        table.innerHTML = "";
        responseData.data.forEach(row => {
            const elm = table.insertRow();
            row.forEach((dat, i) => {
                const obs = elm.insertCell(i);
                obs.textContent = dat;
            });
        })
    } else {
        messageElement.textContent = "Search failed!";
        messageElement.style.color = "red";
    }


}

async function joinExpansion() {
    const filter = document.getElementById('joinBy').value;
    const attr = document.getElementById('joinAttr').value;
    const op = document.getElementById('joinOp').value;

    const response = await fetch("/join-expansion", {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            attr, op, filter
        })
    });

    const responseData = await response.json();
    const table = document.querySelector("#expansionTable tbody");
    const messageElement = document.getElementById('joinResultMsg');
    table.innerHTML = "";
    if (responseData.success ) {
        responseData.data.forEach(row => {
            const elm = table.insertRow();
            row.forEach((dat, i) => {
                const obs = elm.insertCell(i);
                obs.textContent = dat;
            });
        });
        
        messageElement.textContent = `Join completed!`;
        fetchTableData()
    } else {
        messageElement.textContent = "Join failed!";
    }
}


// helper function for UI
function showSection(id) {
    if (!Array.isArray(id)) id = [id];
    document.querySelectorAll('.optionButtons').forEach(section => {
        section.style.display = 'none';
    });

    id.forEach(i => {
        const sect = document.getElementById(i);
        if (!sect) return;
        if(sect) sect.style.display = "block";
    }

    );
}

async function fetchPlayers() {
    const tableElement = document.getElementById('playerTable');
    const tableBody = tableElement.querySelector('tbody');

    const response = await fetch('/playerTable', {
        method: 'GET'
    });

    const responseData = await response.json();
    const demotableContent = responseData.data;

    // Always clear old, already fetched data before new fetching process.
    if (tableBody) {
        tableBody.innerHTML = '';
    }

    demotableContent.forEach(user => {
        const row = tableBody.insertRow();
        user.forEach((field, index) => {
            const cell = row.insertCell(index);
            cell.textContent = field;
        });
    });
}

async function playtimeCalc(group) {
    const response = await fetch(`/aggregate-groupby/${group}`,
   { method: 'GET'});
    const responseData  = await response.json();

    const table = document.querySelector("#playtimeTable tbody");
    table.innerHTML = "";
    const messageElement = document.getElementById("playtimeResultMsg");
    if (responseData.success ) {
        table.innerHTML = "";
        responseData.data.forEach(row => {
            const elm = table.insertRow();
            row.forEach((dat, i) => {
                const obs = elm.insertCell(i);
                obs.textContent = dat;
            });
        });
        messageElement.textContent = "Successful grouping!";
        messageElement.style.color = "green";


} else {
    messageElement.textContent = "Failed to group!";
    messageElement.style.color = "red";
}
}

//having aggregation
async function fetchHaving() {
    
    //from html 
    const frontTime = document.getElementById('time').value;
    const messageElement = document.getElementById("havingResultMsg");

    const response = await fetch("/aggregate-having", {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            avgTime : frontTime
        })
    });

    const responseData  = await response.json();
    const table = document.querySelector("#playtimeTable tbody");
    table.innerHTML = "";

    if (responseData.success ) {
        table.innerHTML = "";
        responseData.data.forEach(row => {
            const elm = table.insertRow();
            row.forEach(time => {
                const obs = elm.insertCell();
                obs.textContent = (typeof time === 'number') ? time.toFixed(2) : time;
            });
        });
        messageElement.textContent = "Filter by average play time completed!";
        messageElement.style.color = "green";


} else {
    messageElement.textContent = "Filter by average play time failed!";
    messageElement.style.color = "red";
}
}

//nested aggregation 
async function fetchNested() {
    
    //from html 
    // const frontTime = document.getElementById('time').value;
    const messageElement = document.getElementById("nestedResultMsg");

    const response = await fetch("/aggregate-nested", {
        method: 'GET',
        // headers: {
        //     'Content-Type': 'application/json'
        // },
        // body: JSON.stringify({
        //     avgTime : frontTime
        // })
    });

    const responseData  = await response.json();
    const table = document.querySelector("#playtimeTable tbody");
    table.innerHTML = "";

    if (responseData.success ) {
        table.innerHTML = "";
        responseData.data.forEach(row => {
            const elm = table.insertRow();
            row.forEach(time => {
                const obs = elm.insertCell();
                obs.textContent = (typeof time === 'number') ? time.toFixed(2) : time;
            });
        });
        messageElement.textContent = "Game with maximum average playtime found :) ";
        messageElement.style.color = "green";


} else {
    messageElement.textContent = "Failed to find game with maximum average playtime :(";
    messageElement.style.color = "red";
}
}

//division
async function division() {
    
    const messageElement = document.getElementById("divisionResultMsg");

    const response = await fetch("/division", {
        method: 'GET',
    });

    const responseData  = await response.json();
    const table = document.querySelector("#divisionTable tbody");
    table.innerHTML = "";

    if (responseData.success ) {
        table.innerHTML = "";
        responseData.data.forEach(row => {
            const elm = table.insertRow();
            row.forEach((dat, i )=> {
                const obs = elm.insertCell(i);
                obs.textContent = dat;
            });
        });
        messageElement.textContent = "Division completed :)";
        messageElement.style.color = "green";


} else {
    messageElement.textContent = "Division failed :(";
    messageElement.style.color = "red";
}
}

// ---------------------------------------------------------------
// Initializes the webpage functionalities.
// Add or remove event listeners based on the desired functionalities.
window.onload = function() {
    checkDbConnection();
    fetchTableData();
    document.getElementById("resetDemotable").addEventListener("click", resetDemotable);
    document.getElementById("insertDemotable").addEventListener("submit", insertDemotable);
    document.getElementById("updataNameDemotable").addEventListener("submit", updateNameDemotable);
    document.getElementById("countDemotable").addEventListener("click", countDemotable);

    // insert
     document.getElementById("insertDigital").addEventListener("submit", insertDigital);
     //delete
     document.getElementById("deleteGame").addEventListener("submit", deleteGame);
     //projection
     document.getElementById("projectionGame").addEventListener("submit", projectGame);
    //selection
     document.getElementById("filterBy").addEventListener("click", addCondition);
     document.getElementById("selectButton").addEventListener("click", selectGames);
     document.getElementById("clearFilter").addEventListener("click", clearFilter);

     //join
     document.getElementById("joinFilter").addEventListener("click", joinExpansion);

    // group by
    document.getElementById("groupPlayer").addEventListener("click", () => playtimeCalc("player"));
    document.getElementById("groupGame").addEventListener("click", () => playtimeCalc("game"));

    // division
    document.getElementById("divisionButton").addEventListener("click", division);
     // UI sections
     document.getElementById("filtersAndExpansion").addEventListener("click", () => showSection(["projectionSection", "joinSection", "divisionSection"]));
     document.getElementById("inserting").addEventListener("click", () => showSection(["insertSection", "insertDigSection"]));
     document.getElementById("updating").addEventListener("click", () => showSection(["updateSection"]));
     document.getElementById("table").addEventListener("click", () => showSection(["digitalSection"]));
     document.getElementById("deleting").addEventListener("click", () => showSection(["deletion"]));
     document.getElementById("playing").addEventListener("click", () => showSection(["playtimeCalcs"]));

};

// General function to refresh the displayed table data. 
// You can invoke this after any table-modifying operation to keep consistency.
function fetchTableData() {
    fetchAndDisplayUsers();
    fetchDigitalTable();
    fetchPlayers();
}

