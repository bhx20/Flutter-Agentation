/// Centralized application strings, copy text, labels, and constants
/// for the Flutter Agentation showcase and documentation application.
abstract final class AppStrings {
  // ── App & Brand ──
  static const String appTitle = 'Flutter Agentation';
  static const String appName = 'Flutter Agentation';
  static const String appDescription = 'Visual UI feedback & MCP server engine for Flutter apps and AI coding agents.';
  static const String defaultRepoUrl = 'https://github.com';
  static const String defaultHomepageUrl = 'https://pub.dev/packages/flutter_agentation';
  static const String changelogPath = '/blob/main/CHANGELOG.md';

  // ── Navigation & Sections ──
  static const String navOverview = 'Overview';
  static const String navInstallation = 'Installation';
  static const String navMcp = 'MCP & Webhooks';
  static const String navPlatforms = 'Toolbar & Platforms';
  static const String navChangelog = 'Changelog';
  static const String navFaq = 'FAQ';
  static const String navGitHub = 'GitHub';
  static const String navGetStarted = 'Get Started';

  // ── Hero Section ──
  static const String heroBadgeLive = 'pub.dev live';
  static const String heroDisplay = 'Bridge Flutter Pixels to AI Agent Execution';
  static const String heroSubtitle = 'Flutter Agentation transforms runtime Flutter widget trees into structured, zero-hallucination spatial context. Pin visual feedback on any live screen, stream exact AST source coordinates, and let autonomous coding agents refactor UI with sub-pixel precision.';
  static const String heroCtaGetStarted = 'Get Started with pub.dev';
  static const String heroCtaCliSetup = 'CLI Setup';
  static const String heroCommandSetup = 'dart run flutter_agentation:setupmcp';

  // ── Metrics Section ──
  static const String metricsPubPoints = 'Pub Points';
  static const String metricsQualityScore = 'pub.dev scoring / Quality score';
  static const String metricsDownloads = 'Downloads';
  static const String metricsDownloads30Days = 'pub.dev 30-day downloads';
  static const String metricsLikes = 'Likes';
  static const String metricsCommunityLikes = 'pub.dev package community likes';
  static const String metricsPlatforms = 'Platforms';
  static const String metricsWasmReady = 'WASM-ready';

  // ── Installation Section (Familiar Official Agentation Architecture) ──
  static const String installTitle = 'Installation';
  static const String installHeadline = 'Get started with Agentation in your project';
  static const String installLead = 'Start with the Flutter widget wrapper and copy feedback into any agent. Add MCP when you want your agent to read annotations and respond directly.';

  // Step 1: Install the package
  static const String installStep1Title = 'Install the package';
  static const String installStep1Desc = 'Add the package to your pubspec.yaml dependencies via CLI or pubspec.yaml:';
  static const String installStep1CliLabel = 'CLI Command';
  static const String installStep1CliCode = 'flutter pub add flutter_agentation';
  static const String installStep1YamlLabel = 'Or pubspec.yaml';
  static const String installStep1YamlCode = 'dependencies:\n  flutter:\n    sdk: flutter\n  flutter_agentation: ^1.0.0';

  // Step 2: Add to your app
  static const String installStep2Title = 'Add to your app';
  static const String installStep2Desc = 'Add the builder wrapper anywhere in your Flutter app, ideally at the MaterialApp root level. The debugOnly check renders the toolbar only in development.';
  static const String installStep2File = 'lib/main.dart';
  static const String installStep2Snippet = '''import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      // Attach at the builder level to persist across all navigator routes and modals:
      builder: FlutterAgentation.builder(),
      home: const HomeScreen(),
    );
  }
}''';
  static const String installStep2NoteLabel = 'Note:';
  static const String installStep2NoteBody = 'debugOnly: true is enabled by default. In release mode (kDebugMode == false), Flutter Agentation returns child widget tree directly with zero overhead.';

  // Step 3: Connect your agent
  static const String installStep3Title = 'Connect your agent';
  static const String installStep3Desc = 'Claude Code, Codex, Gemini CLI, Cursor, and other clients can connect through MCP. Use Dart 3.x+ and Flutter 3.22+ for a new setup.';

  static const String installStep3Sub1Title = '1. Register the MCP server';
  static const String installStep3Sub1Desc = 'Run this in your terminal with your agent installed:';
  static const String installStep3Sub1CliLabel = 'CLI Command';
  static const String installStep3Sub1CliCode = 'dart run flutter_agentation:setupmcp';
  static const String installStep3Sub1Note = 'Scaffolds mcp.json, tools.json schemas, and promptless slash commands for Cursor, Claude Code, Windsurf & Cline.';

  static const String installStep3Sub2Title = '2. Verify setup';
  static const String installStep3Sub2Desc = 'Check that everything is configured correctly:';
  static const String installStep3Sub2CliLabel = 'CLI Command';
  static const String installStep3Sub2CliCode = 'dart run flutter_agentation:setupmcp --verify';
  static const String installStep3Sub2Note = 'The server runs on port 4747 by default. Use --port 8080 to change it.';

