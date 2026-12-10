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
    <xsl:variable name="yspacer" select="50"/>
    <xsl:template match="$UFS">
        <xsl:result-document method="xhtml" indent="yes" href="../docs/theme-percent-output.html">
                
            
            <html>
                <link type="text/css" href="theme-percent.css" rel="stylesheet"/>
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
                    <h1>Pecentage of each Theme in each Chapter</h1>
                    <svg viewBox="0 0 1000 1000">
                        <g transform="translate(150 10)">
                           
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
                            <g transform="translate(-100,400)">
                                <text>Chapter</text>
                            </g>
                       
                        <xsl:for-each select=".//chapter[@num]"> <!-- Kr this will count each chapter -->
                            <xsl:variable name="chapnum" select="count(preceding::chapter[@num])+1"/>
                            
                            
                            <xsl:variable name="chapter-length" select="string-length()"/>
                            <xsl:variable name="inequality-length" select=".//project[@theme='inequality']=>string-join()=>string-length()"/>
                            <xsl:variable name="education-length" select=".//project[@theme='education']=>string-join()=>string-length()"/>
                        <xsl:variable name="xmultiplier" select="500"/>
                        
                            <!-- Kr this makes the bars for theme in chapter -->
                            <line x1="0" x2="{$education-length div $chapter-length*$xmultiplier}"
                                y1="{$yspacer*$chapnum}" y2="{$yspacer*$chapnum}"
                                stroke-width="10" stroke="#1650e9"/>
                            <line x1="0" x2="{$inequality-length div $chapter-length*$xmultiplier}"
                                y1="{$yspacer*$chapnum+10}" y2="{$yspacer*$chapnum+10}"
                                stroke-width="10" stroke="#ecaa13"/>
                            
                            <!--Kr this is labeling chapter num on side of axis-->          
                            <text x="-12" y="{$yspacer*$chapnum+12}" text-anchor="end">
                                <xsl:value-of select="$chapnum"/>
                            </text>
                                    
                            <!-- kr labeling percent count at end of bar fix inequality number round to decimal -->
                            <text x="{$education-length div $chapter-length*$xmultiplier+10}" y="{$yspacer*$chapnum+3}" text-anchor="right">
                                <xsl:value-of select="round($education-length div $chapter-length*100,2)"/>%</text>
                            <text x="{$inequality-length div $chapter-length*$xmultiplier+10}" y="{$yspacer*$chapnum+18}" text-anchor="right">
                                <xsl:value-of select="round($inequality-length div $chapter-length*100,2)"/>%</text>
                            
                            
                            
                       </xsl:for-each>
                            
                            <line x1="0" y1="0" x2="0" y2="{count(.//chapter)*$yspacer}" stroke="black" stroke-width="2"/>
                            
                        </g>
                    </svg>
                    </div>
                </body>
            </html>
    </xsl:result-document>
    </xsl:template>
</xsl:stylesheet>