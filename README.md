<p align="center">
  <a href="https://flutter-agentation.web.app">
    <img src="https://raw.githubusercontent.com/bhx20/Flutter-Agentation/main/example/assets/logo.png" alt="Flutter Agentation" height="52" />
  </a>
</p>

<p align="center">
  <strong>Visual UI feedback, widget tree inspection, and native MCP bridge for Flutter apps & AI coding agents.</strong>
</p>

<p align="center">
  <a href="https://pub.dev/packages/flutter_agentation"><img src="https://img.shields.io/pub/v/flutter_agentation.svg?color=2563EB&label=pub.dev" alt="pub.dev" /></a>
  <a href="https://flutter-agentation.web.app"><img src="https://img.shields.io/badge/demo-live%20showcase-10B981" alt="Live Showcase" /></a>
  <a href="https://pub.dev/packages/flutter_agentation/license"><img src="https://img.shields.io/badge/license-MIT-0F172A" alt="MIT License" /></a>
  <a href="https://pub.dev/packages/flutter_agentation"><img src="https://img.shields.io/badge/platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-475569" alt="Supported Platforms" /></a>
</p>

<p align="center">
  <a href="https://flutter-agentation.web.app">Live Showcase</a> ·
  <a href="https://pub.dev/packages/flutter_agentation">pub.dev</a> ·
  <a href="https://github.com/bhx20/Flutter-Agentation">GitHub</a> ·
  <a href="https://github.com/bhx20/Flutter-Agentation/issues">Issues</a>
</p>

---

Pin visual annotations directly on any running Flutter screen and stream exact **widget hierarchy, `RenderBox` bounds, text/semantics, and Dart `file:line` coordinates** straight to AI coding agents via the **Model Context Protocol (MCP)**, webhooks, or Markdown clipboard export.

## Quick Start

### 1. Install

```bash
flutter pub add flutter_agentation
```

Or add it directly to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_agentation: ^1.0.1
```

### 2. Wrap Your App

Attach `FlutterAgentation.builder()` at the `MaterialApp` or `CupertinoApp` builder level so the toolbar and overlay persist across all routes, dialogs, and modals:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Renders in debug mode by default; pass debugOnly: false for live release showcases.
      builder: FlutterAgentation.builder(),
      home: const HomeScreen(),
    );
  }
}
```

> `debugOnly` defaults to `true`, so release builds bypass the overlay with zero runtime overhead unless explicitly set to `debugOnly: false`.

### 3. Configure MCP & Agent Skills

```bash
dart run flutter_agentation:setupmcp
```

Generates workspace MCP configuration and slash commands (`/flutter-agentation-check-mcp`, `/flutter-agentation-review-feedback`) in `.flutter_agentation/` for **Cursor**, **Windsurf**, **VS Code**, **Claude Desktop**, **Claude Code**, and **Antigravity**.

Supported CLI flags for both `setupmcp` and `mcp`:
- `--port=<port>` (default `4747`)
- `--version` / `-v`
- `--help` / `-h`

---

## Core Capabilities

| Capability | Description |
|---|---|
| **Element & Area Inspect** | Click any widget, drag a marquee box, or multi-select elements to capture bounds, widget path, keys, semantics, and Dart `file:line`. |
| **Wireframing & Sketch** | Draw freehand annotations or drop layout skeleton components (`L`) with interactive spec prompts. |
| **Animation Freeze (`P`)** | Pause running transitions, loaders, and tickers via `TickerMode` to inspect transient UI states. |
| **Native MCP Server** | Built-in JSON-RPC 2.0 / SSE server on port `4747` exposing session, annotation, reply, resolve, watch, and app-info tools. |
| **Draft Safety & Export** | Keep annotations as local drafts until submitted (`S`), send to `webhookUrl`, or copy structured Markdown/JSON (`C`). |

---

## MCP Tools & IDE Endpoint

Connect any MCP client to `http://127.0.0.1:4747/sse` (or run `dart run flutter_agentation:mcp` for stdio/web bridge).

| Category | Tools |
|---|---|
| **Sessions & Inspection** | `agentation_list_sessions`, `agentation_get_session`, `agentation_get_app_info`, `agentation_watch_annotations` |
| **Annotation Workflow** | `agentation_get_all_pending`, `agentation_get_pending`, `agentation_create_annotation`, `agentation_acknowledge`, `agentation_reply`, `agentation_resolve`, `agentation_dismiss` |
| **Compatibility** | `get_annotations`, `get_latest_annotation`, `resolve_annotation`, `clear_annotations` |

<details>
<summary><strong>Manual MCP Config & Android Forwarding</strong></summary>

```json
{
  "mcpServers": {
    "flutter-agentation": {
      "url": "http://127.0.0.1:4747/sse"
    }
  }
}
```

For Android devices/emulators over USB:

```bash
adb forward tcp:4747 tcp:4747
```

</details>

---

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl+Shift+F` / `Cmd+Shift+F` | Toggle Agentation toolbar |
| `Alt+I` | Toggle widget inspect mode |
| `L` | Toggle wireframe component palette |
| `P` | Freeze / resume animations |
| `H` / `Alt+V` | Show / hide markers |
| `C` / `S` / `X` | Copy Markdown / Send drafts / Clear all |
| `Ctrl+Z` / `Ctrl+Shift+Z` | Undo / Redo |

---

## Interactive Showcase (`example/`)

Try the live web showcase with the floating toolbar enabled in release mode (`FlutterAgentation.builder(debugOnly: false)`):

- **Live Web App**: [flutter-agentation.web.app](https://flutter-agentation.web.app)

Run locally from source:

```bash
cd example
flutter run
```

---

## Troubleshooting

- **Web apps cannot connect to MCP**: Browsers cannot bind raw TCP server sockets. Run `dart run flutter_agentation:mcp` locally so the Web app can sync via the HTTP bridge at `http://127.0.0.1:4747/sync`.
- **Android device/emulator connection**: Run `adb forward tcp:4747 tcp:4747` (or re-run `dart run flutter_agentation:setupmcp`, which attempts to configure ADB port forwarding automatically).
- **Port `4747` already in use**: The server automatically probes fallback ports (`4747`–`4757`), or you can specify a custom port with `--port=<port>` and `mcpPort`.
- **Annotations not visible to the agent**: When **Auto-Send** is OFF, annotations remain local drafts until you click the **Send** button on the toolbar (or press `S`).

---

## License

Released under the [MIT License](LICENSE).
