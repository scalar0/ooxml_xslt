flags := "--override_module=rules_xslt=../rules_xslt"

# Query every target with the local rules_xslt override.
query:
  bazel query {{flags}} //...

# Build every target with the local rules_xslt override.
build:
  bazel build {{flags}} //...

# Test every target with the local rules_xslt override.
test:
  #!/usr/bin/env bash
  bazel test {{flags}} //... || test $? -eq 4

# Check BUILD and Starlark formatting and lint findings.
lint:
  buildifier -mode=check -lint=warn -r .

# Run query, build, test, and lint for this module.
check: query build test lint
