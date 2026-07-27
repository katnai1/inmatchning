<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:m="http://www.loc.gov/MARC21/slim"
    exclude-result-prefixes="m">
    
    <xsl:template match="/">
        <collection>
            <xsl:for-each select="collection/record[not(@type='Holdings')][normalize-space(controlfield[@tag='001']) != ''][normalize-space(controlfield[@tag='001']) != 'Not found'][position() &gt; 50000 and position() &lt;= 50200]">
                <!-- Copy the bib record -->
                <xsl:copy-of select="."/>
                <!-- Copy the following holdings record - it is in the MARC21 namespace -->
                <xsl:copy-of select="following-sibling::m:record[1][@type='Holdings']"/>
            </xsl:for-each>
        </collection>
    </xsl:template>
    
</xsl:stylesheet>