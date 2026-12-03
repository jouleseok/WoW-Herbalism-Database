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

    const dbResult = await db.getHerbReagentsByName(data);
    if(!dbResult) {
        res.status(400).json({error:"Error executing database query"});
    } else if(dbResult.length === 0) {
        res.status(200).json({"result": []});
    } else {
        console.log('/api/herb response: sending JSON representation of search results');
        
        const result = [];
        for(const r of dbResult) { // g.herb_reagent, h.node_name,  h.herb_skill_req
            result.push({node: r.node_name, name: r.herb_reagent, skill: r.herb_skill_req}); // need to fix skill here
        }

        res.status(200).json({"result": result});
    }



    // console.log("Sending placeholder response");
    // res.status(200).json({"result": [{id: 1, name: "kingsblood", skill: 100}, {id: 2, name: "gromsblood", skill: 200}]});
}
);

app.get('/api/skill',
    query("skill").trim().notEmpty().isInt({min: 0}).toInt().withMessage("Skill must be a non-negative integer"),
async function(req, res, next){
    let vResult = validationResult(req);
    let data = {};
    if(!vResult.isEmpty()) {
        console.log(vResult.array());
        res.status(400).json({error: "Skill must be a non-negative integer"});
        return;
    }else {
        data = matchedData(req, { includeOptionals: true });
        console.log("data:");
        console.log(data);
    }

    const dbResult = await db.getHerbNodesbySkill(data);
    if(!dbResult) {
        res.status(400).json({error:"Error executing database query"});
    } else if(dbResult.length === 0) {
        res.status(200).json({"result": []});
    } else {
        console.log('/api/skill response: sending JSON representation of search results');

        const result = [];
        for(const r of dbResult) { // g.herb_reagent, h.node_name,  h.herb_skill_req
            result.push({node: r.node_name, name: r.herb_reagent, skill: r.herb_skill_req});
        }

        res.status(200).json({"result": result});
    }
}
);

app.listen(port, ()=> {
    console.log(`App running on port ${port}.`)
});