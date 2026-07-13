<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
  version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  exclude-result-prefixes="w">

  <!--
    Appends generated WordprocessingML body content to a predefined template.
    The template is resolved through the fixed logical URI declared by its stage.
    The isolated mode prevents imported templates from changing the copy traversal.
  -->

  <xsl:output method="xml" indent="no" />
  <xsl:mode name="merge-template" on-no-match="shallow-copy" />

  <!-- Template Word document.xml distributed as build input resource. -->
  <xsl:variable
    name="template-doc"
    as="document-node()"
    select="doc('urn:ooxml-xslt:wordml:template')" />

  <!-- Drive output from template tree, not from the generated fragment tree. -->
  <xsl:template match="/">
    <xsl:apply-templates select="$template-doc/node()" mode="merge-template">
      <xsl:with-param name="generated" as="document-node()" select="." tunnel="yes" />
    </xsl:apply-templates>
  </xsl:template>

  <!--
    Append generated WordprocessingML nodes before template section properties.
    Input `src` can be either:
      - a full w:document
      - a w:body fragment
      - one top-level node (e.g. w:p)
  -->
  <xsl:template match="w:body" mode="merge-template">
    <xsl:param name="generated" as="document-node()" tunnel="yes" />
    <xsl:variable
      name="append-nodes"
      as="node()*"
      select="
        if ($generated/w:document) then $generated/w:document/w:body/node()[not(self::w:sectPr)]
        else if ($generated/w:body) then $generated/w:body/node()[not(self::w:sectPr)]
        else $generated/node()" />

    <xsl:copy>
      <xsl:apply-templates select="@* | node()[not(self::w:sectPr)]" mode="#current" />
      <xsl:sequence select="$append-nodes" />
      <xsl:apply-templates select="w:sectPr" mode="#current" />
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>