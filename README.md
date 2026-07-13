# ooxml_xslt

`ooxml_xslt` publishes reusable XSLT libraries and predefined executable stages without depending on a processor implementation.
Consumers select public targets and never reference private stylesheet or resource files.

## Consumer setup

Declare the asset and rule modules, then load execution rules from `rules_xslt`.

```starlark
bazel_dep(name = "ooxml_xslt", version = "1.0.0")
bazel_dep(name = "rules_xslt", version = "1.0.0")
```

## Public executable stages

| Target                                 | Mode   | Input assumption                                                 | Result                                                        |
| -------------------------------------- | ------ | ---------------------------------------------------------------- | ------------------------------------------------------------- |
| `//xml_utils:split_xml`                | Multi  | The root contains array items with unique portable `Id` children | One `<Id>.xml` file per item                                  |
| `//wordprocessingml:merge_to_template` | Single | A WordprocessingML document, body, or top-level fragment         | Generated content appended before template section properties |

### Split an array

The declared filenames must match the input IDs and must share one directory.

```starlark
load("@rules_xslt//:defs.bzl", "xslt_transform_multi")

xslt_transform_multi(
    name = "items",
    src = "array.xml",
    stage = "@ooxml_xslt//xml_utils:split_xml",
    outs = [
        "items/Alpha-1.xml",
        "items/Beta_2.xml",
    ],
)
```

IDs must match `[A-Za-z0-9][A-Za-z0-9._-]*` and cannot be `.` or `..`.

### Merge generated WordprocessingML

The stage uses its predefined template and accepts no template argument.

```starlark
load("@rules_xslt//:defs.bzl", "xslt_chain")

xslt_chain(
    name = "document_xml",
    src = "generated-wordml.xml",
    stages = ["@ooxml_xslt//wordprocessingml:merge_to_template"],
    out = "document.xml",
)
```

## Public libraries

| Target                                | Logical URI                                | Purpose                                               |
| ------------------------------------- | ------------------------------------------ | ----------------------------------------------------- |
| `//xml_utils:flat_rows`               | `urn:ooxml-xslt:xml-utils:flat-rows:1`     | Read fields from flat row elements                    |
| `//wordprocessingml:content_controls` | `urn:ooxml-xslt:wordml:content-controls:1` | Emit content-control markup                           |
| `//wordprocessingml:document`         | `urn:ooxml-xslt:wordml:document:1`         | Wrap body nodes in a WordprocessingML document        |
| `//wordprocessingml:styles`           | `urn:ooxml-xslt:wordml:styles:1`           | Resolve semantic styles from the predefined style map |
| `//wordprocessingml:tables`           | `urn:ooxml-xslt:wordml:tables:1`           | Emit styled table and cell structures                 |
| `//wordprocessingml:text`             | `urn:ooxml-xslt:wordml:text:1`             | Render text, line breaks, runs, and paragraphs        |

Cross-library includes use these logical URIs and must have matching Bazel `deps` edges.
Named templates are namespace-qualified and use typed parameters.
