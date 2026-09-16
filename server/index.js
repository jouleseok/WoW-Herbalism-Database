import express from 'express';
import cors from 'cors';
import {matchedData, validationResult, query} from 'express-validator';
import * as db from './queries.js';


const app = express();
const port = 3000;

app.use(cors({origin: "http://localhost:5173"}));

app.use(express.json());
app.use(
    express.urlencoded({
        extended: true
    })
);

app.get('/api/herb', 
    query("name").trim().notEmpty().escape().withMessage("Query cannot be empty"), 
async function(req, res, next){
    let vResult = validationResult(req);
    let data = {};
    if(!vResult.isEmpty()) {
        console.log(vResult.array());
        res.status(400).json({error: "Query cannot be empty"});
        return;
    }else {
        data = matchedData(req, { includeOptionals: true });
        console.log("data:");
        console.log(data);
    }


    const result = await db.getHerbReagentsByName(data);
    if(!result) {
        res.status(400).json({error:"Error executing database query"});
    } else if(result.length === 0) {
        res.status(200).json({"result": []});
    } else {
        console.log('/api/herb response: sending JSON representation of search results');
        res.status(200).json({"result": result});
    }



    // console.log("Sending placeholder response");
    // res.status(200).json({"result": [{id: 1, name: "kingsblood", skill: 100}, {id: 2, name: "gromsblood", skill: 200}]});
}
);

app.listen(port, ()=> {
    console.log(`App running on port ${port}.`)
});