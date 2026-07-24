<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:block="urn:ooxml-xslt:wordml:controlled-blocks"
  xmlns:cc="urn:ooxml-xslt:wordml:content-controls"
  xmlns:style="urn:ooxml-xslt:wordml:styles"
  xmlns:text="urn:ooxml-xslt:wordml:text"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  exclude-result-prefixes="block cc style text xs">

  <!--
    Reusable controlled paragraph/block constructors.

    Includes:
      - heading-like paragraph with style + content control + text rendering.
      - page-break paragraph utility for section orchestration.
  -->

  <xsl:import href="urn:ooxml-xslt:wordml:content-controls:1" />
  <xsl:import href="urn:ooxml-xslt:wordml:styles:1" />
  <xsl:import href="urn:ooxml-xslt:wordml:text:1" />

  <xsl:template name="block:emit-heading-control-paragraph">
    <xsl:param name="style-key" as="xs:string" />
    <xsl:param name="id" as="xs:string" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:param name="text" as="xs:string" select="''" />
    <xsl:param name="enable-references" as="xs:boolean" select="true()" />

    <w:p>
      <w:pPr>
        <xsl:call-template name="style:emit-paragraph-style">
          <xsl:with-param name="key" select="$style-key" />
        </xsl:call-template>
      </w:pPr>
      <w:sdt>
        <xsl:call-template name="cc:emit-rich-text-properties">
          <xsl:with-param name="id" select="$id" />
          <xsl:with-param name="name" select="$name" />
          <xsl:with-param name="tag-suffix" select="$tag-suffix" />
        </xsl:call-template>
        <w:sdtContent>
          <xsl:call-template name="text:render-segments">
            <xsl:with-param name="text" select="translate($text, '&#13;', '')" />
            <xsl:with-param name="enable-references" select="$enable-references" />
          </xsl:call-template>
        </w:sdtContent>
      </w:sdt>
    </w:p>
  </xsl:template>

  <xsl:template name="block:emit-page-break-paragraph">
    <w:p>
      <w:r>
        <w:br w:type="page" />
      </w:r>
    </w:p>
  </xsl:template>

</xsl:stylesheet>