<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:m="http://www.loc.gov/MARC21/slim"
    exclude-result-prefixes="m">
    
    <xsl:output method="text" encoding="UTF-8"/>
    
    <xsl:template match="m:collection | collection">
        <xsl:text>Libris_id|ISBN|title|type|forlag|Axiell_id</xsl:text>
        <xsl:for-each select="m:record | record">
            
            <xsl:choose>
                <xsl:when test="m:controlfield[@tag='001'] | controlfield[@tag='001']">
                    <xsl:value-of select="m:controlfield[@tag='001'] | controlfield[@tag='001']"/>
                    <xsl:text>|</xsl:text>
                </xsl:when>
                <xsl:otherwise>NA|</xsl:otherwise>
            </xsl:choose>
                
           
            
            <xsl:choose>
                <xsl:when test="m:datafield[@tag='020']/m:subfield[@code='a'] | datafield[@tag='020']/subfield[@code='a']">
                    <xsl:value-of
                        select="
                        translate(
                        (m:datafield[@tag='020']/m:subfield[@code='a'] | datafield[@tag='020']/subfield[@code='a'])[1],
                        '-', ''
                        )"/>
                    <xsl:text>|</xsl:text>
                </xsl:when>
                <xsl:otherwise>NA|</xsl:otherwise>
            </xsl:choose>
            
            <!-- separator printed once, after the choose 
            <xsl:text> | </xsl:text>-->
            
            <!-- Always print the 245 title -->
            <xsl:value-of select="translate(normalize-space(string(m:datafield[@tag='245'] | datafield[@tag='245'])),'/','')"/>
            <xsl:text>|</xsl:text>
            
            <xsl:choose>
                <xsl:when test="m:controlfield[@tag='007']='sd' or m:controlfield[@tag='007']='sd f  g   m'
                    or controlfield[@tag='007']='sd'  or controlfield[@tag='007']='sd f  g   m'">
                    <xsl:text>SoundRecording|</xsl:text>
                </xsl:when>
                <xsl:when test="m:controlfield[@tag='007']='cr'
                    or controlfield[@tag='007']='cr'">
                    <xsl:text>Electronic|</xsl:text>
                </xsl:when>
                <xsl:when test="m:controlfield[@tag='007']='tb' or m:controlfield[@tag='007']='fb'
                    or controlfield[@tag='007']='tb'  or controlfield[@tag='007']='fb'">
                    <xsl:text>Tactile|</xsl:text>
                </xsl:when>
                <xsl:otherwise>Print|</xsl:otherwise>
            </xsl:choose>
            
            <xsl:choose>
                <xsl:when test="m:datafield[@tag='260']/m:subfield[@code='b'] or m:datafield[@tag='264']/m:subfield[@code='b']">
                    <xsl:value-of
                        select="
                        (m:datafield[@tag='260']/m:subfield[@code='b'])"/>
                    <xsl:text>|</xsl:text>
                </xsl:when>
                <xsl:otherwise>NA|</xsl:otherwise>
            </xsl:choose>
           
            
            <xsl:if test= "m:controlfield[@tag='001']">
                <xsl:value-of select="substring-before(m:controlfield[@tag='001'], '-')"/>
            </xsl:if>
            
            <xsl:choose>
                <xsl:when test="
                    m:datafield[@tag='260']/m:subfield[@code='b'][contains(., 'MTM')]
                    and m:datafield[@tag='035']/m:subfield[@code='a'][starts-with(normalize-space(.), 'C')]
                    ">
                    <xsl:value-of select="normalize-space(m:datafield[@tag='035']/m:subfield[@code='a'][starts-with(normalize-space(.), 'C')][1])"/>
                    
                </xsl:when>
                <xsl:otherwise>NA</xsl:otherwise>
            </xsl:choose>
            
            <xsl:text>&#10;</xsl:text>
            
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>