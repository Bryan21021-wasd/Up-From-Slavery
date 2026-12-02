<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns="http://www.w3.org/1999/xhtml"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    
    <xsl:output method="html" encoding="utf-8" doctype-system="about:legacy-compact" omit-xml-declaration="yes"/>
    <xsl:variable name="UFS" select="document('../../xml/Up-From-Slavery.xml')"/>
    
    <xsl:variable name="xspacer" select="15"/>
    <xsl:variable name="yspacer" select="40"/>
    <xsl:template match="$UFS">
        <xsl:result-document method="xhtml" indent="yes" href="theme-percent-output.html">
            
            <html>
                <head><title>Project Themes</title></head>
                <body>
                    <h1>Theme Context</h1>
                    <svg viewBox="0 0 1000 1000">
                        
                        <xsl:for-each select=".//chapter[@num]"> <!-- Kr this will count each chapter -->
                            <xsl:variable name="chapnum" select="count(preceding::chapter[@num])+1"/>
                            
                            <!--xsl:variable name="education-count" select="count(.//project[@theme='education'])"/--> 
                            <!--xsl:variable name="inequality-count" select="count(.//project[@theme='inequality'])"/-->
                            <xsl:variable name="chapter-length" select="count(preceding::chapter[string-length()]"/>
                        
                    </svg>
                </body>
            </html>
    
</xsl:stylesheet>