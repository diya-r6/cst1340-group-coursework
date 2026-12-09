# CST1340 Group Coursework — Le Dodo Bookshop

Le Dodo Bookshop — a Mauritius-focused bookshop website built with semantic HTML5, CSS3, XML, DTD, XSD, and XSLT (zero JavaScript).

## Project Files

| File | Description |
| :--- | :--- |
| `index.html` | Home page with hero showcase, featured Mauritian books, genres, opening hours, and contact details |
| `shop.html` | Storefront catalogue organised into 3 category tables with category jump links and book order form |
| `account.html` | Reader account registration and sign-in forms |
| `coming-soon.html` | Status page displayed on form submission while backend services are under construction |
| `books.xml` | Catalogue of 18 Mauritian books linked to `books.dtd`, `books.xsd`, and `books.xsl` |
| `books.dtd` | Document Type Definition enforcing element sequence and attribute rules for `books.xml` |
| `books.xsd` | XML Schema Definition enforcing strict data types (`xs:gYear`, `xs:decimal`, enumerations) |
| `books.xsl` | XSLT stylesheet transforming `books.xml` into a styled HTML5 catalogue table |
| `style.css` | Shared external stylesheet for all HTML and XSLT views |
| `images/` | Bookshop logo, hero illustration, background texture, and 18 book cover images |

## How to Run Locally

Because modern browsers block local XSL transformations over `file://` URLs, serve the folder over HTTP:

1. Open a terminal inside the project root folder.
2. Run `python -m http.server` (or `py -m http.server`).
3. Open `http://localhost:8000/index.html` in your browser.
