<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:cc="urn:ooxml-xslt:wordml:content-controls"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  xmlns:w15="http://schemas.microsoft.com/office/word/2012/wordml"
  exclude-result-prefixes="cc xs">

  <!--
    Provides qualified templates for WordprocessingML content-control markup.
    Callers pass stable string identities and already-constructed row content.

    Naming conventions:
      - template names are namespace-qualified under cc:.
      - caller-provided IDs are treated as opaque strings.
      - tag-suffix defaults to alias name when omitted.
  -->

  <xsl:template name="cc:build-id-tag">
    <xsl:param name="id" as="xs:string" />
    <xsl:value-of select="concat('id=', string(normalize-space($id)))" />
  </xsl:template>

  <xsl:template name="cc:emit-identity">
    <xsl:param name="id" as="xs:anyAtomicType?" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:variable name="machineTagValue"
      select="if (normalize-space($tag-suffix) != '') then $tag-suffix else $name" />
    <w:id w:val="{string($id)}" />
    <w:tag w:val="{$machineTagValue}" />
    <w:alias w:val="{string($name)}" />
  </xsl:template>

  <xsl:template name="cc:emit-rich-text-properties">
    <xsl:param name="id" as="xs:anyAtomicType?" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:param name="is-repeating-section-item" as="xs:boolean" select="false()" />
    <w:sdtPr>
      <xsl:call-template name="cc:emit-identity">
        <xsl:with-param name="id" select="$id" />
        <xsl:with-param name="name" select="$name" />
        <xsl:with-param name="tag-suffix" select="$tag-suffix" />
      </xsl:call-template>
      <xsl:if test="$is-repeating-section-item">
        <w15:repeatingSectionItem />
      </xsl:if>
    </w:sdtPr>
  </xsl:template>

  <xsl:template name="cc:emit-repeating-section-properties">
    <xsl:param name="id" as="xs:anyAtomicType?" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <w:sdtPr>
      <xsl:call-template name="cc:emit-identity">
        <xsl:with-param name="id" select="$id" />
        <xsl:with-param name="name" select="$name" />
        <xsl:with-param name="tag-suffix" select="$tag-suffix" />
      </xsl:call-template>
      <w15:repeatingSection />
    </w:sdtPr>
  </xsl:template>

  <xsl:template name="cc:emit-rich-text-row-control">
    <xsl:param name="id" as="xs:anyAtomicType?" />
    <xsl:param name="name" as="xs:string" />
    <xsl:param name="tag-suffix" as="xs:string" select="''" />
    <xsl:param name="row-content" as="node()*" />
    <xsl:param name="is-repeating-section-item" as="xs:boolean" select="false()" />
    <w:sdt>
      <xsl:call-template name="cc:emit-rich-text-properties">
        <xsl:with-param name="id" select="$id" />
        <xsl:with-param name="name" select="$name" />
        <xsl:with-param name="tag-suffix" select="$tag-suffix" />
        <xsl:with-param name="is-repeating-section-item" select="$is-repeating-section-item" />
      </xsl:call-template>
      <w:sdtContent>
        <xsl:sequence select="$row-content" />
      </w:sdtContent>
    </w:sdt>
  </xsl:template>

</xsl:stylesheet>
