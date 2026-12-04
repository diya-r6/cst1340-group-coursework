# cst1340-group-coursework

Le Dodo Bookshop - a 2-page website for a bookshop in Port Louis, Mauritius.

## Files

| File | What it is | Presented by |
|------|------------|--------------|
| `index.html` | Main page (paragraphs, list, opening times table, contact details) | Diya |
| `style.css` | Stylesheet used by both pages | Bhumika |
| `books.xml` | Book data (the program page) | Adiyen |
| `books.dtd` | DTD that defines the structure of the XML | Shrishti |
| `books.xsl` | XSL stylesheet that displays the XML as a table | Shrishti |

## How to run

Browsers block XSL on local files, so use a local server:

1. Open a terminal in this folder
2. Run `python -m http.server`
3. Open http://localhost:8000/index.html in the browser
