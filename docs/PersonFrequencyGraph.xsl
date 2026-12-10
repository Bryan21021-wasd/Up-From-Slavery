<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    xmlns="http://www.w3.org/1999/xhtml"
    version="3.0">
    
    <xsl:output method="xhtml" encoding="utf-8" doctype-system="about:legacy-compat" omit-xml-declaration="yes"/>
    
    <xsl:variable name="projSVG" select="document('../xml/Up-From-Slavery.xml')"/>
    
    <xsl:variable name="xspacer" select="40"/>
    <xsl:variable name="yspacer" select="20"/>
    
    <xsl:template match="$projSVG">
        <xsl:result-document method="xhtml" indent="yes" href="PersonFrequencyGraph.html">
            <html>
                <head>
                    <title>Persons in Up From Slavery</title>
                    <link type="text/css" href="start-page.css" rel="stylesheet" />
                    
                    <link type="text/css" href="dropdownMenu.css" rel="stylesheet" />
                </head>
                <body>
                    <hr/>
                    <nav>
                        <div><a href="index.html">Home</a></div>   
                        <div><a href="About.html">About</a></div>
                        <div><a href="readingview.html">Full Text</a></div>
                        <div class="dropdown"><a href="">Graphs and Data</a>
                            <div class="dropdown-content">
                                <a href="project-theme-output.html">Themes Frequency</a>
                                <a href="theme-percent-output.html">Themes Percentage</a>
                                <a href="PersonFrequencyGraph.html">People Frequency</a>
                                <a href="GraphsAndData.html">Historical References</a>
                            </div>
                        </div>
                    </nav>
                    <hr/>
                    <div class="indent">
                    <h1>Persons in each chapter of Up From Slavery, by frequency</h1>
                    <p>Here is a list of all the people in T.Washington's family:<br/>
                        
                        -John H. Washington, brother of Booker T. Washington.<br/>
                        -Mrs. Olivia A. Washington, first wife of Booker T. Washington.<br/>
                        -Mrs. Margaret James Washington, second wife of Booker T. Washington.<br/>
                        -Mother of Booker T. Washington (no name given).<br/>
                        -Maternal uncle of Booker T. Washington (his mother's half-brother, no name given).<br/>
                        -Maternal aunt of Booker T. Washington (his mother's half-sister, no name given).<br/>
                        -Amanda Washington, sister of Booker T. Washington.<br/>
                        -Stepfather of Booker T. Washington (no name given).<br/>
                        -James B. Washington, adopted brother of Booker T. Washington.<br/>
                        -Portia Washington, daughter of Booker T. Washington.<br/>
                        -Booker Taliaferro Washington, elder son of Booker T. Washington.<br/>- Ernest Davidson Washington, younger son of Booker T. Washington.<br/>
                        Below is a scatter plot that shows the numbers of times that most of the people in Booker T. Washington's family are mentioned in each chapter. As the graph shows, the author talks about his family in a pattern. He starts with his family of origin in the beginning, then he doesn't talk about his family at all, eventually he focuses on his family of procreation.</p>
                   
                        <svg viewBox="0 0 1000 1000">
                        <g transform="translate(50,400)">
                            <xsl:for-each select=".//chapter">
                                <xsl:variable name="pers-relation" select=".//person/@relation"/>
                                <xsl:variable name="chapter" select="@n"/>
                                <xsl:variable name="chapNum" select="@num"/>
                                <xsl:for-each-group select=".//person" group-by="@relation">
                                    <xsl:sort select="count(current-group())" order="ascending"/>
                                    <xsl:variable name="pers-frequency" select="count(current-group())"/>
                                    <xsl:if test="@relation='mother'">
                                    <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="7" fill="red" stroke="black" stroke-width="2"/>
                                    </xsl:if>
                                    <xsl:if test="@relation='brother'">
                                        <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="5" fill="orange"/>
                                    </xsl:if>
                                    <xsl:if test="@relation='sister'">
                                        <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="5" fill="green"/>
                                    </xsl:if>
                                    <xsl:if test="@relation='adopted-brother'">
                                        <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="3.5" fill="blue"/>
                                    </xsl:if>
                                    <xsl:if test="@relation='wife'">
                                        <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="5" fill="purple"/>
                                    </xsl:if>
                                    <xsl:if test="@relation='son'">
                                        <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="5" fill="silver"/>
                                    </xsl:if>
                                    <xsl:if test="@relation='daughter'">
                                        <circle cx="{$chapNum*$xspacer}" cy="{-$pers-frequency*$yspacer}" r="5" fill="pink"/>
                                    </xsl:if>
                                    <text x="{$chapNum*$xspacer}" y="20" text-anchor="middle"><xsl:apply-templates select="$chapter"/></text>
                                    
                                </xsl:for-each-group>
                                <text x="650" y="-380">- mother</text>
                                <circle cx="640" cy="-385" r="7" fill="red" stroke="black" stroke-width="2"/>
                                <text x="650" y="-360">- brother</text>
                                <circle cx="640" cy="-365" r="5" fill="orange"/>
                                <text x="650" y="-340">- sister</text>
                                <circle cx="640" cy="-345" r="5" fill="green"/>
                                <text x="650" y="-320">- adopted-brother</text>
                                <circle cx="640" cy="-325" r="3.5" fill="blue"/>
                                <text x="650" y="-300">- wife</text>
                                <circle cx="640" cy="-305" r="5" fill="purple"/>
                                <text x="650" y="-280">- son</text>
                                <circle cx="640" cy="-285" r="5" fill="silver"/>
                                <text x="650" y="-260">- daughter</text>
                                <circle cx="640" cy="-265" r="5" fill="pink"/>
                            </xsl:for-each>
                            <line x1="0" y1="0" x2="0" y2="-400" stroke="blue" stroke-width="1"/>
                            <line x1="0" y1="0" x2="800" y2="0" stroke="blue" stroke-width="1"/>
                            <text x="{-1*$xspacer}" y="{-1*$yspacer +5}">1</text>
                            <text x="{-1*$xspacer}" y="{-2*$yspacer +5}">2</text>
                            <text x="{-1*$xspacer}" y="{-3*$yspacer +5}">3</text>
                            <text x="{-1*$xspacer}" y="{-4*$yspacer +5}">4</text>
                            <text x="{-1*$xspacer}" y="{-5*$yspacer +5}">5</text>
                            <text x="{-1*$xspacer}" y="{-6*$yspacer +5}">6</text>
                            <text x="{-1*$xspacer}" y="{-7*$yspacer +5}">7</text>
                            <text x="{-1*$xspacer}" y="{-8*$yspacer +5}">8</text>
                            <text x="{-1*$xspacer}" y="{-9*$yspacer +5}">9</text>
                            <text x="{-1*$xspacer}" y="{-10*$yspacer +5}">10</text>
                            <text x="{-1*$xspacer}" y="{-11*$yspacer +5}">11</text>
                            <text x="{-1*$xspacer}" y="{-12*$yspacer +5}">12</text>
                            <text x="{-1*$xspacer}" y="{-13*$yspacer +5}">13</text>
                            <text x="{-1*$xspacer}" y="{-14*$yspacer +5}">14</text>
                            <text x="{-1*$xspacer}" y="{-15*$yspacer +5}">15</text>
                            <text x="{-1*$xspacer}" y="{-16*$yspacer +5}">16</text>
                            <text x="{-1*$xspacer}" y="{-17*$yspacer +5}">17</text>
                        </g>
                    </svg>
                    </div>
                </body>
            </html>
        </xsl:result-document>
    </xsl:template>
    
</xsl:stylesheet>