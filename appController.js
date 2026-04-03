const express = require('express');
const appService = require('./appService');

const router = express.Router();

// ----------------------------------------------------------
// API endpoints
// Modify or extend these routes based on your project's needs.
router.get('/check-db-connection', async (req, res) => {
    const isConnect = await appService.testOracleConnection();
    if (isConnect) {
        res.send('connected');
    } else {
        res.send('unable to connect');
    }
});

router.get('/demotable', async (req, res) => {
    const tableContent = await appService.fetchDemotableFromDb();
    res.json({data: tableContent});
});

//digital table
router.get('/digital-table', async (req, res) => {
    const tableContent = await appService.fetchDigitalDb();
    res.json({data: tableContent});
});

router.post("/initiate-demotable", async (req, res) => {
    const initiateResult = await appService.initiateDemotable();
    if (initiateResult) {
        res.json({ success: true });
    } else {
        res.status(500).json({ success: false });
    }
});

//updated
router.post("/insert-demotable", async (req, res) => {
    const { id, title, participants, mechanics } = req.body;
    const insertResult = await appService.insertDemotable(id, title, participants, mechanics);
    if (insertResult) {
        res.json({ success: true });
    } else {
        res.status(500).json({ success: false });
    }
});


//insertion for digital 
router.post("/insert-digital", async (req, res) => {
    const { gameId } = req.body;
    const insertResult = await appService.insertDigital(gameId);

    // if (insertResult) {
    //     res.json({ success: true });
    // } else {
    //     //res.status(500).json({ success: false });
    //     res.json(result); 
    // }
    res.json(insertResult);
});

//updated
router.post("/update-name-demotable", async (req, res) => {
    const {id, title, participantsNum, mechanics} = req.body;
    const change = {title, participantsNum, mechanics};
    const updateResult = await appService.updateNameDemotable(id, change);
    if (updateResult) {
        res.json({ success: true });
    } else {
        res.status(500).json({ success: false });
    }
});

router.get('/count-demotable', async (req, res) => {
    const tableCount = await appService.countDemotable();
    if (tableCount >= 0) {
        res.json({ 
            success: true,  
            count: tableCount
        });
    } else {
        res.status(500).json({ 
            success: false, 
            count: tableCount
        });
    }
});

//delete
router.delete('/delete-game', async (req, res) => {
    const { id } = req.body;
    const deleteResult = await appService.deleteGame(id);

    if (deleteResult) {
        res.json({ success: true });
    } else {
        res.status(500).json({ success: false });
    }
});

//projection
router.post('/project-game', async (req, res) => {
    const { attributes } = req.body;
    const projectionResult = await appService.projectGame(attributes);

    if (projectionResult) {
        res.json({ success: true, data: projectionResult});
    } else {
        res.status(500).json({ success: false });
    }
});

//selection
router.post('/select-game', async (req, res) => {
    const { searchConditions } = req.body;
    const selectionResult = await appService.selectGames(searchConditions);

    if (selectionResult) {
        res.json({ success: true, data: selectionResult});
    } else {
        res.status(500).json({ success: false });
    }
});

//join
router.post('/join-expansion', async (req, res) => {
    const { attr, op, filter } = req.body;
    const joinRes = await appService.joinExpansion(attr, op, filter);

    if (joinRes) {
        res.json({ success: true, data: joinRes});
    } else {
        res.status(500).json({ success: false });
    }
});

// fetch players
router.get('/playerTable', async (req,res) => {
    const tableContent = await appService.fetchPlayers();
    res.json({data: tableContent});
});

//group by aggregation
router.get('/aggregate-groupby/:group', async (req, res) => {
    const group = req.params.group;
    const agg = await appService.playtimeCalc(group);
    if (agg) {
        res.json({ 
            success: true,  
            group: group,
            data: agg
        });
    } else {
        res.status(500).json({ 
            success: false, 
            group: group,
            data: []
        });
    }
});

//having aggregation
router.post('/aggregate-having', async (req, res) => {
    const { avgTime } = req.body;
    const agg = await appService.havingAvgPlaytime(avgTime);
    if (agg) {
        res.json({ 
            success: true,  
            // group: group,
            data: agg
        });
    } else {
        res.status(500).json({ 
            success: false, 
            // group: group,
            data: []
        });
    }
});

//nested aggregation
router.get('/aggregate-nested', async (req, res) => {
    // const { avgTime } = req.body;
    const agg = await appService.nestedAgg();
    if (agg) {
        res.json({ 
            success: true,  
            // group: group,
            data: agg
        });
    } else {
        res.status(500).json({ 
            success: false, 
            // group: group,
            message: "Nested Aggregation Failed!"
        });
    }
});

//division
router.get('/division', async (req, res) => {
    // const { avgTime } = req.body;
    const div = await appService.division();
    if (div) {
        res.json({ 
            success: true,  
            data: div
        });
    } else {
        res.status(500).json({ 
            success: false, 
            message: "Nested Aggregation Failed!"
        });
    }
});


module.exports = router;