  static const String installStep3Sub3Title = '3. Connect the component';
  static const String installStep3Sub3Desc = 'Point the inspection wrapper to your server (defaults to localhost:4747):';
  static const String installStep3Sub3Code = 'FlutterAgentation.builder(endpoint: "http://localhost:4747")';
  static const String installStep3Sub3SyncNote = 'Annotations are stored locally and synced to the server when connected. Registering the server with your agent does not set this endpoint for you. Add a note in your app, then ask your agent to list pending feedback to check the complete connection.';

  // Protocol characteristics matching official Agentation
  static const String installFeatureLocalFirstTitle = 'Local-first';
  static const String installFeatureLocalFirstDesc = 'Works offline, syncs when server is available';
  static const String installFeatureSessionTitle = 'Session continuity';
  static const String installFeatureSessionDesc = 'Rejoins the same session on hot reload and page refresh';
  static const String installFeatureNoDupesTitle = 'No duplicates';
  static const String installFeatureNoDupesDesc = 'Only new annotations are uploaded; existing ones are skipped';
  static const String installFeatureAuthorityTitle = 'Server authority';
  static const String installFeatureAuthorityDesc = 'Agent changes (resolve, dismiss) take precedence on rejoin';

  // Step 4: Run your app & Keyboard Shortcut
  static const String installStep4Title = 'Run your app';
  static const String installStep4Desc = 'Launch your application on any supported device, desktop window, or emulator:';
  static const String installStep4CliLabel = 'CLI Command';
  static const String installStep4CliCode = 'flutter run';
  static const String installStep4ToolbarDesc = 'A floating toolbar with a crosshair launcher icon will appear at the bottom-right corner of your running app.';
  static const String installStep4ShortcutText = 'Press Ctrl+Shift+F (Cmd+Shift+F on macOS) or tap the launcher icon to toggle the toolbar. Press Alt+I to toggle inspect mode.';

  // Requirements Section
  static const String installRequirementsHeader = 'Requirements';
  static const String installReq1Title = 'Dart 3.x+ & Flutter 3.22+';
  static const String installReq1Desc = 'Uses modern Dart patterns and Flutter widget tree inspection';
  static const String installReq2Title = 'Client-side only';
  static const String installReq2Desc = 'Direct in-app inspection across live navigator routes and modals';
  static const String installReq3Title = 'Multiplatform';
  static const String installReq3Desc = 'Web, macOS, Windows, Linux, iOS, and Android support';
  static const String installReq4Title = 'Zero dependencies';
  static const String installReq4Desc = 'Zero runtime dependencies beyond Flutter core';

  // Security notes Section
  static const String installSecurityHeader = 'Security notes';
  static const String installSecurityIntro = 'Flutter Agentation runs in your app runtime and inspects widget trees. By default, it does not send data anywhere — everything stays local until you manually copy or dispatch.';
  static const String installSec1Title = 'No external requests';
  static const String installSec1Desc = 'All processing is client-side by default';
  static const String installSec2Title = 'Your configured endpoint';
  static const String installSec2Desc = 'Annotations are sent to the server you choose. Use a localhost endpoint for a local workflow';
  static const String installSec3Title = 'Optional integrations';
  static const String installSec3Desc = 'Configured webhooks and callbacks can send feedback to other services';
  static const String installSec4Title = 'Dev-only';
  static const String installSec4Desc = 'Use the debugOnly check to exclude from production (kDebugMode == false) with zero overhead';

  // ── Quickstart Section (Legacy references) ──
  static const String quickstartOverline = 'QUICKSTART GUIDE';
  static const String quickstartTitle = 'Installation & Setup';
  static const String quickstartSubtitle = 'Get started in under 3 minutes with native pub.dev integration, MaterialApp wrapper, and MCP agent skill auto-configuration.';
  static const String quickstartStep1Tag = '01 / DEPENDENCY';
  static const String quickstartStep1File = 'pubspec.yaml';
  static const String quickstartStep1Title = 'Add Dependency';
  static const String quickstartStep1Desc = 'Add the official release from pub.dev directly into your project dependencies via terminal or pubspec.yaml:';
  static const String quickstartStep1CliLabel = 'CLI Command';
  static const String quickstartStep1CliCode = 'flutter pub add flutter_agentation';
  static const String quickstartStep1YamlLabel = 'Or pubspec.yaml';
  static const String quickstartStep1YamlCode = 'dependencies:\n  flutter:\n    sdk: flutter\n  flutter_agentation: ^1.0.0';
  static const String quickstartStep1Req = 'Requires Dart 3.x+ & Flutter 3.22+';
  static const String quickstartStep1Version = '^1.0.0';

