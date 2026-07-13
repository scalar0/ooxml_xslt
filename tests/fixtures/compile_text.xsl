<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:text="urn:ooxml-xslt:wordml:text"
  exclude-result-prefixes="text">
  <!-- Compiles the text library closure and exercises line-break rendering. -->
  <xsl:include href="urn:ooxml-xslt:wordml:text:1" />
  <xsl:template match="/">
    <xsl:call-template name="text:render-plain-text-with-line-breaks">
      <xsl:with-param name="text" select="'First&#10;Second'" />
    </xsl:call-template>
  </xsl:template>
</xsl:stylesheet>