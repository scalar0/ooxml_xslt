<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  xmlns:f="urn:styles"
  xmlns:style="urn:ooxml-xslt:wordml:styles"
  exclude-result-prefixes="f style xs">

  <!--
    Resolves semantic style keys and emits WordprocessingML style properties.
    The predefined style map is loaded through a catalog-backed logical URI.

    Style resolution model:
      - paragraph/table/run/cell styles are keyed by semantic names.
      - missing keys fall back to caller-provided defaults where applicable.
      - boolean-like attributes use normalized true/false parsing.
  -->

  <xsl:variable name="StyleConfig" as="element(Styles)"
    select="doc('urn:ooxml-xslt:wordml:style-map')/Styles" />

  <xsl:function name="f:lookup-style" as="xs:string">
    <xsl:param name="nodes" as="element()*" />
    <xsl:param name="key" as="xs:string" />
    <xsl:param name="attr" as="xs:string" />
    <xsl:param name="fallback" as="xs:string" />
    <xsl:sequence select="string(($nodes[@key = $key][1]/@*[name() = $attr], $fallback)[1])" />
  </xsl:function>

  <xsl:function name="f:is-true" as="xs:boolean">
    <xsl:param name="value" as="item()?" />
    <xsl:sequence select="lower-case(normalize-space(string($value))) = 'true'" />
  </xsl:function>

  <xsl:function name="f:non-empty" as="xs:string">
    <xsl:param name="value" as="item()?" />
    <xsl:param name="fallback" as="xs:string" />
    <xsl:variable name="s" select="normalize-space(string($value))" />
    <xsl:sequence select="if ($s != '') then $s else $fallback" />
  </xsl:function>

  <xsl:template name="style:resolve-paragraph-style">
    <xsl:param name="key" as="xs:string" />
    <xsl:value-of
      select="f:lookup-style($StyleConfig/Paragraph, string($key), 'wordStyle', string($key))" />
  </xsl:template>

  <xsl:template name="style:resolve-table-style">
    <xsl:param name="key" as="xs:string" />
    <xsl:value-of
      select="f:lookup-style($StyleConfig/Table, string($key), 'wordStyle', string($key))" />
  </xsl:template>

  <xsl:template name="style:emit-paragraph-style">
    <xsl:param name="key" as="xs:string" />
    <xsl:variable name="styleValue">
      <xsl:call-template name="style:resolve-paragraph-style">
        <xsl:with-param name="key" select="$key" />
      </xsl:call-template>
    </xsl:variable>
    <w:pStyle w:val="{string($styleValue)}" />
  </xsl:template>

  <xsl:template name="style:emit-body-paragraph-properties">
    <xsl:param name="alignment" as="xs:string" select="''" />
    <xsl:call-template name="style:emit-paragraph-style">
      <xsl:with-param name="key" select="'Body'" />
    </xsl:call-template>
    <xsl:if test="string-length(normalize-space(string($alignment))) &gt; 0">
      <w:jc w:val="{string($alignment)}" />
    </xsl:if>
  </xsl:template>

  <xsl:template name="style:emit-run-formatting">
    <xsl:param name="key" as="xs:string" />
    <xsl:variable name="runConfig" select="$StyleConfig/Run[@key = $key][1]" />
    <xsl:if test="exists($runConfig/@wordStyle)">
      <w:rStyle w:val="{string($runConfig/@wordStyle)}" />
    </xsl:if>
    <xsl:if test="f:is-true($runConfig/@bold)">
      <w:b />
    </xsl:if>
    <xsl:if test="normalize-space(string($runConfig/@color)) != ''">
      <w:color w:val="{string($runConfig/@color)}" />
    </xsl:if>
  </xsl:template>

  <xsl:template name="style:emit-table-style">
    <xsl:param name="key" as="xs:string" />
    <xsl:variable name="styleValue">
      <xsl:call-template name="style:resolve-table-style">
        <xsl:with-param name="key" select="$key" />
      </xsl:call-template>
    </xsl:variable>
    <w:tblStyle w:val="{string($styleValue)}" />
  </xsl:template>

  <xsl:template name="style:emit-cell-shading">
    <xsl:param name="key" as="xs:string" />
    <xsl:variable name="cellConfig" select="$StyleConfig/Cell[@key = $key][1]" />
    <xsl:if test="exists($cellConfig) and normalize-space(string($cellConfig/@fill)) != ''">
      <w:shd
        w:val="{f:non-empty($cellConfig/@pattern, 'clear')}"
        w:color="{f:non-empty($cellConfig/@color, 'auto')}"
        w:fill="{string($cellConfig/@fill)}" />
    </xsl:if>
  </xsl:template>

</xsl:stylesheet>