  static const String quickstartStep2Tag = '02 / ENTRYPOINT';
  static const String quickstartStep2File = 'lib/main.dart';
  static const String quickstartStep2Title = 'Wrap Your App';
  static const String quickstartStep2Desc = 'Attach the inspection builder wrapper at the MaterialApp root to persist across all navigator routes and modals:';
  static const String quickstartStep2Snippet = '''import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      // Attach at the builder level to persist across all routes and modals:
      builder: FlutterAgentation.builder(),
      home: const HomeScreen(),
    );
  }
}''';
  static const String quickstartStep2Note = 'Note: debugOnly: true is enabled by default. In release mode (kDebugMode == false), Flutter Agentation returns child widget tree directly with zero overhead.';
  static const String quickstartStep2NoteLabel = 'Note:';
  static const String quickstartStep2NoteBody = 'debugOnly: true is enabled by default. In release mode (kDebugMode == false), Flutter Agentation returns child widget tree directly with zero overhead.';

  static const String quickstartStep3Tag = '03 / MCP SETUP';
  static const String quickstartStep3File = 'Terminal / CLI';
  static const String quickstartStep3Title = 'Run the CLI Setup (setupmcp)';
  static const String quickstartStep3Desc = 'Run the scaffolding generator command in your project terminal to register MCP agent capabilities and promptless slash commands:';
  static const String quickstartStep3CliCode = 'dart run flutter_agentation:setupmcp';
  static const String quickstartStep3Note = 'Automatically registers MCP configuration in ~/.cursor, ~/.config/claude, or Claude Desktop.';
  static const String quickstartStep3ScaffoldHeader = 'SCAFFOLDS .FLUTTER_AGENTATION/ DIRECTORY:';
  static const String quickstartStep3Item1File = 'mcp.json & config.json';
  static const String quickstartStep3Item1Desc = 'SSE host & port 4747 bridge configuration';
  static const String quickstartStep3Item2File = 'tools.json';
  static const String quickstartStep3Item2Desc = 'Schemas for all 6 native inspection and query tools';
  static const String quickstartStep3Item3File = 'llm_instructions.md & SKILL.md';
  static const String quickstartStep3Item3Desc = 'Agent system prompt guidelines and AST mapping rules';
  static const String quickstartStep3Item4Title = 'Preconfigured slash commands';
  static const String quickstartStep3Item4Desc = 'Promptless triggers for Cursor, Windsurf, Claude & Cline';
  static const String quickstartStep3ZeroConfigNote = 'Zero-config IDE bindings for Cursor, Windsurf, Claude Code & Cline (:4747/sse)';
  static const String quickstartStep3IdeCursor = 'Cursor';
  static const String quickstartStep3IdeWindsurf = 'Windsurf';
  static const String quickstartStep3IdeClaude = 'Claude Code';
  static const String quickstartStep3IdeCline = 'Cline';
  static const String quickstartStep3BindingLabel = 'Creates zero-config IDE bindings';
  static const String quickstartStep3Endpoint = ':4747/sse';

  static const String quickstartStep4Tag = '04 / VERIFY';
  static const String quickstartStep4File = 'Live Application';
  static const String quickstartStep4Title = 'Run App & Inspect';
  static const String quickstartStep4Desc = 'Launch your app on any supported device, desktop window, or emulator:';
  static const String quickstartStep4CliCode = 'flutter run';
  static const String quickstartStep4ToolbarDesc = 'A floating toolbar with a crosshair icon will appear at the bottom-right corner of your running app.';
  static const String quickstartStep4ShortcutDesc = 'Press Ctrl+Shift+A (Cmd+Shift+A on macOS) or tap toolbar icon to toggle inspection.';
  static const String quickstartStep4LiveSse = 'Live SSE Server Active';
  static const String quickstartStep4Localhost = '127.0.0.1:4747';
  static const String quickstartStep4Note = 'Tap "Inspect" on the toolbar pill or press Ctrl+Shift+A to start pinning feedback.';

  // ── Workflow Section ──
  static const String workflowHeader = 'How you use it';
  static const String workflowStep1Title = 'Activate overlay';
  static const String workflowStep1Desc = 'Click the icon in the bottom-right corner to activate';
  static const String workflowStep1Click = 'Click the ';
  static const String workflowStep1Suffix = ' icon in the bottom-right corner to activate';
  static const String workflowStep2Title = 'Hover & inspect';
  static const String workflowStep2Desc = 'Hover over elements to see their names highlighted';
  static const String workflowStep3Title = 'Target element';
  static const String workflowStep3Desc = 'Click any element to add an annotation';
  static const String workflowStep4Title = 'Submit note';
  static const String workflowStep4Desc = 'Write your feedback and click Add';
  static const String workflowStep5Title = 'Copy markdown';
  static const String workflowStep5Desc = 'Click to copy formatted markdown';
  static const String workflowStep5Click = 'Click ';
  static const String workflowStep5Suffix = ' to copy formatted markdown';
  static const String workflowStep6Title = 'Paste to agent';
  static const String workflowStep6Desc = 'Paste into your agent';
  static const String workflowMcpCalloutPrefix = 'With ';
  static const String workflowMcpCalloutHighlight = 'MCP';
  static const String workflowMcpCalloutSuffix = ', your agent can read feedback directly. Connect your agent, add a note, then ask it to address your annotations.';
  static const String workflowZeroCopy = 'Zero copy-paste required';
  static const String workflowAgentsHeader = 'How agents use it';
  static const String workflowAgentsDesc = "Give the output to Claude, Codex, Gemini, Grok, or any coding agent with access to your codebase. Depending on your output settings and what the page contains, your agent receives widget hierarchy, file:line paths, RenderBox bounds, and screenshot context.";

