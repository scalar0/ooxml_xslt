<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <!-- Integration stage 3 proves catalog resolution of a predefined document URI. -->
  <xsl:output omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <result><xsl:value-of select="concat(parameterized, document('urn:ooxml-xslt:fixture-resource')/resource)"/></result>
  </xsl:template>
</xsl:stylesheet>
