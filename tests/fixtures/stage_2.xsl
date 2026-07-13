<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <!-- Integration stage 2 proves that stage behavior is completely predefined. -->
  <xsl:output omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <parameterized><xsl:value-of select="concat(normalized, ' plus ')"/></parameterized>
  </xsl:template>
</xsl:stylesheet>
