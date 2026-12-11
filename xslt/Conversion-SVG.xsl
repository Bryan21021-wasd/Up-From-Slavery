<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns="http://www.w3.org/2000/svg"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    <!--whc: needed to delete the following from the root element:
        xmlns="http://www.w3.org/1999/xhtml" 
    and replace it with:
    xmlns="http://www.w3.org/2000/svg"-->
    
    <!-- create a second/third graph to measure string length or percent of each theme in chapter -->
    
    <!--<xsl:output method="html" encoding="utf-8" doctype-system="about:legacy-compact" omit-xml-declaration="yes"/>-->
    <!--whc: needed to delete above output line; the following one is correct:-->
    <xsl:output method="xml" indent="yes"/>
    <xsl:variable name="UFS" select="document('../xml/Up-From-Slavery.xml')"/><!--whc: I changed the file path because I put the xslt in the xslt folder-->
    
    <xsl:variable name="xspacer" select="15"/>
    <xsl:variable name="yspacer" select="40"/>
    
    <xsl:template match="$UFS">
        <xsl:result-document method="xml" indent="yes" href="../docs/BC-KRGraph-Conversion.svg">
            <!--whc: I changed the file path above because I put the xslt in the xslt folder-->
                    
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
                            <line x1="680" x2="700" y1="27" y2="27" stroke-width="4" stroke="purple"/>
                            <line x1="680" x2="700" y1="47" y2="47" stroke-width="4" stroke="yellow"/>
                            
                            <xsl:for-each select=".//chapter[@num]">
                                <xsl:variable name="chapnum" select="count(preceding::chapter[@num])+1"/>
                                
                                
                                <!-- local variables=only operating in current group -->
                                <xsl:variable name="education-count" select="count(.//project[@theme='education'])"/>
                                <xsl:variable name="inequality-count" select="count(.//project[@theme='inequality'])"/>
                                
                                <!-- KR this is making the bars of the graph -->
                                <line x1="0" x2="{$xspacer*$education-count}"
                                    y1="{$yspacer*$chapnum}" y2="{$yspacer*$chapnum}"
                                    stroke-width="10" stroke="purple"/>
                                <line x1="0" x2="{$xspacer*$inequality-count}"
                                    y1="{$yspacer*$chapnum+10}" y2="{$yspacer*$chapnum+10}"
                                    stroke-width="10" stroke="yellow"/>
                                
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
                            <!--text x1="0" y1="0" x2="0" y2="{count(.//chapter*$yspacer)}"> </text-->
                        </g>
                    </svg>
                    
        </xsl:result-document>
    </xsl:template>
</xsl:stylesheet>