# TinyGo projects

Adapt the example firmware, Makefile, tests and release outputs together. Keep CI scripts under .github/scripts and workflow YAML under .github/workflows. Run make clean followed by make check for each configured target before proposing changes. Add meaningful host-side tests for hardware-independent logic. Verify hardware-dependent behavior on actual hardware when available; disclose untested hardware behavior.

Embed the seven-character Git revision and release version in firmware. Never commit credentials, private data or build outputs. Review changes and commit metadata before publishing. Open a pull request and leave merging to the maintainer unless explicitly instructed otherwise. Include before/after behavior or logs when relevant and report test results and limitations.
