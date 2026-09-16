import 'dotenv/config';
import pgPromise from 'pg-promise';


const pgp = pgPromise();


const creds = {    
    user: process.env.DB_USER,
    host: process.env.DB_HOST,
    database: process.env.DB_NAME,
    password: process.env.DB_PASSWORD,
    port: Number(process.env.DB_PORT)
}

const db = pgp(`postgres://${creds.user}:${creds.password}@${creds.host}:${creds.port}/${creds.database}`);

const getHerbReagentsByName = async (data) => {
    const nameQuery = data.name;
    console.log(data.name);
    try {
        const herbs = await db.any('SELECT * FROM HERB_REAGENTS WHERE herb_name ILIKE $1', [`${nameQuery}%`]);
        console.log('herbs:');
        console.log(herbs);
        return herbs;
    } catch(e) {
        console.log("ERROR selecting from database in getHerbReagentsByName:", e);
        return null;
    }
}

export {
    getHerbReagentsByName
}