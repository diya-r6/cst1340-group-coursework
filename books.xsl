<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" doctype-system="about:legacy-compat"/>

    <xsl:template match="/">
        <html lang="en">
        <head>
            <meta charset="UTF-8"/>
            <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
            <title>Catalogue Table - Le Dodo Bookshop</title>
            <link rel="stylesheet" href="style.css"/>
        </head>
        <body class="caudan-page">

            <header class="site-header">
                <div class="header-inner">
                    <div class="brand-group">
                        <img src="images/logo.jpeg" alt="Le Dodo Bookshop Logo" class="site-logo"/>
                        <div>
                            <h1><xsl:value-of select="bookshop/@name"/></h1>
                            <p class="tagline"><xsl:value-of select="bookshop/@tagline"/> &#8212; <xsl:value-of select="bookshop/@location"/></p>
                        </div>
                    </div>
                    <nav class="main-nav">
                        <a href="index.html">Home</a>
                        <a href="shop.html">Shop</a>
                        <a href="books.xml" class="active">Books Table</a>
                        <a href="account.html">Account</a>
                    </nav>
                </div>
            </header>

            <main class="container">
                <section class="book-page-card">
                    <h2>Mauritius Book Catalogue</h2>
                    <p>
                        Total books in our catalogue: <strong><xsl:value-of select="count(bookshop/book)"/></strong>.
                        All titles are on or about Mauritius across different languages, genres, and publishers.
                    </p>

                    <div class="table-wrap">
                        <table>
                            <caption>Mauritian Books Catalogue (Sorted by Title)</caption>
                            <thead>
                                <tr>
                                    <th>Cover</th>
                                    <th>Title</th>
                                    <th>Author</th>
                                    <th>Publisher</th>
                                    <th>Genre</th>
                                    <th>Language</th>
                                    <th>Format</th>
                                    <th>Year</th>
                                    <th>Price</th>
                                    <th>Stock</th>
                                </tr>
                            </thead>
                            <tbody>
                                <xsl:for-each select="bookshop/book">
                                    <xsl:sort select="title"/>
                                    <tr>
                                        <td>
                                            <img src="{cover}" alt="{title} cover" class="table-thumb"/>
                                        </td>
                                        <td><strong><xsl:value-of select="title"/></strong></td>
                                        <td><xsl:value-of select="author"/></td>
                                        <td><xsl:value-of select="publisher"/></td>
                                        <td><xsl:value-of select="genre"/></td>
                                        <td><xsl:value-of select="language"/></td>
                                        <td><xsl:value-of select="@format"/></td>
                                        <td><xsl:value-of select="year"/></td>
                                        <td>
                                            <xsl:value-of select="price/@currency"/>
                                            <xsl:text> </xsl:text>
                                            <xsl:value-of select="price"/>
                                        </td>
                                        <xsl:choose>
                                            <xsl:when test="@instock = 'yes'">
                                                <td class="instock">In Stock</td>
                                            </xsl:when>
                                            <xsl:otherwise>
                                                <td class="outofstock">Sold Out</td>
                                            </xsl:otherwise>
                                        </xsl:choose>
                                    </tr>
                                </xsl:for-each>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="10">
                                        <strong>Total Catalogue Count:</strong>
                                        <xsl:text> </xsl:text>
                                        <xsl:value-of select="count(bookshop/book)"/>
                                        <xsl:text> books listed</xsl:text>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </section>
            </main>

            <footer class="site-footer">
                <div class="footer-grid">
                    <div>
                        <h3>Le Dodo Bookshop</h3>
                        <p>Caudan Waterfront, Port Louis, Mauritius</p>
                        <p>CST1340 Group Coursework by Diya, Adiyen, Bhumika and Shrishti</p>
                    </div>
                    <div>
                        <h3>Connect With Us</h3>
                        <p>
                            <a href="https://www.facebook.com/share/19uUe2dSv2/" target="_blank" rel="noopener">Facebook</a> |
                            <a href="https://www.instagram.com/le.dodo.bookshop?knvt=MTlmcDRtdnVzbjI0Ng==" target="_blank" rel="noopener">Instagram</a> |
                            Email: le.dodo.bookshop@gmail.com
                        </p>
                    </div>
                </div>
            </footer>

        </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
