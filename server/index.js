import express from 'express';
import cors from 'cors';
import {matchedData, validationResult, query} from 'express-validator';

const app = express();
const port = 3000;

app.use(cors({origin: "http://localhost:5173"}));

app.use(express.json());
app.use(
    express.urlencoded({
        extended: true
    })
);

app.get('/', (request, response) => {
    response.json({info: 'Node.js, Express, and Postgres API'})
});

app.get('/api/herb', 
    query("name").trim().notEmpty().escape().withMessage("Query cannot be empty"), 
async function(req, res, next){
    console.log("Sending placeholder response");
    res.status(200).json({"result": [{id: 1, name: "kingsblood", skill: 100}, {id: 2, name: "gromsblood", skill: 200}]});
}
);

app.listen(port, ()=> {
    console.log(`App running on port ${port}.`)
});