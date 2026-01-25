import Link from "next/link";

function Header() {
    return(
        <>
        <nav>
            <Link href={"/"}>Home</Link>
            <Link href={"/verses"}>Verses</Link>
            <Link href={"/verses/:id"}>New Verse</Link>
            <Link href={"/comments/:id"}>New Comment</Link>
        </nav>
        <h1>Bible Verses Blog</h1>
        </>

    );
}
export default Header;