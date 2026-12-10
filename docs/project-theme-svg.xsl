<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns="http://www.w3.org/1999/xhtml"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    
    <xsl:output method="html" encoding="utf-8" doctype-system="about:legacy-compact" omit-xml-declaration="yes"/>
    <xsl:variable name="UFS" select="document('../xml/Up-From-Slavery.xml')"/>
    
    <xsl:variable name="xspacer" select="15"/>
    <xsl:variable name="yspacer" select="40"/>
    
    <xsl:template match="$UFS">
        <xsl:result-document method="xhtml" indent="yes" href="project-theme-output.html">
            
            <html>
                <link type="text/css" href="project-theme.css" rel="stylesheet"/>
                <link type="text/css" href="start-page.css" rel="stylesheet" />
                <link type="text/css" href="dropdownMenu.css" rel="stylesheet" />
                <head><title>Project Themes</title></head>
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
                    <h1>Project Themes Mentioned in Each Chapter</h1> <!-- KR goal is to create a bar graph that lists theme occurances in each chapter -->
                    <svg viewBox="0 0 1000 1000">
                        <g transform="translate(150,12)">
                            <line x1="570" x2="730" y1="-10" y2="-10" stoke-width="1" stroke="black"/>
                            <line x1="570" x2="730" y1="60" y2="60" stroke-width="1" stroke="black"/>
                            <line x1="570" x2="570" y1="-10" y2="60" stroke-width="1" stroke="black"/>
                            <line x1="730" x2="730" y1="-10" y2="60" stroke-width="1" stroke="black"/>
                            <g transform="translate(600,5)"> 
                                <text>Key</text></g>
                                <g transform="translate(600,30)">
                                <text>Education</text>
                                </g>
                                <g transform="translate(600,50)">
                                    <text>Inequality</text>
                            </g>
                            <line x1="680" x2="700" y1="27" y2="27" stroke-width="4" stroke="#1650e9"/>
                            <line x1="680" x2="700" y1="47" y2="47" stroke-width="4" stroke="#ecaa13"/>
                            
                            <xsl:for-each select=".//chapter[@num]">
                                <xsl:variable name="chapnum" select="count(preceding::chapter[@num])+1"/>
                                                                                                                            
                            
                                <!-- local variables=only operating in current group -->
                                <xsl:variable name="education-count" select="count(.//project[@theme='education'])"/>
                                <xsl:variable name="inequality-count" select="count(.//project[@theme='inequality'])"/>
                                
                                <!-- KR this is making the bars of the graph -->
                                <line x1="0" x2="{$xspacer*$education-count}"
                                    y1="{$yspacer*$chapnum}" y2="{$yspacer*$chapnum}"
                                    stroke-width="10" stroke="#1650e9"/>
                                <line x1="0" x2="{$xspacer*$inequality-count}"
                                    y1="{$yspacer*$chapnum+10}" y2="{$yspacer*$chapnum+10}"
                                    stroke-width="10" stroke="#ecaa13"/>
                                
                                <!--Kr this is labeling chapter num on side of axis-->          
                                <text x="-12" y="{$yspacer*$chapnum+12}" text-anchor="end">
                                    <xsl:value-of select="$chapnum"/>
                                </text>
                                
                                <!-- KR this will place the count after each bar -->
                                <text x="{$xspacer*$education-count+10}" y="{$yspacer*$chapnum+5}" text-anchor="right">
                                    <xsl:value-of select="$education-count"/></text>
                                <text x="{$xspacer*$inequality-count+10}" y="{$yspacer*$chapnum+16}" text-anchor="right">
                                    <xsl:value-of select="$inequality-count"/></text>
                                
                            </xsl:for-each>
                            <line x1="0" y1="0" x2="0" y2="{count(.//chapter)*$yspacer}" stroke="black" stroke-width="2"/>
                            <h2> This graph displays the number of times each theme is mentioned in each chapter. As seen in the reading view, sections of text that pertain to education or inequality were marked with theme. Text that was marked as "education" refer to Washington's time as a student and an educator. Text that was marked as "inequality" refer to any instance of inequality Washington faces personally or in general. As Washington faces difference aspects of life, the mentions of each theme fluctuate. For example, in Chapters 11 and 12, Washington is traveling in the Northern part of the country, so his mention of education decreases. </h2>
                        </g>
                    </svg>
                    </div>
                    
                </body>
            </html>
        </xsl:result-document>
    </xsl:template>
</xsl:stylesheet>