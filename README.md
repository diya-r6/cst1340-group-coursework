# CST1340 Group Coursework — Le Dodo Bookshop

Le Dodo Bookshop is a Mauritius-focused bookshop website developed using semantic HTML5, CSS3, XML, DTD, XSD, and XSLT without JavaScript. The website showcases Mauritian literature, history, culture, cookbooks, children's books, and educational resources through a responsive multi-page design, XML-powered catalogue, interactive forms, embedded multimedia content, and XML-to-HTML transformation technologies.

---

## Group Members

| Name | Student Number |
|--------|--------|
| Diya | M01125541 |
| Adiyen | M01125512 |
| Bhumika | M01097795 |
| Shrishti | M01083276 |

---

## Key Features

- Multi-page responsive website built with semantic HTML5
- External, embedded, and inline CSS styling techniques
- Featured books showcase and category-based catalogue
- Book order and customer account forms
- Google Maps location embed
- Promotional video embedded using the HTML5 `<video>` element
- XML catalogue containing 18 Mauritian books
- DTD validation for XML structure
- XSD validation for data types and restrictions
- XSLT transformation from XML to HTML
- Responsive design using Flexbox, CSS Grid, and media queries
- CSS hover effects and animations

---

## Project Files

| File | Description |
| :--- | :--- |
| `index.html` | Home page with hero showcase, featured Mauritian books, genres, opening hours, contact details, Google Map, and promotional video |
| `shop.html` | Storefront catalogue organised into three category tables with category jump links and book order form |
| `account.html` | Reader account registration and sign-in forms |
| `coming-soon.html` | Status page displayed on form submission while backend services are under construction |
| `books.xml` | Catalogue of 18 Mauritian books linked to `books.dtd`, `books.xsd`, and `books.xsl` |
| `books.dtd` | Document Type Definition enforcing element sequence and attribute rules for `books.xml` |
| `books.xsd` | XML Schema Definition enforcing strict data types (`xs:gYear`, `xs:decimal`, enumerations) |
| `books.xsl` | XSLT stylesheet transforming `books.xml` into a styled HTML5 catalogue table |
| `style.css` | Shared stylesheet implementing Flexbox, CSS Grid, responsive design, media queries, animations, hover effects, and custom colour themes |
| `images/` | Bookshop logo, background assets, hero illustrations, Google Maps assets, and 18 book cover images |
| `video/` | Promotional video used on the homepage |

---

## Technologies Used

- HTML5
- CSS3
- XML
- DTD
- XSD
- XSLT
- Google Maps Embed
- HTML5 Video

---

## How to Run Locally

Because modern browsers may block local XSL transformations over `file://` URLs, serve the folder over HTTP:

1. Open a terminal inside the project root folder.
2. Run:

```bash
python -m http.server
```

or

```bash
py -m http.server
```

3. Open the following URL in your browser:

```
http://localhost:8000/index.html
```

---

## Coursework Information

Module: CST1340  
Project: Group Coursework  
Institution: Middlesex University Mauritius
