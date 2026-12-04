<?xml version="1.0" encoding="UTF-8"?>
<!-- books.xsl - transforms books.xml into an HTML page with a table -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8"/>

    <!-- match the root of the XML document -->
    <xsl:template match="/">
        <html lang="en">
        <head>
            <meta charset="UTF-8"/>
            <title>Le Dodo Bookshop - Our Books</title>
            <!-- use the same stylesheet as the main page -->
            <link rel="stylesheet" href="style.css"/>
        </head>
        <body>

            <header>
                <!-- read the shop name from the bookshop attribute -->
                <h1><xsl:value-of select="bookshop/@name"/></h1>
                <p>Our Books - <xsl:value-of select="bookshop/@location"/></p>
                <nav>
                    <!-- link back to the main HTML page -->
                    <a href="index.html">Home</a> |
                    <a href="books.xml">Our Books</a>
                </nav>
            </header>

            <main>
                <section>
                    <h2>Book List</h2>
                    <p>Total books: <xsl:value-of select="count(bookshop/book)"/></p>

                    <table border="1">
                        <caption>Books available at Le Dodo Bookshop</caption>
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Author</th>
                                <th>Genre</th>
                                <th>Language</th>
                                <th>Year</th>
                                <th>Price</th>
                                <th>In Stock</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- loop through every book, sorted by title -->
                            <xsl:for-each select="bookshop/book">
                                <xsl:sort select="title"/>
                                <tr>
                                    <td><xsl:value-of select="title"/></td>
                                    <td><xsl:value-of select="author"/></td>
                                    <td><xsl:value-of select="genre"/></td>
                                    <td><xsl:value-of select="language"/></td>
                                    <td><xsl:value-of select="year"/></td>
                                    <td>
                                        <xsl:value-of select="price/@currency"/>
                                        <xsl:text> </xsl:text>
                                        <xsl:value-of select="price"/>
                                    </td>
                                    <!-- show a different message depending on the instock attribute -->
                                    <xsl:choose>
                                        <xsl:when test="@instock = 'yes'">
                                            <td class="instock">Yes</td>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <td class="outofstock">Sold out</td>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </section>

                <p><a href="index.html">Back to the home page</a></p>
            </main>

            <footer>
                <p>CST1340 Group Coursework by Diya, Adiyen, Bhumika and Shrishti</p>
            </footer>

        </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
