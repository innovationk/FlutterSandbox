import dotenv from 'dotenv';
dotenv.config({ path: `.env.${process.env.NODE_ENV}` });
import express from "express";
import bodyParser from "body-parser";
import cors from "cors";

const SIZE_MAX = '50mb';

process.on('SIGINT', function () {
    console.log("\n\nGoodbye!");
    process.exit(0);
});

async function main() {
    console.log("Greetings!\n\n");

    try {
        const server = express();
        server.use(express.urlencoded({ extended: true, limit: SIZE_MAX }));
        server.use(express.json({ limit: SIZE_MAX }));
        server.use(bodyParser.urlencoded({ extended: false }));
        server.use(bodyParser.json());

        server.use(cors({ origin: '*' }));

        // ======= 

        server.post('/login', (req, res) => {
            const { email, password } = req.body;
            if (email && password) {
                res.status(200).json({ token: 'TOKEN-LOREM-IPSUM' });
            } else {
                res.status(401).json({ message: 'Login failed' });
            }
        });

        // ======= 

        const PORT = process.env.PORT || 3000;
        server.listen(PORT, () => {
            console.log(`Backend API is running on port ${PORT}`);
        });

    } catch (err) {
        Logger.write(err.stack);
        throw err;
    }
}
main();