## 1.0.2

* **README & Showcase Polish**: Removed the hero logo from `README.md`, added the animated overview preview GIF (`overview_preview.gif`) with a single `Live Preview` link, and added icon-prefixed `Supported Platforms` badges (Android, iOS, Windows, Linux, macOS, Web).
* **pub.dev Package Screenshots**: Added `screenshots` entries in `pubspec.yaml` (`example/assets/logo.png` and `example/assets/overview_preview.gif`).
* **Version Synchronization**: Updated package and runtime version metadata to `1.0.2`.

## 1.0.1

* **Runtime Version Synchronization**: Replaced hardcoded `0.0.1` version strings with a shared pure-Dart `packageVersion` source of truth across `PackageVersion`, `McpProtocol.serverVersion`, `bin/mcp.dart`, `bin/setupmcp.dart`, MCP `initialize` / `/status` payloads, and generated `.flutter_agentation/config.json`.
* **Package Version Loading Guard**: Updated `PackageVersion.loadFromYaml()` to verify `name: flutter_agentation` before applying a parsed version so host app `pubspec.yaml` files cannot override the package version.
* **CLI Improvements**: Added `--version` (`-v`) and `--help` (`-h`) flags and version display in startup output for both `dart run flutter_agentation:mcp` and `dart run flutter_agentation:setupmcp`.
* **Flutter CI Workflow Fix**: Replaced the Dart-only `.github/workflows/dart.yml` workflow with a Flutter-aware CI pipeline using `subosito/flutter-action@v2`, SDK/pub caching, `flutter pub get`, `dart format` verification, `flutter analyze`, `flutter test`, `dart pub publish --dry-run`, `workflow_dispatch`, and explicit `contents: read` permissions.
* **Code Formatting & Documentation**: Formatted `lib/`, `bin/`, and `test/` with `dart format` and updated `README.md` with `^1.0.1` installation instructions, CLI flags, and troubleshooting guidance.

## 1.0.0

* First official stable release of Flutter Agentation.
* Comprehensive Model Context Protocol (MCP) server supporting JSON-RPC 2.0 via SSE & Stdio on port 4747.
* Spec-Kit promptless workflow with native slash commands (`/flutter-agentation-check-mcp`, `/flutter-agentation-review-feedback`).
* Visual Wireframing & Layout Mode with realistic skeleton components and counter-question dialogs.
* Deep Widget Inspection resolving RenderBox bounds, ancestor breadcrumbs, and exact Dart source line mapping.
* Draft Annotation Protection preventing unsent feedback from leaking to AI agents when Auto-Send is disabled.
* Animation Freeze controller using Flutter's native `TickerMode`.
* Multi-platform support across Windows, macOS, Linux, Android (ADB reverse port forwarding), iOS, and Web.
* Zero-overhead release compilation (`debugOnly: true` by default).

## 0.1.0

* Initial production release of Flutter Agentation.
* **Visual UI Inspection Engine**: Click or hover any widget to inspect bounding boxes, exact source file, line number, and widget hierarchy.
* **Floating Annotation Toolbar**: Morphing pill toolbar with Inspection, Drawing/Sketching, Wireframe Placement, Layout Rearrange, and Settings panels.
* **Model Context Protocol (MCP) Server**: Built-in HTTP and SSE transports (`:4747`) allowing AI coding agents (Cursor, Claude Desktop, Windsurf, VS Code, Antigravity) to query active UI state and annotations.
* **Auto-Send & Draft Control**: Support for both instant streaming (Auto-Send ON) and manual batch submission (Auto-Send OFF with toolbar Send button and badge counter).
* **Cross-Platform Compatibility**: Full support across Web (Chrome, Edge, Safari, Firefox), Desktop (Windows, macOS, Linux), and Mobile (Android, iOS).
* **CLI Setup Tool**: `dart run flutter_agentation:setupmcp` to generate agent configuration, skill files, and slash commands in `.flutter_agentation/`.
* **Zero-Overhead Release Protection**: Automatically disables in release builds (`debugOnly: true`) with zero performance cost.
* **Webhook & Export Integrations**: Real-time webhook dispatching and clipboard exports (Markdown, JSON, HTML).
