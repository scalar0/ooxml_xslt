<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">

  <!--
    Splits the direct children of an array root into one XML file per child.
    Each child must have a unique portable Id value, which becomes Id.xml.
    Bazel callers must declare exactly those secondary output filenames.

    Failure policy:
      - empty arrays are rejected.
      - missing/empty Id values are rejected.
      - duplicate Id values are rejected.
      - non-portable filename Id values are rejected.
  -->

  <xsl:output method="text" encoding="UTF-8" />

  <xsl:template match="/">
    <xsl:variable name="items" as="element()*" select="/*/*" />
    <xsl:variable name="ids" as="xs:string*" select="$items/Id ! normalize-space(.)" />

    <xsl:if test="empty($items)">
      <xsl:message terminate="yes">The array root must contain at least one element.</xsl:message>
    </xsl:if>

    <xsl:if test="count($ids) ne count($items) or $ids = ''">
      <xsl:message terminate="yes">Every array element must contain one non-empty Id field.</xsl:message>
    </xsl:if>

    <xsl:if test="count(distinct-values($ids)) ne count($ids)">
      <xsl:message terminate="yes">Every Id value must be unique.</xsl:message>
    </xsl:if>

    <xsl:if test="$ids[not(matches(., '^[A-Za-z0-9][A-Za-z0-9._-]*$')) or . = ('.', '..')]">
      <xsl:message terminate="yes">Id values must be portable file basenames.</xsl:message>
    </xsl:if>

    <xsl:for-each select="$items">
      <xsl:result-document href="{concat(normalize-space(Id), '.xml')}" method="xml" indent="no"
        encoding="UTF-8">
        <xsl:sequence select="." />
      </xsl:result-document>
    </xsl:for-each>

    <xsl:text>fanout-complete</xsl:text>
  </xsl:template>
</xsl:stylesheet>