  // ── Code Mapping Section ──
  static const String codeMappingOverline = 'SPATIAL TELEMETRY & DETERMINISTIC RESOLUTION';
  static const String codeMappingTitle = 'Direct Widget-to-Code Mapping';
  static const String codeMappingSubtitle = 'Eliminate hallucinations through nested Flutter build() trees. Stream exact Dart file:line locations, RenderBox coordinates, and widget ancestry straight into your AI coding agent.';
  static const String codeMappingFeature1Title = 'Source file paths & lines';
  static const String codeMappingFeature1Desc = 'Jump directly to the exact file and line (e.g. lib/screens/dashboard.dart:64)';
  static const String codeMappingFeature2Title = 'Widget tree hierarchy';
  static const String codeMappingFeature2Desc = 'Full breadcrumb ancestry (Scaffold > SafeArea > ElevatedButton) to understand nesting';
  static const String codeMappingFeature3Title = 'Deterministic widget keys & types';
  static const String codeMappingFeature3Desc = 'Pinpoint exact ValueKey, Key, and widget classes to grep your codebase';
  static const String codeMappingFeature4Title = 'RenderBox layout bounds';
  static const String codeMappingFeature4Desc = 'Geometric coordinates and box constraints to inspect current visual appearance';
  static const String codeMappingComparisonOverline1 = 'FLUTTER WIDGET RESOLUTION • BUILD() WALK COMPARISON';
  static const String codeMappingComparisonOverline2 = 'DETERMINISTIC RETRIEVAL';
  static const String codeMappingWithoutTitle = 'WITHOUT FLUTTER AGENTATION';
  static const String codeMappingWithoutPromptBadge = 'Ambiguous NL Prompt';
  static const String codeMappingWithoutDesc = 'Vague NL Prompts & Hallucinated Files';
  static const String codeMappingWithoutBody = 'Describe widgets subjectively ("the blue rounded button in the bottom navigation") and hope the agent guesses the correct nested build() method.';
  static const String codeMappingWithTitle = 'WITH FLUTTER AGENTATION';
  static const String codeMappingWithSourceBadge = 'Direct Dart Source Line';
  static const String codeMappingWithDesc = 'Deterministic AST & RenderBox Coordinates';
  static const String codeMappingWithBodyPrefix = 'Pin the exact RenderBox with breadcrumb ancestry ';
  static const String codeMappingWithBodyTag = 'Scaffold > SafeArea > ElevatedButton';
  static const String codeMappingWithBodySuffix = ' and jump straight to the source definition.';
  static const String codeMappingLoopOverline = 'BIDIRECTIONAL AGENT DIALOGUE';
  static const String codeMappingLoopTitle = 'Autonomous Agents Talk Back';
  static const String codeMappingLoopSubtitle = 'A continuous two-way bridge between developer intent and autonomous agent actions across live Flutter screens.';
  static const String codeMappingLoop1Label = 'QUERY';
  static const String codeMappingLoop1Title = '“Fetch active UI annotations across routes”';
  static const String codeMappingLoop1Desc = 'Agent inspects pending visual feedback pins on live navigator stacks';
  static const String codeMappingLoop2Label = 'CLARIFICATION';
  static const String codeMappingLoop2Title = '“Targeting AppColors.primaryButton or accentBlue?”';
  static const String codeMappingLoop2Desc = 'Agent prompts for exact theme token preference before altering Dart files';
  static const String codeMappingLoop3Label = 'RESOLUTION';
  static const String codeMappingLoop3Title = '“Refactored target widget & hot reloaded”';
  static const String codeMappingLoop3Desc = 'Agent edits source code, triggers state reconciliation, and marks task complete';
  static const String codeMappingLoop4Label = 'CLEANUP';
  static const String codeMappingLoop4Title = '“Dismiss resolved telemetry pins”';
  static const String codeMappingLoop4Desc = 'Clear completed markers via clear_annotations MCP tool call';
  static const String codeMappingNote = 'Follow-up questions and resolutions stay attached to the original widget pin.';

  // ── Try It & Interactive Demos ──
  static const String tryItHeader = 'Try it';
  static const String tryItSubtitle = 'The toolbar is active on this page. Try annotating these demo elements:';
  static const String tryItBtnPrimary = 'Primary';
  static const String tryItBtnSecondary = 'Secondary';
  static const String tryItBtnModal = 'Modal';
  static const String tryItBtnShadowModal = 'Shadow Modal';
  static const String tryItInputHint = 'Try selecting this text...';
  static const String tryItCardTitle = 'Example Card';
  static const String tryItCardDesc1 = 'Click on this card or select this text to create an annotation. The output will\ninclude the ';
  static const String tryItCardDescHighlight = 'element path';
  static const String tryItCardDesc2 = ' and your feedback.';
  static const String tryItAnimHeader = 'Animation pause demo';
  static const String tryItAnimPrefix = 'Click ';
  static const String tryItAnimToolbar = ' in the toolbar to ';
  static const String tryItAnimFreezeHighlight = 'freeze';
  static const String tryItAnimSuffix = ' this animation:';

