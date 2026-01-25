
import { db } from "@/utils/dbConnection.js";
import Link from "next/link";

async function Verses({ searchParams })  {
    const queryString = await searchParams;
    // const sort = queryString?.sort === "desc" ? "DESC" : "ASC";
    // const { rows } = await db.query(`SELECT * FROM verses ORDER BY reference ${sort}`);
    const { rows } = await db.query(`SELECT * FROM verses`)
    console.log("ROWS:", rows);

    return(
        <>
            {/* <nav className="verse-sort"> */}
                {/* <Link href= "/verses/?sort=asc">Asc</Link> */}
                {/* <Link href="/verses/?sort=desc">Desc</Link> */}
            {/* </nav> */}

            <ul className="verses">
                {rows.map(verse => (
                    <li key={verse.id}>
                        <Link href={`/verses/${verse.id}`}>
                        {verse.reference}
                        </Link>
                    </li>
                ))}
            </ul>
            </>
    );
}
export default Verses;
