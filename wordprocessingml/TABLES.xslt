<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  xmlns:w14="http://schemas.microsoft.com/office/word/2010/wordml"
  xmlns:cc="urn:ooxml-xslt:wordml:content-controls"
  xmlns:style="urn:ooxml-xslt:wordml:styles"
  xmlns:table="urn:ooxml-xslt:wordml:tables"
  exclude-result-prefixes="cc style table xs">

  <!--
    Provides typed table and cell constructors for WordprocessingML output.
    Logical includes supply content-control identity and style templates.

    Scope:
      - generic table/container structure and common header/cell patterns.
      - no domain-specific assumptions about requirement/reference schemas.
  -->

  <xsl:import href="urn:ooxml-xslt:wordml:content-controls:1" />
  <xsl:import href="urn:ooxml-xslt:wordml:styles:1" />

  <xsl:template name="table:emit-standard-properties">
    <xsl:param name="style-key" as="xs:string" select="''" />
    <xsl:param name="no-borders" as="xs:boolean" select="false()" />
    <w:tblPr>
      <xsl:if test="string-length(normalize-space($style-key)) &gt; 0">
        <xsl:call-template name="style:emit-table-style">
          <xsl:with-param name="key" select="$style-key" />
        </xsl:call-template>
      </xsl:if>
      <w:tblW w:w="0" w:type="auto" />
      <w:tblLayout w:type="autofit" />
      <xsl:if test="$no-borders">
        <w:tblBorders>
          <w:top w:val="nil" />
          <w:left w:val="nil" />
          <w:bottom w:val="nil" />
          <w:right w:val="nil" />
          <w:insideH w:val="nil" />
          <w:insideV w:val="nil" />
        </w:tblBorders>
      </xsl:if>
    </w:tblPr>
  </xsl:template>

  <xsl:template name="table:emit-static-header-paragraph">
    <xsl:param name="text" as="xs:string" />
    <w:p>
      <w:pPr>
        <xsl:call-template name="style:emit-body-paragraph-properties">
          <xsl:with-param name="alignment" select="'center'" />
        </xsl:call-template>
      </w:pPr>
      <w:r>
        <w:rPr>
          <xsl:call-template name="style:emit-run-formatting">
            <xsl:with-param name="key" select="'StaticLabelText'" />
          </xsl:call-template>
        </w:rPr>
        <w:t>
          <xsl:value-of select="$text" />
        </w:t>
      </w:r>
    </w:p>
  </xsl:template>

  <xsl:template name="table:emit-static-header-cell">
    <xsl:param name="text" as="xs:string" />
    <xsl:param name="grid-span" as="xs:integer" select="0" />
    <xsl:param name="width-dxa" as="xs:integer" select="0" />
    <w:tc>
      <w:tcPr>
        <xsl:if test="$width-dxa &gt; 0">
          <w:tcW w:w="{$width-dxa}" w:type="dxa" />
        </xsl:if>
        <xsl:if test="$grid-span &gt; 0">
          <w:gridSpan w:val="{$grid-span}" />
        </xsl:if>
        <xsl:call-template name="style:emit-cell-shading">
          <xsl:with-param name="key" select="'StaticHeaderCell'" />
        </xsl:call-template>
      </w:tcPr>
      <xsl:call-template name="table:emit-static-header-paragraph">
        <xsl:with-param name="text" select="$text" />
      </xsl:call-template>
    </w:tc>
  </xsl:template>

  <xsl:template name="table:emit-approval-checkbox-cell">
    <xsl:param name="id" as="xs:anyAtomicType?" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:param name="label" as="xs:string" />
    <xsl:param name="style-key" as="xs:string" />

    <w:tc>
      <w:p>
        <w:pPr>
          <xsl:call-template name="style:emit-body-paragraph-properties">
            <xsl:with-param name="alignment" select="'center'" />
          </xsl:call-template>
        </w:pPr>
        <w:sdt>
          <w:sdtPr>
            <xsl:call-template name="cc:emit-identity">
              <xsl:with-param name="id" select="$id" />
              <xsl:with-param name="name" select="$name" />
              <xsl:with-param name="tag-suffix" select="$tag-suffix" />
            </xsl:call-template>
            <w14:checkbox>
              <w14:checked w14:val="0" />
              <w14:checkedState w14:val="2612" w14:font="MS Gothic" />
              <w14:uncheckedState w14:val="2610" w14:font="MS Gothic" />
            </w14:checkbox>
          </w:sdtPr>
          <w:sdtContent>
            <w:r>
              <w:t>☐</w:t>
            </w:r>
          </w:sdtContent>
        </w:sdt>
        <w:r>
          <w:rPr>
            <xsl:call-template name="style:emit-run-formatting">
              <xsl:with-param name="key" select="$style-key" />
            </xsl:call-template>
          </w:rPr>
          <w:t xml:space="preserve"><xsl:value-of select="concat(' ', $label)" /></w:t>
        </w:r>
      </w:p>
    </w:tc>
  </xsl:template>

</xsl:stylesheet>