  // ── Tips & Navigation Links Section ──
  static const String tipsHeader = 'Annotation tips';
  static const String tipsBullet1Label = 'Be specific:';
  static const String tipsBullet1Desc = '"Button text unclear" is better than "fix this"';
  static const String tipsBullet2Label = 'One issue per annotation:';
  static const String tipsBullet2Desc = 'easier for the agent to address individually';
  static const String tipsBullet3Label = 'Include context:';
  static const String tipsBullet3Desc = 'mention what you expected vs. what you see';
  static const String tipsBullet4Label = 'Use text selection:';
  static const String tipsBullet4Desc = 'for typos or content issues, select the exact text';
  static const String tipsBullet5Label = 'Pause animations:';
  static const String tipsBullet5Desc = 'to annotate a specific animation frame';
  static const String openSourceHeader = 'Open source';
  static const String openSourceDesc1 = 'Flutter Agentation is ';
  static const String openSourceHighlight = 'free and open source';
  static const String openSourceDesc2 = ' for individuals and teams. Use it to annotate your own projects, debug live widgets, or streamline visual feedback within your team. ';
  static const String openSourceContribute = 'Contribute on GitHub';
  static const String openSourceDesc3 = ' if you want to add integrations, fix bugs, or propose new MCP tools.';
  static const String quickLinkMcp = 'Stream live UI context to agents with MCP';
  static const String quickLinkPlatforms = 'Explore interactive toolbar & platform matrix';
  static const String quickLinkInstall = 'Read the complete installation & integration guide';

  // ── Interactive Preview Section ──
  static const String previewEyebrow = 'LIVE TELEMETRY WORKSPACE';
  static const String previewTitle = 'Interactive Target App & Pin Resolver';
  static const String previewTargetScreen = 'Target Screen: /dashboard';
  static const String previewMockDashboard = "Sanket's dashboard";
  static const String previewMockComment = 'Change to primary style';
  static const String previewDismissBtn = 'Dismiss Callout';

  // ── Toolbar & Platforms Section ──
  static const String toolbarPlatformsOverline = 'MULTI-PLATFORM RUNTIME';
  static const String toolbarPlatformsTitle = 'Toolbar Controls & Platform Support';
  static const String toolbarSubheader = 'Floating Toolbar & Platform Transports';
  static const String toolbarPlatformsSubtitle = '5 interactive inspection modes, rapid action shortcuts, and zero-config local sockets across all 6 Flutter runtime targets.';
  static const String toolbarPaletteTitle = 'Flutter Skeleton Wireframe Palette';
  static const String toolbarLayoutModeBadge = 'Layout Mode Active • Press L';
  static const String toolbarDragCanvas = 'Drag to live screen canvas';
  static const String platformDesktop = 'Desktop';
  static const String platformAndroid = 'Android';
  static const String platformIos = 'iOS';
  static const String platformWeb = 'Web';
  static const String platformMacOs = 'macOS';
  static const String platformWindows = 'Windows';
  static const String platformLinux = 'Linux';

  // ── MCP Server Section (Official Agentation Adapted for Flutter) ──
  static const String mcpHeader = 'MCP Server';
  static const String mcpHeadline = 'Connect AI agents to Flutter app annotations via the Model Context Protocol';
  static const String mcpOverviewTitle = 'Overview';
  static const String mcpOverviewBody1 = 'The flutter_agentation package provides an in-app MCP server and background bridge that allows AI coding agents (including Claude Code, Cursor, Codex, Gemini CLI, and Cline) to receive and respond to Flutter app annotations created with the Agentation toolbar. Once connected, your agent can read feedback, exact AST Dart source lines (file:line), RenderBox layout bounds, and element context directly.';
  static const String mcpOverviewBody2 = 'It runs both an HTTP server (for the in-app Flutter toolbar) and an MCP server (for agents via stdio and SSE), sharing the same data store.';
  static const String mcpDiagramBadge = 'toolbar → server → agent';

  // Quick Start
  static const String mcpQuickStartTitle = 'Quick Start';
  static const String mcpStep1Title = '1. Add to your agent';
  static const String mcpStep1Desc = 'Run this in your terminal with Claude Code, Cursor, or your preferred agent installed:';
  static const String mcpStep1Code = 'dart run flutter_agentation:setupmcp';
  static const String mcpStep1DocLink = 'Claude Code MCP documentation ↗';
  static const String mcpStep1Note = 'Restart your agent or reload its MCP servers after configuration. Keep your Flutter app or daemon running while you annotate so the agent can reach its server.';

  static const String mcpStep2Title = '2. Verify your setup';
  static const String mcpStep2Desc = 'Check that everything is configured correctly:';
  static const String mcpStep2Code = 'dart run flutter_agentation:setupmcp --verify';
  static const String mcpStep2Note = 'Checks Dart/Flutter SDK, the local daemon socket connection on port 4747, and active agent configurations.';

