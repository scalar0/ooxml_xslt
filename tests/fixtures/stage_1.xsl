<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <!-- Integration stage 1 normalizes the fixture root without external values. -->
  <xsl:output omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <normalized><xsl:value-of select="input"/></normalized>
  </xsl:template>
</xsl:stylesheet>
