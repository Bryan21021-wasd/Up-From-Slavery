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
        <xsl:result-document method="xhtml" indent="yes" href="../docs/theme-percent-output.html"> <!--put in docs-->
                
            
            <html>
                <head><title>Project Themes</title></head>
                <body>
                    <h1>Theme Context</h1>
                    <svg viewBox="0 0 1000 1000">
                        <g transform="translate(150 10)">
                            
                       
                        <xsl:for-each select=".//chapter[@num]"> <!-- Kr this will count each chapter -->
                            <xsl:variable name="chapnum" select="count(preceding::chapter[@num])+1"/>
                            
                            <!--xsl:variable name="education-count" select="count(.//project[@theme='education'])"/--> 
                            <!--xsl:variable name="inequality-count" select="count(.//project[@theme='inequality'])"/-->
                            <xsl:variable name="chapter-length" select="string-length()"/>
                            <xsl:variable name="inequality-length" select=".//project[@theme='inequality']=>string-join()=>string-length()"/>
                            <xsl:variable name="education-length" select=".//project[@theme='education']=>string-join()=>string-length()"/>
                        <xsl:variable name="xmultiplier" select="300"/>
                        
                            <!-- Kr this makes the bars for theme in chapter -->
                            <line x1="0" x2="{$education-length div $chapter-length*$xmultiplier}"
                                y1="{$yspacer*$chapnum}" y2="{$yspacer*$chapnum}"
                                stroke-width="10" stroke="blue"/>
                            <line x1="0" x2="{$inequality-length div $chapter-length*$xmultiplier}"
                                y1="{$yspacer*$chapnum+10}" y2="{$yspacer*$chapnum+10}"
                                stroke-width="10" stroke="green"/>
                            
                            <!--Kr this is labeling chapter num on side of axis-->          
                            <text x="-12" y="{$yspacer*$chapnum+12}" text-anchor="end">
                                <xsl:value-of select="$chapnum"/>
                            </text>
                                    
                            <!-- kr labeling percent count at end of bar fix inequality number round to decimal -->
                            <text x="{$education-length div $chapter-length*$xmultiplier+10}" y="{$yspacer*$chapnum+5}" text-anchor="right">
                                <xsl:value-of select="round($education-length div $chapter-length*100,2)"/></text>
                            <text x="{$inequality-length div $chapter-length*$xmultiplier+10}" y="{$yspacer*$chapnum+16}" text-anchor="right">
                                <xsl:value-of select="round($inequality-length div $chapter-length*100,2)"/></text>
                            
                            
                            
                       </xsl:for-each>
                            
                            <line x1="0" y1="0" x2="0" y2="{count(.//chapter)*$yspacer}" stroke="black" stroke-width="2"/>
                            
                        </g>
                    </svg>
                </body>
            </html>
    </xsl:result-document>
    </xsl:template>
</xsl:stylesheet>