  static const String mcpStep3Title = '3. Connect the Flutter toolbar';
  static const String mcpStep3Desc = 'Point the inspection builder to your server:';
  static const String mcpStep3Code = 'FlutterAgentation.builder(endpoint: "http://localhost:4747")';
  static const String mcpStep3Note = 'Registering the MCP server with your agent does not configure the Flutter app. Wrap your MaterialApp in FlutterAgentation.builder(), start the app, then add one note in the app and ask your agent to list pending feedback.';
  static const String mcpStep3DoctorCallout = 'setupmcp --verify checks the server connection. A note making the complete app-to-agent trip confirms that both sides are connected.';

  // CLI Commands & Server Options
  static const String mcpCliCommandsTitle = 'CLI Commands';
  static const String mcpCliCommand1 = 'dart run flutter_agentation:setupmcp # Setup wizard & IDE registration';
  static const String mcpCliCommand2 = 'dart run flutter_agentation:mcp # Start standalone MCP daemon';
  static const String mcpCliCommand3 = 'dart run flutter_agentation:setupmcp --verify # Verify server status & ports';
  static const String mcpCliCommand4 = 'dart run flutter_agentation:setupmcp --help # Show CLI help';

  static const String mcpServerOptionsTitle = 'Server Options';
  static const String mcpServerOpt1 = '--port <port> # HTTP & SSE port (default: 4747)';
  static const String mcpServerOpt2 = '--mcp-only # Skip HTTP server, only run MCP on stdio';
  static const String mcpServerOpt3 = '--http-url <url> # HTTP server URL for MCP to fetch from';
  static const String mcpServerOpt4 = '--host <address> # Interface to bind (default: loopback only)';

  // Origins & Delivery
  static const String mcpOriginsDeliveryTitle = 'Browser & App Origins and Delivery';
  static const String mcpOriginsBody1 = 'Set AGENTATION_CORS_ORIGINS to a comma-separated list of exact HTTP(S) origins, including ports. The policy also applies to event streams and errors:';
  static const String mcpOriginsCode = 'AGENTATION_CORS_ORIGINS=\'http://localhost:3000,http://127.0.0.1:4747\' dart run flutter_agentation:mcp';
  static const String mcpOriginsBody2 = 'When unset, dev-server origins are allowed: localhost, *.localhost, loopback, and private LAN IP addresses. Set the variable for public origins, or to * to allow every origin.';
  static const String mcpDeliveryBody = 'Server webhooks retry network failures, timeouts, HTTP 429 and 5xx responses. Each retry keeps the same X-Agentation-Delivery-Id so receivers can deduplicate. Delivery is best effort and in memory; pending deliveries do not survive a restart.';

  // MCP Tools (9 Tools)
  static const String mcpToolsTitle = 'MCP Tools';
  static const String mcpToolsSubtitle = 'Nine tools are exposed to AI agents via the Model Context Protocol:';

  static const String mcpTool1Name = 'agentation_list_sessions';
  static const String mcpTool1Desc = 'List all active annotation sessions. Use this to discover which Flutter screens or routes have feedback.';

  static const String mcpTool2Name = 'agentation_get_session';
  static const String mcpTool2Desc = 'Get a session with all its annotations. Input: sessionId.';

  static const String mcpTool3Name = 'agentation_get_pending';
  static const String mcpTool3Desc = 'Get all pending (unacknowledged) annotations for a session. Returns feedback, placement, and rearrange annotations with exact Dart AST source locations (file:line) and RenderBox bounds. Input: sessionId.';

  static const String mcpTool4Name = 'agentation_get_all_pending';
  static const String mcpTool4Desc = 'Get all pending annotations across ALL sessions. Returns all three annotation kinds: feedback, placement, and rearrange. Use this to see all unaddressed feedback and design requests from the developer.';

  static const String mcpTool5Name = 'agentation_acknowledge';
  static const String mcpTool5Desc = 'Mark an annotation as acknowledged. Use this to let the developer know you\'ve seen their feedback and will address it. Input: annotationId.';

  static const String mcpTool6Name = 'agentation_resolve';
  static const String mcpTool6Desc = 'Mark an annotation as resolved. Use this after you\'ve addressed the feedback in source code. Optionally include a summary of what you did. Input: annotationId, optional summary.';

  static const String mcpTool7Name = 'agentation_dismiss';
  static const String mcpTool7Desc = 'Dismiss an annotation. Use this when you\'ve decided not to address the feedback, with a reason why. Input: annotationId, reason.';

  static const String mcpTool8Name = 'agentation_reply';
  static const String mcpTool8Desc = 'Add a reply to an annotation\'s thread. Use this to ask clarifying questions or provide updates to the developer. Input: annotationId, message.';

  static const String mcpTool9Name = 'agentation_watch_annotations';
  static const String mcpTool9Desc = 'Block until new annotations appear, then collect a batch and return them. Picks up all annotation kinds. Use in a loop for hands-free feedback processing. Input: optional sessionId, optional batchWindowSeconds (default: 10, max: 60), optional timeoutSeconds (default: 120, max: 300).';

