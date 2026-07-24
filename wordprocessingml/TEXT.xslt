<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  xmlns:style="urn:ooxml-xslt:wordml:styles"
  xmlns:text="urn:ooxml-xslt:wordml:text"
  exclude-result-prefixes="style text xs">

  <!--
    Converts plain text and line breaks into WordprocessingML runs and paragraphs.
    Segment rendering is mode-based and can be overridden by downstream modules.

    Extension point:
      - mode text:segment-content renders each logical line segment.
      - default implementation emits preserved text runs.
      - domain modules can override match="text:segment" in that mode to inject
        token-aware rendering (for example bookmark references) without copying
        line-splitting logic.
  -->

  <xsl:include href="urn:ooxml-xslt:wordml:styles:1" />

  <xsl:mode name="text:segment-content" on-no-match="shallow-skip" />

  <xsl:template name="text:emit-preserved-run">
    <xsl:param name="text" as="xs:string" />
    <xsl:if test="string-length($text) &gt; 0">
      <w:r>
        <w:t xml:space="preserve"><xsl:value-of select="$text" /></w:t>
      </w:r>
    </xsl:if>
  </xsl:template>

  <xsl:template match="text:segment" mode="text:segment-content">
    <xsl:param name="enable-references" as="xs:boolean" tunnel="yes" />
    <xsl:call-template name="text:emit-preserved-run">
      <xsl:with-param name="text" select="string(@value)" />
    </xsl:call-template>
  </xsl:template>

  <xsl:template name="text:render-segments">
    <xsl:param name="text" as="xs:string" />
    <xsl:param name="enable-references" as="xs:boolean" select="true()" />
    <xsl:variable name="segments" as="element(text:segment)*">
      <xsl:for-each select="tokenize($text, '&#10;')">
        <text:segment value="{.}" />
      </xsl:for-each>
    </xsl:variable>
    <xsl:for-each select="$segments">
      <xsl:apply-templates select="." mode="text:segment-content">
        <xsl:with-param name="enable-references" select="$enable-references" tunnel="yes" />
      </xsl:apply-templates>
      <xsl:if test="position() != last()">
        <w:r>
          <w:br />
        </w:r>
      </xsl:if>
    </xsl:for-each>
  </xsl:template>

  <xsl:template name="text:render-plain-text-with-line-breaks">
    <xsl:param name="text" as="xs:string" />
    <xsl:call-template name="text:render-segments">
      <xsl:with-param name="text" select="translate($text, '&#13;', '')" />
      <xsl:with-param name="enable-references" select="false()" />
    </xsl:call-template>
  </xsl:template>

  <xsl:template name="text:emit-body-paragraph">
    <xsl:param name="text" as="xs:string" />
    <w:p>
      <w:pPr>
        <xsl:call-template name="style:emit-body-paragraph-properties">
          <xsl:with-param name="alignment" select="''" />
        </xsl:call-template>
      </w:pPr>
      <xsl:call-template name="text:emit-preserved-run">
        <xsl:with-param name="text" select="$text" />
      </xsl:call-template>
    </w:p>
  </xsl:template>

  <xsl:template name="text:render-paragraph-lines">
    <xsl:param name="text" as="xs:string" />
    <xsl:for-each select="tokenize($text, '&#10;')">
      <xsl:call-template name="text:emit-body-paragraph">
        <xsl:with-param name="text" select="." />
      </xsl:call-template>
    </xsl:for-each>
  </xsl:template>

  <xsl:template name="text:render-justification-paragraphs">
    <xsl:param name="text" as="xs:string" />
    <xsl:call-template name="text:render-paragraph-lines">
      <xsl:with-param name="text" select="translate($text, '&#13;', '')" />
    </xsl:call-template>
  </xsl:template>

</xsl:stylesheet>