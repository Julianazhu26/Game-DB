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
        messageElement.textContent = "Error inserting data!";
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
        messageElement.textContent = `The number of tuples in demotable: ${tupleCount}`;
    } else {
        alert("Error in count demotable!");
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
        messageElement.textContent = "Error deleting game!";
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

};

// General function to refresh the displayed table data. 
// You can invoke this after any table-modifying operation to keep consistency.
function fetchTableData() {
    fetchAndDisplayUsers();
    fetchDigitalTable();
}
