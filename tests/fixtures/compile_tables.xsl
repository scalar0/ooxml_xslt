<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:table="urn:ooxml-xslt:wordml:tables"
  exclude-result-prefixes="table">
  <!-- Compiles the table library closure and exercises its public cell template. -->
  <xsl:include href="urn:ooxml-xslt:wordml:tables:1" />
  <xsl:template match="/">
    <xsl:call-template name="table:emit-static-header-cell">
      <xsl:with-param name="text" select="'Header'" />
      <xsl:with-param name="grid-span" select="2" />
      <xsl:with-param name="width-dxa" select="2400" />
    </xsl:call-template>
  </xsl:template>
</xsl:stylesheet>