  // Agent Execution Modes
  static const String mcpModesTitle = 'Agent Execution Modes';

  static const String mcpModeHandsFreeTitle = 'Hands-Free Mode';
  static const String mcpModeHandsFreeDesc = 'Use agentation_watch_annotations in a loop for automatic feedback processing — the agent automatically picks up new annotations as they\'re created:';
  static const String mcpModeHandsFreeStep1 = 'Agent calls agentation_watch_annotations (blocks until annotations appear)';
  static const String mcpModeHandsFreeStep2 = 'Annotations arrive, and the agent receives the batch after the collection window';
  static const String mcpModeHandsFreeStep3 = 'Agent processes each annotation: marks acknowledged, edits Dart files, and hot reloads';
  static const String mcpModeHandsFreeStep4 = 'Agent calls agentation_resolve: mark verified work as done (annotation disappears from app)';
  static const String mcpModeHandsFreeStep5 = 'Agent calls agentation_watch_annotations again (continuous loop)';
  static const String mcpModeHandsFreeExampleTitle = 'Example CLAUDE.md / AGENTS.md instructions';
  static const String mcpModeHandsFreeExample = 'When I say "watch mode", call agentation_watch_annotations in a loop. For each annotation: read its thread, acknowledge actionable work, make the fix, and verify it before resolving with a summary. Leave questions and unverified work unresolved. Continue watching until I say stop or timeout is reached.';

  static const String mcpModeCritiqueTitle = 'Critique Mode';
  static const String mcpModeCritiqueDesc = 'Hands-free mode waits for you to annotate. Critique mode flips that — the agent traverses the running Flutter widget tree top-to-bottom and adds design, accessibility, and token annotations through the toolbar on your behalf:';
  static const String mcpModeCritiqueStep1 = 'Agent connects to the running Flutter app instance at http://localhost:4747';
  static const String mcpModeCritiqueStep2 = 'Traverses widget hierarchy, checking typography tokens, contrast ratios, and layout padding';
  static const String mcpModeCritiqueStep3 = 'Pinpoints exact widgets and creates structured feedback annotations with RenderBox coordinates';
  static const String mcpModeCritiqueStep4 = 'Submits 5–8 focused annotations across hierarchy, spacing, typography, and accessibility';
  static const String mcpModeCritiqueStep5 = 'Developer reviews the pins in the floating toolbar and decides what to refactor';

  static const String mcpModeSelfDrivingTitle = 'Self-Driving Mode';
  static const String mcpModeSelfDrivingDesc = 'Critique mode leaves annotations for you to review. Self-driving mode goes further — the same agent also fixes each issue after annotating it:';
  static const String mcpModeSelfDrivingStep1 = 'Agent traverses Flutter UI and creates a critique annotation';
  static const String mcpModeSelfDrivingStep2 = 'Agent reads the exact Dart source file:line location generated by AST resolution';
  static const String mcpModeSelfDrivingStep3 = 'Edits source code to resolve the token or layout inconsistency';
  static const String mcpModeSelfDrivingStep4 = 'Hot reload triggers state reconciliation in the running Flutter app';
  static const String mcpModeSelfDrivingStep5 = 'Calls agentation_resolve: annotation disappears from the toolbar';
  static const String mcpModeSelfDrivingStep6 = 'Moves to next target widget and repeats autonomously';

  // Dart Types & Schemas
  static const String mcpTypesTitle = 'Dart Types & Schema Reference';
  static const String mcpTypesDesc = 'Core data models for building your own MCP clients, custom tools, or pipeline integrations:';
  static const String mcpTypesCodeSnippet = '''import 'package:flutter_agentation/flutter_agentation.dart';

// Core telemetry data models
typedef AnnotationIntent = String; // 'fix' | 'change' | 'question' | 'approve'
typedef AnnotationSeverity = String; // 'blocking' | 'important' | 'suggestion'
typedef AnnotationStatus = String; // 'pending' | 'acknowledged' | 'resolved' | 'dismissed'

class Annotation {
  final String id;
  final String comment;
  final String element;
  final String elementPath; // e.g. 'Scaffold > SafeArea > ElevatedButton'
  final String sourceLocation; // e.g. 'lib/screens/dashboard.dart:64'
  final RenderBoxBounds bounds;
  final AnnotationIntent intent;
  final AnnotationSeverity severity;
  final AnnotationStatus status;
}''';

  // ── MCP & Webhooks Section ──
  static const String mcpWebhooksOverline = 'AGENT PROTOCOL & DISPATCH';
  static const String mcpWebhooksTitle = 'Model Context Protocol & Webhooks';
  static const String mcpSubtitle = 'Real-time SSE synchronization and resilient HTTP webhook dispatch.';
  static const String mcpArchTitle = 'Visual Architecture Flow';
  static const String mcpArchSubtitle = 'Flutter runtime & AI agents via SSE/stdio, sharing the same data store.';
  static const String mcpArchBadge = 'toolbar → server → agent';
  static const String mcpServerEndpoints = 'MCP Server & Endpoints';
  static const String mcpDaemonBindPrefix = 'The built-in HTTP and SSE daemon binds to ';
  static const String mcpDaemonBindWith = ' (with ';
  static const String mcpDaemonBindSuffix = ' fallback). Port collisions automatically trigger monotonic allocation through 4757.';
  static const String mcpIpAll = '0.0.0.0';
  static const String mcpIpLocal = '127.0.0.1';
  static const String mcpEndpointHealth = '/health, /status';
  static const String mcpEndpointSse = '/sse, /events';
  static const String mcpTabGeneric = 'Generic JSON';
  static const String mcpTabSlack = 'Slack Incoming';
  static const String mcpTabDiscord = 'Discord Webhook';

