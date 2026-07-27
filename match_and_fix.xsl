<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="3.0"
    xmlns:marc="http://www.loc.gov/MARC21/slim">
    
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <!-- Load CSV XML once -->
    <xsl:variable name="csv" select="doc('match_Libris_ID_test.xml')//row"/>
    
    <!-- Template to strip namespaces -->
    <xsl:template name="strip-ns">
        <xsl:param name="node"/>
        <xsl:element name="{local-name($node)}">
            <xsl:for-each select="$node/@*">
                <xsl:attribute name="{local-name()}"><xsl:value-of select="."/></xsl:attribute>
            </xsl:for-each>
            <xsl:for-each select="$node/node()">
                <xsl:choose>
                    <xsl:when test="self::node()[self::element()]">
                        <xsl:call-template name="strip-ns">
                            <xsl:with-param name="node" select="."/>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:copy-of select="."/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:for-each>
        </xsl:element>
    </xsl:template>
    
    <xsl:template match="/">
        <collection>
            <xsl:for-each select="doc('match_text.xml')//marc:record">
                <xsl:variable name="id" select="marc:controlfield[@tag='001']"/>
                <xsl:variable name="match" select="$csv[Column5 = $id]"/>
                <xsl:variable name="old001" select="marc:controlfield[@tag='001']"/>
                <xsl:variable name="old003" select="marc:controlfield[@tag='003']"/>
                
                <record>
                    <!-- Copy all child elements EXCEPT 001 and 003 -->
                    <xsl:for-each select="*[not(self::marc:controlfield[@tag='001'] or self::marc:controlfield[@tag='003'])]">
                        <xsl:call-template name="strip-ns">
                            <xsl:with-param name="node" select="."/>
                        </xsl:call-template>
                    </xsl:for-each>
                                   
                    
                   
                    
                    <!-- Replace 001 based on CSV or "Not found" 
                    <controlfield tag="001">
                        <xsl:choose>
                            <xsl:when test="$match">
                                <xsl:value-of select="replace(normalize-space($match/Column11), '.*/([^/#]+)#.*', '$1')"/>
                            </xsl:when>
                            <xsl:otherwise>Not found</xsl:otherwise>
                        </xsl:choose>
                    </controlfield>-->
                    
                    <controlfield tag="001">
                        
                            <xsl:if test="$match">
                                <xsl:value-of select="$match/Column11"/>
                            </xsl:if>
                           
                    </controlfield>
                    
                    <!-- Always set 003 to SE-LIBR -->
                    <controlfield tag="003">SE-LIBR</controlfield>
                </record>
            </xsl:for-each>
        </collection>
    </xsl:template>
</xsl:stylesheet>
