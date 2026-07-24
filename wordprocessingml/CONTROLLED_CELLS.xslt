<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:cc="urn:ooxml-xslt:wordml:content-controls"
  xmlns:cell="urn:ooxml-xslt:wordml:controlled-cells"
  xmlns:style="urn:ooxml-xslt:wordml:styles"
  xmlns:text="urn:ooxml-xslt:wordml:text"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  exclude-result-prefixes="cc cell style text xs">

  <!--
    Reusable controlled-cell constructors.

    These templates encapsulate the common pattern:
      paragraph properties + sdt properties + conditional content fallback.
    Callers provide domain semantics through IDs/tags/content nodes.
  -->

  <xsl:import href="urn:ooxml-xslt:wordml:content-controls:1" />
  <xsl:import href="urn:ooxml-xslt:wordml:styles:1" />
  <xsl:import href="urn:ooxml-xslt:wordml:text:1" />

  <xsl:template name="cell:emit-empty-run">
    <w:r>
      <w:t xml:space="preserve"></w:t>
    </w:r>
  </xsl:template>

  <xsl:template name="cell:emit-controlled-cell">
    <xsl:param name="id" as="xs:string" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:param name="alignment" as="xs:string" select="''" />
    <xsl:param name="content" as="node()*" select="()" />
    <xsl:param name="has-content" as="xs:boolean" select="true()" />

    <w:tc>
      <w:p>
        <w:pPr>
          <xsl:call-template name="style:emit-body-paragraph-properties">
            <xsl:with-param name="alignment" select="$alignment" />
          </xsl:call-template>
        </w:pPr>
        <w:sdt>
          <xsl:call-template name="cc:emit-rich-text-properties">
            <xsl:with-param name="id" select="$id" />
            <xsl:with-param name="name" select="$name" />
            <xsl:with-param name="tag-suffix" select="$tag-suffix" />
          </xsl:call-template>
          <w:sdtContent>
            <xsl:choose>
              <xsl:when test="$has-content">
                <xsl:sequence select="$content" />
              </xsl:when>
              <xsl:otherwise>
                <xsl:call-template name="cell:emit-empty-run" />
              </xsl:otherwise>
            </xsl:choose>
          </w:sdtContent>
        </w:sdt>
      </w:p>
    </w:tc>
  </xsl:template>

  <xsl:template name="cell:emit-line-break-text-control-cell">
    <xsl:param name="id" as="xs:string" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:param name="text" as="xs:string" select="''" />
    <xsl:param name="has-content" as="xs:boolean" select="false()" />
    <xsl:param name="alignment" as="xs:string" select="''" />
    <xsl:param name="enable-references" as="xs:boolean" select="true()" />

    <xsl:variable name="content" as="node()*">
      <xsl:call-template name="text:render-segments">
        <xsl:with-param name="text" select="translate($text, '&#13;', '')" />
        <xsl:with-param name="enable-references" select="$enable-references" />
      </xsl:call-template>
    </xsl:variable>

    <xsl:call-template name="cell:emit-controlled-cell">
      <xsl:with-param name="id" select="$id" />
      <xsl:with-param name="name" select="$name" />
      <xsl:with-param name="tag-suffix" select="$tag-suffix" />
      <xsl:with-param name="alignment" select="$alignment" />
      <xsl:with-param name="content" select="$content" />
      <xsl:with-param name="has-content" select="$has-content" />
    </xsl:call-template>
  </xsl:template>

</xsl:stylesheet>