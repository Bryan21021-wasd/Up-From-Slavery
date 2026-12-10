<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    
    <xsl:output method="xhtml" html-version="5" omit-xml-declaration="yes" 
        include-content-type="no" indent="yes"/>
    <!-- KR not sure what the issue is here -->
    
    <xsl:variable name="UFSmarkup" select="document('../xml/Up-From-Slavery.xml')"/>
    <xsl:template match="$UFSmarkup">
        
        
        
        <xsl:result-document method="xhtml" indent="yes" href="../docs/readingview.html">
            
            <html>
                <head><title>Up From Slavery</title>
                <link rel="stylesheet" type="text/css" href="readingview.css"/>
                <link rel="stylesheet" type="text/css" href="dropdownMenu.css"/>
                    <link rel="stylesheet" type="text/css" href="start-page.css"/>
                    <script src="JavaScript-BC/JavaScriptRV.js">/**/</script>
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
                    <div>
                        <button onclick="showTone()">Show/Hide Tones</button>
                        <button onclick="showPeople()">Show/Hide People</button>
                        <button onclick="showHistRefs()">Show/Hide Historical References</button>
                        <button onclick="showProjects()">Show/Hide Projects</button>
                    </div>
                    <ul>
                        <xsl:apply-templates select=".//chapter" mode="toc"/>
                    </ul> <!-- KR This should be making a table of contents of the chapters -->
                    
                    <xsl:apply-templates select=".//chapter"/>
                    <xsl:apply-templates select="/title"/>
                    <xsl:apply-templates select=".//p"/>
                    </div>
                </body>
                
            </html>
        </xsl:result-document>
    </xsl:template>
    
    <xsl:template match="chapter" mode="toc">
        <li><a href="#{title[1]}"><xsl:apply-templates select="title [1]" mode="toc"/></a></li>
    </xsl:template> <!-- This is meant to list the chapter title with the corresponding chapters in the list -->
    
    <xsl:template match="title" mode="toc">
        <xsl:apply-templates/>
    </xsl:template>

           
    <xsl:template match="chapter">
        <div id="{title [1]}"> <a href="#">Back to top</a><xsl:apply-templates/></div>
    </xsl:template>
    
    <xsl:template match="p">
        <p><xsl:apply-templates/></p>
    </xsl:template>
    
    <xsl:template match="title">
        <h2><xsl:apply-templates/></h2>
    </xsl:template>
    <!--To connect the css to the html and let the properties show up.-->
    
    <xsl:template match="person">
        <span class="person"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="project">
        <span class="project"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="HistRef">
        <span class="HistRef"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tone">
        <span class="tone"><xsl:apply-templates/></span>
    </xsl:template>
    
</xsl:stylesheet>