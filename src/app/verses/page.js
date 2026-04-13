// import Link from "next/link";
import { db } from "@/utils/dbConnection.js"

export default async function VersesPage() {
    const { rows } = await db.query(`SELECT * FROM verses`);
    console.log(rows);

    /* return (
        <>
            {rows.map((verse) => {
                return (
                    <ul className="verses">
                        <li key={verse.id}>
                            {verse.reference}
                        </li>
                    </ul>
                );
            })}
        </>
    );*/
}