  // ── Changelog Section ──
  static const String changelogOverline = 'RELEASE HISTORY';
  static const String changelogTitle = 'Changelog & Releases';
  static const String changelogPubPackageBtn = 'pub.dev Package';
  static const String changelogMdBtn = 'CHANGELOG.md';
  static const String changelogBadgeLatest = 'Latest Release';
  static const String changelogTagAdded = 'ADDED';
  static const String changelogTagImproved = 'IMPROVED';

  // ── FAQ Section ──
  static const String faqOverline = 'FREQUENTLY ASKED QUESTIONS';
  static const String faqTitle = 'Frequently Asked Questions';
  static const String faqSubtitle = 'Everything you need to know about Flutter Agentation, widget mapping, MCP protocol integration, and AI coding agent workflows.';

  static const String faqCatBasics = 'BASICS';
  static const String faqCatSetup = 'SETUP';
  static const String faqCatMcp = 'MCP & AGENTS';
  static const String faqCatWorkflow = 'WORKFLOW';
  static const String faqCatOutput = 'OUTPUT';

  static const String faqQ1 = 'What is Flutter Agentation?';
  static const String faqA1 = 'Flutter Agentation is an in-app visual feedback overlay and MCP server runtime designed for Flutter. It lets developers and reviewers click any live widget in a running Flutter application, capture exact RenderBox bounds and Dart source file locations, add actionable notes, and stream structured context directly to AI coding agents.';

  static const String faqQ2 = 'Why not just take a screenshot and annotate?';
  static const String faqA2 = 'Screenshots lose the direct connection to source code. When annotating a screenshot, an AI agent must guess what "the blue button" refers to. Flutter Agentation generates direct Dart source locations (e.g. lib/src/screens/dashboard.dart:42) and runtime widget hierarchy that agents can grep for and modify directly.';

  static const String faqQ3 = 'How do I install and enable it in my app?';
  static const String faqA3 = 'Add flutter_agentation to your pubspec.yaml dependencies. Then wrap your MaterialApp in builder: FlutterAgentation.builder(). The floating inspection launcher will automatically appear across Web, macOS, Windows, Linux, iOS, and Android.';

  static const String faqQ4 = 'How do AI coding agents connect to the feedback stream?';
  static const String faqA4 = 'Run the agentation_mcp daemon or connect your agent to http://localhost:4747. Coding agents such as Claude Code, Codex, and Google Gemini CLI use standard Model Context Protocol (MCP) tools to query open pins, inspect widget properties, and mark items resolved.';

  static const String faqQ5 = 'Can I pause animations to inspect dynamic elements?';
  static const String faqA5 = 'Yes. The floating inspection toolbar includes an instant animation pause toggle. Clicking pause freezes all Flutter tickers and transition controllers, letting you inspect and pin ephemeral toasts, dialogs, or motion states with ease.';

  static const String faqQ6 = 'What output formats are supported?';
  static const String faqA6 = 'You can copy structured Markdown formatted for coding agents, or export JSON conforming to the Agentation Feedback Schema (AFS 1.1) containing widget names, element keys, text values, and exact bounding boxes.';

  // ── Footer Section ──
  static const String footerTitle = 'Flutter Agentation';
  static const String footerSubtitle = 'Next-generation Flutter runtime instrumentation, visual UI inspection, and\nagentic MCP protocol bridges.';
  static const String footerDart = 'Dart 3.x+';
  static const String footerFlutter = 'Flutter 3.22+';
  static const String footerLicense = 'License: MIT';
  static const String footerGithubRepo = 'GitHub Repository';
  static const String footerCopyright = '© 2025 Flutter Agentation Contributors. Released under the MIT License.';
  static const String footerPrivacy = 'Privacy Notice';
  static const String footerSecurity = 'Security Policy';
  static const String footerDocumentation = 'Documentation Changelog';
  static const String footerTerms = 'Terms';
  static const String footerDocs = 'Documentation';
  static const String footerStatus = 'Status';

  // ── Clipboard & Toast Feedback Messages ──
  static const String msgCopiedGeneric = 'Copied to clipboard';
  static const String msgGithubCopied = 'GitHub repository link copied to clipboard';
  static const String msgSetupMcpCopied = 'Setup command copied to clipboard';
  static const String msgPubDevCopied = 'pub.dev package URL copied to clipboard';
  static const String msgChangelogCopied = 'CHANGELOG.md repository URL copied to clipboard';
}
