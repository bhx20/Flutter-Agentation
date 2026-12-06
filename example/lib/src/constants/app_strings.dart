/// Centralized application strings, copy text, labels, and constants
/// for the Flutter Agentation showcase and documentation application.
abstract final class AppStrings {
  // ── App & Brand ──
  static const String appTitle = 'Flutter Agentation';
  static const String logoAssetPath = 'assets/logo.png';
  static const String appName = 'Flutter Agentation';
  static const String footerCredit =
      'Developed by Sanket Kalathiya · Inspired by agentation.com';
  static const String footerDevelopedByPrefix = 'Developed by ';
  static const String footerInspiredByMiddle = ' · Inspired by ';
  static const String agentationWebsiteLabel = 'agentation.com';
  static const String agentationWebsiteUrl = 'https://www.agentation.com/';
  static const String copyCodeAction = 'COPY CODE';
  static const String copyCodeDone = 'COPIED TO CLIPBOARD';
  static const String appDescription =
      'Visual UI feedback & MCP server engine for Flutter apps and AI coding agents.';
  static const String defaultRepoUrl = 'https://github.com';
  static const String defaultHomepageUrl =
      'https://pub.dev/packages/flutter_agentation';
  static const String changelogPath = '/blob/main/CHANGELOG.md';

  // ── Navigation & Sections ──
  static const String navOverview = 'Overview';
  static const String navInstallation = 'Installation';
  static const String navFeatures = 'Features';
  static const String navOutput = 'Output';
  static const String navSchema = 'Schema';
  static const String navMcp = 'MCP';
  static const String navApi = 'API';
  static const String navWebhooks = 'Webhooks';
  static const String navPlatforms = 'Toolbar & Platforms';
  static const String navChangelog = 'Changelog';
  static const String navFaq = 'FAQ';
  static const String navGitHub = 'GitHub';
  static const String navPubDev = 'Store Presence';
  static const String navGroupTools = 'Tools';
  static const String navGroupResources = 'Resources';
  static const String navGetStarted = 'Get Started';
  static const String msgPkgLinkCopied = 'Package link copied to clipboard';
  static const String msgPubDevPkgCopied =
      'pub.dev package link copied to clipboard';

  // ── Hero Section ──
  static const String heroBadgeLive = 'pub.dev live';
  static const String heroDisplay =
      'Bridge Flutter Pixels to AI Agent Execution';
  static const String heroSubtitle =
      'Flutter Agentation transforms runtime Flutter widget trees into structured, zero-hallucination spatial context. Pin visual feedback on any live screen, stream exact AST source coordinates, and let autonomous coding agents refactor UI with sub-pixel precision.';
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
  static const String installHeadline =
      'Get started with Agentation in your project';
  static const String installLead =
      'Start with the Flutter widget wrapper and copy feedback into any agent. Add MCP when you want your agent to read annotations and respond directly.';

  // Step 1: Install the package
  static const String installStep1Title = 'Install the package';
  static const String installStep1Desc =
      'Add the package to your pubspec.yaml dependencies via CLI or pubspec.yaml:';
  static const String installStep1CliLabel = 'CLI Command';
  static const String installStep1CliCode =
      'flutter pub add flutter_agentation';
  static const String installStep1YamlLabel = 'Or pubspec.yaml';
  static const String installStep1YamlCode =
      'dependencies:\n  flutter:\n    sdk: flutter\n  flutter_agentation: ^1.0.0';

  // Step 2: Add to your app
  static const String installStep2Title = 'Add to your app';
  static const String installStep2Desc =
      'Add the builder wrapper anywhere in your Flutter app, ideally at the MaterialApp root level. The debugOnly check renders the toolbar only in development.';
  static const String installStep2File = 'lib/main.dart';
  static const String installStep2Snippet =
      '''import 'package:flutter/material.dart';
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
      // Wrap MaterialApp to persist across all routes:
      builder: FlutterAgentation.builder(),
      home: const HomeScreen(),
    );
  }
}''';
  static const String installStep2NoteLabel = 'Note:';
  static const String installStep2NoteBody =
      'debugOnly: true is enabled by default. In release mode (kDebugMode == false), Flutter Agentation returns child widget tree directly with zero overhead.';

  // Step 3: Connect your agent
  static const String installStep3Title = 'Connect your agent';
  static const String installStep3Desc =
      'Claude Code, Codex, Gemini CLI, Cursor, and other clients can connect through MCP. Use Dart 3.x+ and Flutter 3.22+ for a new setup.';

  static const String installStep3Sub1Title = '1. Register the MCP server';
  static const String installStep3Sub1Desc =
      'Run this in your terminal with your agent installed:';
  static const String installStep3Sub1CliLabel = 'CLI Command';
  static const String installStep3Sub1CliCode =
      'dart run flutter_agentation:setupmcp';
  static const String installStep3Sub1Note =
      'Scaffolds mcp.json, tools.json schemas, and promptless slash commands for Cursor, Claude Code, Windsurf & Cline.';

  static const String installStep3Sub2Title = '2. Verify setup';
  static const String installStep3Sub2Desc =
      'Check that everything is configured correctly:';
  static const String installStep3Sub2CliLabel = 'CLI Command';
  static const String installStep3Sub2CliCode =
      'curl http://127.0.0.1:4747/status';
  static const String installStep3Sub2Note =
      'The server runs on port 4747 by default. Use --port 8080 to change it.';

  static const String installStep3Sub3Title = '3. Connect the component';
  static const String installStep3Sub3Desc =
      'Point the inspection wrapper to your server (defaults to localhost:4747):';
  static const String installStep3Sub3Code =
      'FlutterAgentation.builder(endpoint: "http://localhost:4747")';
  static const String installStep3Sub3SyncNote =
      'Annotations are stored locally and synced to the server when connected. Registering the server with your agent does not set this endpoint for you. Add a note in your app, then ask your agent to list pending feedback to check the complete connection.';

  // Protocol characteristics matching official Agentation
  static const String installFeatureLocalFirstTitle = 'Local-first';
  static const String installFeatureLocalFirstDesc =
      'Works offline, syncs when server is available';
  static const String installFeatureSessionTitle = 'Session continuity';
  static const String installFeatureSessionDesc =
      'Rejoins the same session on hot reload and page refresh';
  static const String installFeatureNoDupesTitle = 'No duplicates';
  static const String installFeatureNoDupesDesc =
      'Only new annotations are uploaded; existing ones are skipped';
  static const String installFeatureAuthorityTitle = 'Server authority';
  static const String installFeatureAuthorityDesc =
      'Agent changes (resolve, dismiss) take precedence on rejoin';

  // Step 4: Run your app & Keyboard Shortcut
  static const String installStep4Title = 'Run your app';
  static const String installStep4Desc =
      'Launch your application on any supported device, desktop window, or emulator:';
  static const String installStep4CliLabel = 'CLI Command';
  static const String installStep4CliCode = 'flutter run';
  static const String installStep4ToolbarDesc =
      'A floating toolbar with a crosshair launcher icon will appear at the bottom-right corner of your running app.';
  static const String installStep4ShortcutText =
      'Press Ctrl+Shift+F (Cmd+Shift+F on macOS) or tap the launcher icon to toggle the toolbar. Press Alt+I to toggle inspect mode.';

  // Requirements Section
  static const String installRequirementsHeader = 'Requirements';
  static const String installReq1Title = 'Dart 3.x+ & Flutter 3.22+';
  static const String installReq1Desc =
      'Uses modern Dart patterns and Flutter widget tree inspection';
  static const String installReq2Title = 'Client-side only';
  static const String installReq2Desc =
      'Direct in-app inspection across live navigator routes and modals';
  static const String installReq3Title = 'Multiplatform';
  static const String installReq3Desc =
      'Web, macOS, Windows, Linux, iOS, and Android support';
  static const String installReq4Title = 'Zero dependencies';
  static const String installReq4Desc =
      'Zero runtime dependencies beyond Flutter core';

  // Security notes Section
  static const String installSecurityHeader = 'Security notes';
  static const String installSecurityIntro =
      'Flutter Agentation runs in your app runtime and inspects widget trees. By default, it does not send data anywhere — everything stays local until you manually copy or dispatch.';
  static const String installSec1Title = 'No external requests';
  static const String installSec1Desc =
      'All processing is client-side by default';
  static const String installSec2Title = 'Your configured endpoint';
  static const String installSec2Desc =
      'Annotations are sent to the server you choose. Use a localhost endpoint for a local workflow';
  static const String installSec3Title = 'Optional integrations';
  static const String installSec3Desc =
      'Configured webhooks and callbacks can send feedback to other services';
  static const String installSec4Title = 'Dev-only';
  static const String installSec4Desc =
      'Use the debugOnly check to exclude from production (kDebugMode == false) with zero overhead';

  // ── Quickstart Section (Legacy references) ──
  static const String quickstartOverline = 'QUICKSTART GUIDE';
  static const String quickstartTitle = 'Installation & Setup';
  static const String quickstartSubtitle =
      'Get started in under 3 minutes with native pub.dev integration, MaterialApp wrapper, and MCP agent skill auto-configuration.';
  static const String quickstartStep1Tag = '01 / DEPENDENCY';
  static const String quickstartStep1File = 'pubspec.yaml';
  static const String quickstartStep1Title = 'Add Dependency';
  static const String quickstartStep1Desc =
      'Add the official release from pub.dev directly into your project dependencies via terminal or pubspec.yaml:';
  static const String quickstartStep1CliLabel = 'CLI Command';
  static const String quickstartStep1CliCode =
      'flutter pub add flutter_agentation';
  static const String quickstartStep1YamlLabel = 'Or pubspec.yaml';
  static const String quickstartStep1YamlCode =
      'dependencies:\n  flutter:\n    sdk: flutter\n  flutter_agentation: ^1.0.0';
  static const String quickstartStep1Req = 'Requires Dart 3.x+ & Flutter 3.22+';
  static const String quickstartStep1Version = '^1.0.0';

  static const String quickstartStep2Tag = '02 / ENTRYPOINT';
  static const String quickstartStep2File = 'lib/main.dart';
  static const String quickstartStep2Title = 'Wrap Your App';
  static const String quickstartStep2Desc =
      'Attach the inspection builder wrapper at the MaterialApp root to persist across all navigator routes and modals:';
  static const String quickstartStep2Snippet =
      '''import 'package:flutter/material.dart';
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
  static const String quickstartStep2Note =
      'Note: debugOnly: true is enabled by default. In release mode (kDebugMode == false), Flutter Agentation returns child widget tree directly with zero overhead.';
  static const String quickstartStep2NoteLabel = 'Note:';
  static const String quickstartStep2NoteBody =
      'debugOnly: true is enabled by default. In release mode (kDebugMode == false), Flutter Agentation returns child widget tree directly with zero overhead.';

  static const String quickstartStep3Tag = '03 / MCP SETUP';
  static const String quickstartStep3File = 'Terminal / CLI';
  static const String quickstartStep3Title = 'Run the CLI Setup (setupmcp)';
  static const String quickstartStep3Desc =
      'Run the scaffolding generator command in your project terminal to register MCP agent capabilities and promptless slash commands:';
  static const String quickstartStep3CliCode =
      'dart run flutter_agentation:setupmcp';
  static const String quickstartStep3Note =
      'Automatically registers MCP configuration in ~/.cursor, ~/.config/claude, or Claude Desktop.';
  static const String quickstartStep3ScaffoldHeader =
      'SCAFFOLDS .FLUTTER_AGENTATION/ DIRECTORY:';
  static const String quickstartStep3Item1File = 'mcp.json & config.json';
  static const String quickstartStep3Item1Desc =
      'SSE host & port 4747 bridge configuration';
  static const String quickstartStep3Item2File = 'tools.json';
  static const String quickstartStep3Item2Desc =
      'Schemas for all 6 native inspection and query tools';
  static const String quickstartStep3Item3File =
      'llm_instructions.md & SKILL.md';
  static const String quickstartStep3Item3Desc =
      'Agent system prompt guidelines and AST mapping rules';
  static const String quickstartStep3Item4Title =
      'Preconfigured slash commands';
  static const String quickstartStep3Item4Desc =
      'Promptless triggers for Cursor, Windsurf, Claude & Cline';
  static const String quickstartStep3ZeroConfigNote =
      'Zero-config IDE bindings for Cursor, Windsurf, Claude Code & Cline (:4747/sse)';
  static const String quickstartStep3IdeCursor = 'Cursor';
  static const String quickstartStep3IdeWindsurf = 'Windsurf';
  static const String quickstartStep3IdeClaude = 'Claude Code';
  static const String quickstartStep3IdeCline = 'Cline';
  static const String quickstartStep3BindingLabel =
      'Creates zero-config IDE bindings';
  static const String quickstartStep3Endpoint = ':4747/sse';

  static const String quickstartStep4Tag = '04 / VERIFY';
  static const String quickstartStep4File = 'Live Application';
  static const String quickstartStep4Title = 'Run App & Inspect';
  static const String quickstartStep4Desc =
      'Launch your app on any supported device, desktop window, or emulator:';
  static const String quickstartStep4CliCode = 'flutter run';
  static const String quickstartStep4ToolbarDesc =
      'A floating toolbar with a crosshair icon will appear at the bottom-right corner of your running app.';
  static const String quickstartStep4ShortcutDesc =
      'Press Ctrl+Shift+A (Cmd+Shift+A on macOS) or tap toolbar icon to toggle inspection.';
  static const String quickstartStep4LiveSse = 'Live SSE Server Active';
  static const String quickstartStep4Localhost = '127.0.0.1:4747';
  static const String quickstartStep4Note =
      'Tap "Inspect" on the toolbar pill or press Ctrl+Shift+A to start pinning feedback.';

  // ── Workflow Section ──
  static const String workflowHeader = 'How you use it';
  static const String workflowStep1Title = 'Activate overlay';
  static const String workflowStep1Desc =
      'Click the icon in the bottom-right corner to activate';
  static const String workflowStep1Click = 'Click the ';
  static const String workflowStep1Suffix =
      ' icon in the bottom-right corner to activate';
  static const String workflowStep2Title = 'Hover & inspect';
  static const String workflowStep2Desc =
      'Hover over elements to see their names highlighted';
  static const String workflowStep3Title = 'Target element';
  static const String workflowStep3Desc =
      'Click any element to add an annotation';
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
  static const String workflowMcpCalloutSuffix =
      ', your agent can read feedback directly. Connect your agent, add a note, then ask it to address your annotations.';
  static const String workflowZeroCopy = 'Zero copy-paste required';
  static const String workflowAgentsHeader = 'How agents use it';
  static const String workflowAgentsDesc =
      "Give the output to Claude, Codex, Gemini, Grok, or any coding agent with access to your codebase. Depending on your output settings and what the page contains, your agent receives widget hierarchy, file:line paths, RenderBox bounds, and screenshot context.";

  // ── Code Mapping Section ──
  static const String codeMappingOverline =
      'SPATIAL TELEMETRY & DETERMINISTIC RESOLUTION';
  static const String codeMappingTitle = 'Direct Widget-to-Code Mapping';
  static const String codeMappingSubtitle =
      'Eliminate hallucinations through nested Flutter build() trees. Stream exact Dart file:line locations, RenderBox coordinates, and widget ancestry straight into your AI coding agent.';
  static const String codeMappingFeature1Title = 'Source file paths & lines';
  static const String codeMappingFeature1Desc =
      'Jump directly to the exact file and line (e.g. lib/screens/dashboard.dart:64)';
  static const String codeMappingFeature2Title = 'Widget tree hierarchy';
  static const String codeMappingFeature2Desc =
      'Full breadcrumb ancestry (Scaffold > SafeArea > ElevatedButton) to understand nesting';
  static const String codeMappingFeature3Title =
      'Deterministic widget keys & types';
  static const String codeMappingFeature3Desc =
      'Pinpoint exact ValueKey, Key, and widget classes to grep your codebase';
  static const String codeMappingFeature4Title = 'RenderBox layout bounds';
  static const String codeMappingFeature4Desc =
      'Geometric coordinates and box constraints to inspect current visual appearance';
  static const String codeMappingComparisonOverline1 =
      'FLUTTER WIDGET RESOLUTION • BUILD() WALK COMPARISON';
  static const String codeMappingComparisonOverline2 =
      'DETERMINISTIC RETRIEVAL';
  static const String codeMappingWithoutTitle = 'WITHOUT FLUTTER AGENTATION';
  static const String codeMappingWithoutPromptBadge = 'Ambiguous NL Prompt';
  static const String codeMappingWithoutDesc =
      'Vague NL Prompts & Hallucinated Files';
  static const String codeMappingWithoutBody =
      'Describe widgets subjectively ("the blue rounded button in the bottom navigation") and hope the agent guesses the correct nested build() method.';
  static const String codeMappingWithTitle = 'WITH FLUTTER AGENTATION';
  static const String codeMappingWithSourceBadge = 'Direct Dart Source Line';
  static const String codeMappingWithDesc =
      'Deterministic AST & RenderBox Coordinates';
  static const String codeMappingWithBodyPrefix =
      'Pin the exact RenderBox with breadcrumb ancestry ';
  static const String codeMappingWithBodyTag =
      'Scaffold > SafeArea > ElevatedButton';
  static const String codeMappingWithBodySuffix =
      ' and jump straight to the source definition.';
  static const String codeMappingLoopOverline = 'BIDIRECTIONAL AGENT DIALOGUE';
  static const String codeMappingLoopTitle = 'Autonomous Agents Talk Back';
  static const String codeMappingLoopSubtitle =
      'A continuous two-way bridge between developer intent and autonomous agent actions across live Flutter screens.';
  static const String codeMappingLoop1Label = 'QUERY';
  static const String codeMappingLoop1Title =
      '“Fetch active UI annotations across routes”';
  static const String codeMappingLoop1Desc =
      'Agent inspects pending visual feedback pins on live navigator stacks';
  static const String codeMappingLoop2Label = 'CLARIFICATION';
  static const String codeMappingLoop2Title =
      '“Targeting AppColors.primaryButton or accentBlue?”';
  static const String codeMappingLoop2Desc =
      'Agent prompts for exact theme token preference before altering Dart files';
  static const String codeMappingLoop3Label = 'RESOLUTION';
  static const String codeMappingLoop3Title =
      '“Refactored target widget & hot reloaded”';
  static const String codeMappingLoop3Desc =
      'Agent edits source code, triggers state reconciliation, and marks task complete';
  static const String codeMappingLoop4Label = 'CLEANUP';
  static const String codeMappingLoop4Title =
      '“Dismiss resolved telemetry pins”';
  static const String codeMappingLoop4Desc =
      'Clear completed markers via clear_annotations MCP tool call';
  static const String codeMappingNote =
      'Follow-up questions and resolutions stay attached to the original widget pin.';

  // ── Try It & Interactive Demos ──
  static const String tryItHeader = 'Try it';
  static const String tryItSubtitle =
      'The toolbar is active on this page. Try annotating these demo elements:';
  static const String tryItBtnPrimary = 'Primary';
  static const String tryItBtnSecondary = 'Secondary';
  static const String tryItBtnModal = 'Modal';
  static const String tryItBtnShadowModal = 'Shadow Modal';
  static const String tryItInputHint = 'Try selecting this text...';
  static const String tryItCardTitle = 'Example Card';
  static const String tryItCardDesc1 =
      'Click on this card or select this text to create an annotation. The output will\ninclude the ';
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
  static const String tipsBullet1Desc =
      '"Button text unclear" is better than "fix this"';
  static const String tipsBullet2Label = 'One issue per annotation:';
  static const String tipsBullet2Desc =
      'easier for the agent to address individually';
  static const String tipsBullet3Label = 'Include context:';
  static const String tipsBullet3Desc =
      'mention what you expected vs. what you see';
  static const String tipsBullet4Label = 'Use text selection:';
  static const String tipsBullet4Desc =
      'for typos or content issues, select the exact text';
  static const String tipsBullet5Label = 'Pause animations:';
  static const String tipsBullet5Desc =
      'to annotate a specific animation frame';
  static const String openSourceHeader = 'Open source';
  static const String openSourceDesc1 = 'Flutter Agentation is ';
  static const String openSourceHighlight = 'free and open source';
  static const String openSourceDesc2 =
      ' for individuals and teams. Use it to annotate your own projects, debug live widgets, or streamline visual feedback within your team. ';
  static const String openSourceContribute = 'Contribute on GitHub';
  static const String openSourceDesc3 =
      ' if you want to add integrations, fix bugs, or propose new MCP tools.';
  static const String quickLinkMcp =
      'Stream live UI context to agents with MCP';
  static const String quickLinkPlatforms =
      'Explore interactive toolbar & platform matrix';
  static const String quickLinkInstall =
      'Read the complete installation & integration guide';

  // ── Interactive Preview Section ──
  static const String previewEyebrow = 'LIVE TELEMETRY WORKSPACE';
  static const String previewTitle = 'Interactive Target App & Pin Resolver';
  static const String previewTargetScreen = 'Target Screen: /dashboard';
  static const String previewMockDashboard = "Sanket's dashboard";
  static const String previewMockComment = 'Change to primary style';
  static const String previewDismissBtn = 'Dismiss Callout';

  // ── Toolbar & Platforms Section ──
  static const String toolbarPlatformsOverline = 'MULTI-PLATFORM RUNTIME';
  static const String toolbarPlatformsTitle =
      'Toolbar Controls & Platform Support';
  static const String toolbarSubheader =
      'Floating Toolbar & Platform Transports';
  static const String toolbarPlatformsSubtitle =
      '5 interactive inspection modes, rapid action shortcuts, and zero-config local sockets across all 6 Flutter runtime targets.';
  static const String toolbarPaletteTitle =
      'Flutter Skeleton Wireframe Palette';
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
  static const String mcpHeadline =
      'Connect AI agents to Flutter app annotations via the Model Context Protocol';
  static const String mcpOverviewTitle = 'Overview';
  static const String mcpOverviewBody1 =
      'The flutter_agentation package provides an in-app MCP server and background bridge that allows AI coding agents (including Claude Code, Cursor, Codex, Gemini CLI, and Cline) to receive and respond to Flutter app annotations created with the Agentation toolbar. Once connected, your agent can read feedback, exact AST Dart source lines (file:line), RenderBox layout bounds, and element context directly.';
  static const String mcpOverviewBody2 =
      'It runs both an HTTP server (for the in-app Flutter toolbar) and an MCP server (for agents via stdio and SSE), sharing the same data store.';
  static const String mcpDiagramBadge = 'toolbar → server → agent';

  // Quick Start
  static const String mcpQuickStartTitle = 'Quick Start';
  static const String mcpStep1Title = '1. Add to your agent';
  static const String mcpStep1Desc =
      'Run this in your terminal with Claude Code, Cursor, or your preferred agent installed:';
  static const String mcpStep1Code = 'dart run flutter_agentation:setupmcp';
  static const String mcpStep1DocLink = 'Claude Code MCP documentation ↗';
  static const String mcpStep1Note =
      'Restart your agent or reload its MCP servers after configuration. Keep your Flutter app or daemon running while you annotate so the agent can reach its server.';

  static const String mcpStep2Title = '2. Verify your setup';
  static const String mcpStep2Desc =
      'Check that the standalone daemon or in-app server is reachable:';
  static const String mcpStep2Code = 'curl http://127.0.0.1:4747/status';
  static const String mcpStep2Note =
      'Returns active status, port 4747 binding, and MCP connection state (or run /flutter-agentation-check-mcp in your AI IDE).';

  static const String mcpStep3Title = '3. Connect the Flutter toolbar';
  static const String mcpStep3Desc =
      'Point the inspection builder to your server:';
  static const String mcpStep3Code =
      'FlutterAgentation.builder(endpoint: "http://localhost:4747")';
  static const String mcpStep3Note =
      'Registering the MCP server with your agent does not configure the Flutter app. Wrap your MaterialApp in FlutterAgentation.builder(), start the app, then add one note in the app and ask your agent to list pending feedback.';
  static const String mcpStep3DoctorCallout =
      'GET /status checks the server connection. A note making the complete app-to-agent trip confirms that both sides are connected.';

  // CLI Commands & Server Options
  static const String mcpCliCommandsTitle = 'CLI Commands';
  static const String mcpCliCommand1 =
      '# Setup wizard & IDE registration\ndart run flutter_agentation:setupmcp';
  static const String mcpCliCommand2 =
      '# Start standalone MCP daemon\ndart run flutter_agentation:mcp';
  static const String mcpCliCommand3 =
      '# Check live MCP server status\ncurl http://127.0.0.1:4747/status';
  static const String mcpCliCommand4 =
      '# Initialize workspace & start MCP daemon immediately\ndart run flutter_agentation:setupmcp --serve';

  static const String mcpServerOptionsTitle = 'Server Options';
  static const String mcpServerOpt1 =
      '# HTTP, SSE & bridge port (default: 4747)\n--port <port>';
  static const String mcpServerOpt2 =
      '# Initialize workspace & start MCP daemon immediately\n--serve';

  // Webhook Delivery & Retries
  static const String mcpOriginsDeliveryTitle = 'Webhook Delivery & Retries';
  static const String webhooksHeadline =
      'Receive real-time annotation events over HTTP webhooks';
  static const String webhooksOverviewBody =
      'Configure an HTTP webhook URL on FlutterAgentation or inside the running toolbar Settings panel to push live visual feedback payloads, thread replies, and status changes to external endpoints, CI pipelines, Slack, or Discord relays.';
  static const String webhooksConfigTitle = 'Configure Webhook Endpoint';
  static const String webhooksConfigDesc =
      'Pass webhookUrl to FlutterAgentation.builder() (or the FlutterAgentation widget) and optionally handle onSubmit callbacks:';
  static const String webhooksConfigSnippet = '''MaterialApp(
  builder: FlutterAgentation.builder(
    webhookUrl: 'https://api.example.com/webhooks',
    onSubmit: (output, annotations) {
      debugPrint('Submitted \${annotations.length} pins');
    },
  ),
  home: const MyHomePage(),
)''';
  static const String mcpDeliveryBody =
      'Server webhooks retry network failures, timeouts, HTTP 429, and 5xx responses using exponential backoff with jitter. Each retry keeps the same X-Agentation-Delivery-Id header so receivers can deduplicate safely.';

  // MCP Tools (11 Primary Tools + Direct Aliases)
  static const String mcpToolsTitle = 'MCP Tools';
  static const String mcpToolsSubtitle =
      'Eleven primary JSON-RPC 2.0 tools are exposed to AI coding agents over SSE and stdio, covering live queries, triage actions, long-poll watching, and canvas pin creation.';

  // Agent Execution Modes
  static const String mcpModesTitle = 'Agent Execution Modes';

  static const String mcpModeHandsFreeTitle = 'Hands-Free Watch Mode';
  static const String mcpModeHandsFreeDesc =
      'Use agentation_watch_annotations in a loop to process submitted feedback pins automatically as developers create them in the running Flutter app:';
  static const String mcpModeHandsFreeStep1 =
      'Agent calls agentation_watch_annotations (drains existing pending pins or waits up to timeoutSeconds, default 120s)';
  static const String mcpModeHandsFreeStep2 =
      'New pins are collected across batchWindowSeconds (default 10s) and returned as a JSON batch';
  static const String mcpModeHandsFreeStep3 =
      'Agent reads sourceFile, sourceLocation, bounds, and targetWidget, calls agentation_acknowledge, and edits Dart files';
  static const String mcpModeHandsFreeStep4 =
      'After hot reload and verification, agent calls agentation_resolve (with optional summary) to mark the pin resolved';
  static const String mcpModeHandsFreeStep5 =
      'Agent calls agentation_watch_annotations again to wait for the next batch';
  static const String mcpModeHandsFreeExampleTitle =
      'Example CLAUDE.md / AGENTS.md instructions';
  static const String mcpModeHandsFreeExample = '''When I say "watch mode", call
`agentation_watch_annotations` in a loop:
1. Call `agentation_acknowledge` on actionable pins
2. Read `sourceFile` & `sourceLocation`, edit Dart code
3. Verify changes and call `agentation_resolve`
4. Use `agentation_reply` for follow-up questions
5. Loop until stopped or `timeoutSeconds` expires''';

  static const String mcpModeTriageTitle = 'On-Demand Triage & Pinning';
  static const String mcpModeTriageDesc =
      'Pull pending annotations on request to inspect widget context, collaborate in threads, update status, or post pins directly onto the live canvas:';
  static const String mcpModeTriageStep1 =
      'Query open feedback with agentation_get_all_pending or agentation_get_pending, and read runtime metadata via agentation_get_app_info';
  static const String mcpModeTriageStep2 =
      'Post clarifying questions or status updates into an annotation thread with agentation_reply';
  static const String mcpModeTriageStep3 =
      'Update status with agentation_acknowledge, agentation_resolve, or agentation_dismiss (with a required reason)';
  static const String mcpModeTriageStep4 =
      'Create programmatic pins on the running Flutter canvas with agentation_create_annotation (comment, optional x/y coordinates, and severity)';

  // Dart Types & Schemas
  static const String mcpTypesTitle = 'Dart Types & Schema Reference';
  static const String mcpTypesDesc =
      'Domain models exported by package:flutter_agentation/flutter_agentation.dart for custom tooling and MCP integrations:';
  static const String mcpTypesCodeSnippet =
      '''import 'package:flutter_agentation/flutter_agentation.dart';

// Exported from lib/src/domain/
enum AnnotationKind { feedback, placement, rearrange }
enum AnnotationIntent {
  change, bug, suggestion, question, note,
}
enum AnnotationSeverity {
  low, suggestion, medium, high, critical,
}
enum AnnotationStatus {
  pending, inProgress, resolved, rejected,
}

class Annotation {
  final String id;
  final String comment;
  final DateTime timestamp;
  final WidgetIdentity targetWidget;
  final WidgetBounds bounds;
  final AnnotationKind kind;
  final AnnotationIntent intent;
  final AnnotationSeverity severity;
  final AnnotationStatus status;
  final String? route;
  final String? sourceFile; // 'lib/views/home.dart:42'
  final WidgetSourceLocation? sourceLocation;
  final String? sessionId;
  final List<ThreadMessage> thread;
}''';

  // ── MCP & Webhooks Section ──
  static const String mcpWebhooksOverline = 'AGENT PROTOCOL & DISPATCH';
  static const String mcpWebhooksTitle = 'Model Context Protocol & Webhooks';
  static const String mcpSubtitle =
      'Real-time SSE synchronization and resilient HTTP webhook dispatch.';
  static const String mcpArchTitle = 'Visual Architecture Flow';
  static const String mcpArchSubtitle =
      'Flutter runtime & AI agents via SSE/stdio, sharing the same data store.';
  static const String mcpArchBadge = 'toolbar → server → agent';
  static const String mcpServerEndpoints = 'MCP Server & Endpoints';
  static const String mcpDaemonBindPrefix =
      'The built-in HTTP and SSE daemon binds to ';
  static const String mcpDaemonBindWith = ' (with ';
  static const String mcpDaemonBindSuffix =
      ' fallback). Port collisions automatically trigger monotonic allocation through 4757.';
  static const String mcpIpAll = '0.0.0.0';
  static const String mcpIpLocal = '127.0.0.1';
  static const String mcpEndpointHealth = '/health, /status';
  static const String mcpEndpointSse = '/sse, /events';
  static const String mcpTabGeneric = 'Generic JSON';
  static const String mcpTabSlack = 'Slack Incoming';
  static const String mcpTabDiscord = 'Discord Webhook';

  // ── Changelog Section ──
  static const String changelogOverline = 'RELEASE HISTORY';
  static const String changelogTitle = 'Changelog';
  static const String changelogSubtitle = 'Release history';
  static const String changelogPubPackageBtn = 'pub.dev Package';
  static const String changelogMdBtn = 'CHANGELOG.md';
  static const String changelogBadgeLatest = 'Latest Release';
  static const String changelogBadgeRelease = 'Release';
  static const String changelogTagAdded = 'ADDED';
  static const String changelogTagImproved = 'IMPROVED';
  static const String changelogGroupAdded = 'Added';
  static const String changelogGroupImproved = 'Improved';
  static const String changelogLoading = 'Loading changelog from pub.dev...';
  static const String changelogEmpty = 'Unable to load changelog right now.';
  static const String changelogRetryBtn = 'Retry';

  // ── Store Presence Page ──
  static const String pubDevPageTitle = 'Store Presence';
  static const String pubDevPageSubtitle =
      'Real-time package telemetry, platform compatibility, dependencies, and published versions synchronized from pub.dev.';
  static const String pubDevPublishedPrefix = 'Published ';
  static const String pubDevSectionScore = 'Package Score & Adoption';
  static const String pubDevSectionScoreDesc =
      'Live pub.dev analysis score, community likes, download count, and verified platform coverage:';
  static const String pubDevMetricPoints = 'Pub Points';
  static const String pubDevMetricLikes = 'Likes';
  static const String pubDevMetricDownloads = 'Downloads';
  static const String pubDevMetricPlatforms = 'Platforms';
  static const String pubDevMetricLatestVersion = 'Latest Version';
  static const String pubDevSectionInstall = 'Install Package';
  static const String pubDevSectionInstallDesc =
      'Add the package via Flutter CLI or declare the dependency directly in your pubspec.yaml:';
  static const String pubDevInstallPubspecTitle = 'pubspec.yaml';
  static const String pubDevSectionPlatforms = 'Runtime & Environment';
  static const String pubDevSectionPlatformsDesc =
      'Supported compilation targets and SDK bounds exposed by the published package:';
  static const String pubDevSupportedPlatformsLabel = 'Supported Platforms';
  static const String pubDevWasmReadyLabel = 'WASM Ready';
  static const String pubDevWasmStandardLabel = 'Standard';
  static const String pubDevDartSdkLabel = 'Dart SDK';
  static const String pubDevFlutterSdkLabel = 'Flutter SDK';
  static const String pubDevSectionExecutables = 'CLI Executables';
  static const String pubDevSectionDependencies = 'Dependencies & Tags';
  static const String pubDevSectionDependenciesDesc =
      'Direct pubspec dependencies and pub.dev discovery tags registered for this release:';
  static const String pubDevSectionMetadata = 'Package Reference';
  static const String pubDevSectionMetadataDesc =
      'Verified publisher ownership, source repository, and registry links:';
  static const String pubDevMetaPublisher = 'Publisher';
  static const String pubDevMetaRepository = 'Repository';
  static const String pubDevMetaHomepage = 'Registry Page';
  static const String pubDevMetaChangelog = 'Changelog';
  static const String pubDevMetaTopics = 'Topics';
  static const String pubDevMetaScoreTags = 'Score Tags';
  static const String pubDevViewChangelogLink = 'View full Changelog →';
  static const String pubDevSectionVersions = 'Published Versions';
  static const String pubDevSectionVersionsDesc =
      'Release history published to pub.dev. Click any constraint to copy it to your clipboard:';
  static const String pubDevColField = 'FIELD';
  static const String pubDevColValue = 'VALUE';
  static const String pubDevColDetails = 'DETAILS';
  static const String pubDevColPackage = 'PACKAGE';
  static const String pubDevColConstraint = 'CONSTRAINT';
  static const String pubDevColVersion = 'VERSION';
  static const String pubDevColPublished = 'PUBLISHED';
  static const String pubDevVersionLatest = 'Latest';
  static const String pubDevCopyDepPrefix = 'Copy ^';
  static const String pubDevUnknownDate = '—';

  // ── FAQ Section ──
  static const String faqOverline = 'FREQUENTLY ASKED QUESTIONS';
  static const String faqTitle = 'FAQ';
  static const String faqSubtitle = 'Common questions about Flutter Agentation';
  static const String githubIssuesUrl =
      'https://github.com/bhx20/Flutter-Agentation/issues';
  static const String benjiPostUrl = 'https://benji.org/annotating';

  static const List<
    ({String title, List<({String question, String answer})> items})
  >
  faqCategories = [
    (
      title: 'Basics',
      items: [
        (
          question: 'What is Flutter Agentation?',
          answer:
              'Developed by [[link:$demoProfileUrl|$demoProfileName]], Flutter Agentation is a floating toolbar and inspection overlay that lets you annotate running Flutter apps and generate structured feedback for AI coding agents. Tap widgets, select text, place wireframes, and copy structured output that agents can parse to find and fix issues in your codebase.\n\nIt builds on the annotation workflow introduced on [[link:$agentationWebsiteUrl|$agentationWebsiteLabel]], adapted natively for Flutter widget trees and Dart source locations.',
        ),
        (
          question: 'Why not just screenshot and annotate?',
          answer:
              'Screenshots lose the connection to code. When you annotate a screenshot, the AI has to guess which widget you mean by "the blue button." Flutter Agentation gives agents actual targets like `AgentationTarget`, developer `Key`s, and Dart `file:line` paths that they can grep for in your codebase. It\'s the difference between "fix this" and "fix this at `lib/widgets/button.dart:42`."',
        ),
        (
          question: 'How do I install it?',
          answer:
              'Add it via CLI with `flutter pub add flutter_agentation`, then wrap your app with `FlutterAgentation.builder(...)` inside `MaterialApp`. Works with Dart `^3.12.2` and Flutter `>=3.16.0` across Web, Desktop, and Mobile.',
        ),
        (
          question: 'Is there a Claude Code integration?',
          answer:
              'Yes. Run `dart run flutter_agentation:setupmcp` in your project terminal, then use `/flutter-agentation-review-feedback` in Claude Code, Cursor, Windsurf, or Cline. It registers the MCP server config, tool schemas, and agent skills automatically.',
        ),
        (
          question:
              'Should I use FlutterAgentation(...) or FlutterAgentation.builder(...)?',
          answer:
              'Use `FlutterAgentation.builder(...)` in `MaterialApp.builder` so the overlay sits above your root `Navigator`. That keeps the toolbar, markers, and drawings persistent across route pushes, dialogs, and bottom sheets.\n\nIf you only want inspection or `FreezeOverlay` scoped to a single screen or subtree, wrap that subtree directly with `FlutterAgentation(child: ...)`.',
        ),
      ],
    ),
    (
      title: 'Usage',
      items: [
        (
          question: 'How does element identification work?',
          answer:
              '`WidgetIdentityResolver` identifies widgets using explicit `AgentationTarget(id: ...)` wrappers, developer `Key` / `ValueKey` strings, visible text content, accessibility Semantics labels, and runtime widget paths while filtering internal framework keys. This makes it easy for agents to grep your codebase.',
        ),
        (
          question: 'Does it detect Flutter components?',
          answer:
              'Yes. `ElementInspector` walks the live Flutter `Element` tree to find the enclosing widget hierarchy and AST source location (`--track-widget-creation`) for each annotated widget. You\'ll see breadcrumbs like `<MyApp> <Dashboard> <ElevatedButton>` in previews and output, with verbosity controlled across `Compact`, `Standard`, `Detailed`, and `Forensic` output levels.',
        ),
        (
          question: 'Can I annotate text selections?',
          answer:
              'Yes. Select or inspect text widgets to capture quoted content in `selectedText` inside the output, making it easy for agents to locate and update exact UI copy in your codebase.',
        ),
        (
          question: 'How do I collapse the toolbar?',
          answer:
              'Tap [[icon:close]] or press `Esc` / `Ctrl+Shift+F` (`Cmd+Shift+F` on macOS) to collapse the toolbar down to its minimal floating launcher pill until you need it again.',
        ),
        (
          question: 'Can I pause animations?',
          answer:
              'Yes. Tap [[icon:pause]] or press `P` to activate `FreezeOverlay`, which pauses Flutter `AnimationController` and `TickerMode` motion within the wrapped subtree so you can annotate transient states.',
        ),
        (
          question: 'Can I customize marker colors?',
          answer:
              'Yes. Tap [[icon:gear]] in the toolbar to choose from 7 preset `MarkerColor` swatches (`Purple`, `Blue`, `Cyan`, `Emerald`, `Amber`, `Orange`, and `Rose`). Your selection is persisted locally in settings storage.',
        ),
        (
          question: 'Where are annotations stored?',
          answer:
              'By default, annotations persist locally per platform: `window.localStorage` (`flutter_agentation_annotations`) on Flutter Web and `.flutter_agentation/annotations.json` (or temp directory fallback) via `dart:io` on Desktop and Mobile. With Agent Sync enabled, annotations also sync to `FlutterMcpServer`.',
        ),
        (
          question: 'What is Agent Sync?',
          answer:
              'Agent Sync connects the floating Flutter toolbar to an MCP server over port `4747`, enabling real-time two-way sync between reviewers and AI agents. Annotations persist across hot restarts and can be queried or resolved via MCP tools. Run `dart run flutter_agentation:setupmcp` (or `dart run flutter_agentation:mcp`) and set `endpoint: \'http://localhost:4747\'` on `FlutterAgentation.builder(...)`.',
        ),
        (
          question: 'What keyboard shortcuts are supported?',
          answer:
              'With `enableKeyboardShortcuts: true` (the default), you can press `Ctrl+Shift+F` (`Cmd+Shift+F` on macOS) to toggle inspection mode, `P` to pause animations, `L` to toggle layout/design mode, `H` to show or hide markers, `C` to copy feedback, `S` to send to a webhook, `X` to clear all annotations, `Ctrl+Z` / `Ctrl+Shift+Z` to undo or redo pins, and `Esc` to dismiss the active popup or collapse the toolbar.',
        ),
        (
          question: 'Can I hide markers or undo accidental pins?',
          answer:
              'Yes. Press `H` (or toggle marker visibility in the toolbar) to temporarily hide pins while interacting with your UI without deleting them. Press `Ctrl+Z` (`Cmd+Z` on macOS) to undo a pin or `Ctrl+Shift+Z` / `Ctrl+Y` (`Cmd+Shift+Z` on macOS) to redo it.',
        ),
        (
          question: 'How do I interact with the app while annotating?',
          answer:
              'Toggle `blockInteractions` off in the toolbar settings panel ([[icon:gear]]) so pointer taps and scroll gestures pass through directly to your underlying Flutter app while keeping the toolbar and existing annotations visible.',
        ),
        (
          question: 'Can I switch the toolbar between dark and light mode?',
          answer:
              'Yes. Open Settings ([[icon:gear]]) in the floating toolbar and toggle `isDarkMode` to switch the toolbar, popups, and hover cards between dark and light surfaces so they stay legible over any app theme.',
        ),
        (
          question: 'What annotation modes are available beyond simple pins?',
          answer:
              'Besides widget and region feedback (`AnnotationKind.feedback`), the toolbar supports `placement` mode (dropping wireframe UI components onto the canvas via `ComponentPalette`) and `rearrange` mode (repositioning or resizing layout proposals tracked by `RearrangeController`).',
        ),
      ],
    ),
    (
      title: 'Output',
      items: [
        (
          question: 'What output formats are available?',
          answer:
              'Four detail tiers—`Compact`, `Standard`, `Detailed`, and `Forensic`—alongside `CopyFormat` options (`feedback`, `markdown`, `json`, `agentationJson`, `source`, and `attributes`) so you can pass exactly the amount of context your AI agent needs.',
        ),
        (
          question: 'Which AI agents work with Flutter Agentation?',
          answer:
              'Any agent that accepts text can read the copied Markdown or structured feedback output, including Claude, Codex, Gemini, and Copilot. For live feedback sync, connect any MCP client such as Claude Code, Cursor, Codex, Gemini CLI, or Windsurf. See the [[link:route:install|setup guide]].',
        ),
        (
          question: 'Can multiple people share annotations?',
          answer:
              'With Agent Sync (`FlutterMcpServer`) or `webhookUrl` enabled, annotations sync to a shared endpoint so multiple teammates and agents can inspect and reply to threads. Without sync, annotations stay in local app storage and can still be shared by copying the structured Markdown or JSON output.',
        ),
        (
          question: 'Can I forward feedback to webhooks like Slack or Discord?',
          answer:
              'Yes. Pass `webhookUrl` to `FlutterAgentation.builder(...)` or set it in the toolbar Settings panel, then press Send (`S`) or enable `autoSendWebhook`. `FlutterMcpServer` can also relay events to webhooks and retries timeouts, HTTP `429`, and `5xx` responses with exponential backoff and `X-Agentation-Delivery-Id` deduplication headers. See the [[link:route:webhooks|Webhooks docs]].',
        ),
        (
          question: 'How do onCopy, onSubmit, and autoClearAfterCopy work?',
          answer:
              'When you copy or submit feedback, `FlutterAgentation` encodes all active annotations using your chosen `OutputDetailLevel` and `CopyFormat`, triggers `onCopy` or `onSubmit(output, annotations)` callbacks, and automatically clears submitted pins when `autoClearAfterCopy` is enabled.',
        ),
        (
          question: 'How does hands-free watch mode work in MCP?',
          answer:
              'Your coding agent can call `agentation_watch_annotations` in a loop to drain open feedback or long-poll for new pins, then acknowledge, resolve, or reply to threads as edits land. You can also query on demand with `agentation_get_pending` or place agent pins with `agentation_create_annotation`. See the [[link:route:mcp|MCP guide]].',
        ),
      ],
    ),
    (
      title: 'Technical',
      items: [
        (
          question: 'Is there an external runtime dependency?',
          answer:
              'Flutter Agentation is built directly for Flutter (`>=3.16.0`) and Dart (`^3.12.2`) with minimal dependencies (`flutter` and `http` for MCP/webhook transport). It wraps your `MaterialApp` cleanly via `FlutterAgentation.builder(...)`.',
        ),
        (
          question: 'Does it work with full Dart type safety?',
          answer:
              'Yes. All APIs, callbacks (`onAnnotationAdd`, `onCopy`, `onSubmit`), domain models (`Annotation`, `WidgetBounds`, `WidgetIdentity`), and enums (`CopyFormat`, `OutputDetailLevel`) are strongly typed with full null safety.',
        ),
        (
          question: 'Does it work on Web, Mobile, and Desktop?',
          answer:
              'Yes. The overlay toolbar, widget inspector, and HTTP/webhook client work across Flutter Web (including WASM), macOS, Windows, Linux, iOS, and Android. On Flutter Web, browsers sync over `/sync` to the standalone `dart run flutter_agentation:mcp` daemon.',
        ),
        (
          question: 'Does it affect performance?',
          answer:
              'Minimal impact. When collapsed or idle, only a small floating launcher pill sits in the overlay. Hit-testing runs only on pointer interaction during inspection without mutating your underlying widget tree.',
        ),
        (
          question: 'Should I include it in production?',
          answer:
              'Yes—by default `debugOnly` is `true`, so when `kDebugMode` is `false` (profile/release builds), `FlutterAgentation` returns your `child` directly with zero runtime overhead and no visible launcher.',
        ),
        (
          question: 'Can I annotate dialogs, modals, or nested routes?',
          answer:
              'Yes. Mounting via `MaterialApp(builder: FlutterAgentation.builder(...))` keeps the overlay above your `Navigator` routes, dialogs, bottom sheets, and modals so you can inspect overlays without losing annotations across route transitions.',
        ),
        (
          question: 'Does the MCP server use better-sqlite3 or native add-ons?',
          answer:
              'No. Unlike Node-based MCP servers that depend on `better-sqlite3`, `FlutterMcpServer` and `dart run flutter_agentation:mcp` run completely in pure Dart with JSON persistence (`.flutter_agentation/annotations.json`), so there are no native C++ build steps or Node version mismatches.',
        ),
        (
          question:
              'Why aren\'t Dart file paths and line numbers appearing for a widget?',
          answer:
              'Exact `sourceLocation` mapping relies on Flutter\'s widget-creation tracking (`--track-widget-creation`), which is enabled by default in debug `flutter run` builds. If disabled (or in release mode), `WidgetIdentityResolver` falls back to `AgentationTarget`, developer `Key`s, `Semantics` labels, visible text, and runtime widget paths.',
        ),
        (
          question: 'What happens if the default MCP port (4747) is in use?',
          answer:
              'On port collision, `FlutterMcpServer` automatically binds monotonically to the next available port up through `4757`. You can also specify a fixed port via `mcpPort` on `FlutterAgentation` or `--port` when starting `dart run flutter_agentation:mcp`.',
        ),
        (
          question: 'Can I control annotations programmatically?',
          answer:
              'Yes. Pass a custom `AgentationController` into `FlutterAgentation(controller: ...)` or access it from descendant widgets via `AgentationScope` to inspect state, add or update annotations, change detail levels, or clear feedback from your own UI or dev tools.',
        ),
        (
          question: 'How do I report bugs or request features?',
          answer:
              'Open an issue on [[link:https://github.com/bhx20/Flutter-Agentation/issues|GitHub]]. Pull requests are welcome too.',
        ),
      ],
    ),
  ];

  // ── Footer Section ──
  static const String footerTitle = 'Flutter Agentation';
  static const String footerSubtitle =
      'Next-generation Flutter runtime instrumentation, visual UI inspection, and\nagentic MCP protocol bridges.';
  static const String footerDart = 'Dart 3.x+';
  static const String footerFlutter = 'Flutter 3.22+';
  static const String footerLicense = 'License: MIT';
  static const String footerGithubRepo = 'GitHub Repository';
  static const String footerCopyright =
      '© 2025 Flutter Agentation Contributors. Released under the MIT License.';
  static const String footerPrivacy = 'Privacy Notice';
  static const String footerSecurity = 'Security Policy';
  static const String footerDocumentation = 'Documentation Changelog';
  static const String footerTerms = 'Terms';
  static const String footerDocs = 'Documentation';
  static const String footerStatus = 'Status';

  // ── Clipboard & Toast Feedback Messages ──
  static const String msgCopiedGeneric = 'Copied to clipboard';
  static const String msgGithubCopied =
      'GitHub repository link copied to clipboard';
  static const String msgSetupMcpCopied = 'Setup command copied to clipboard';
  static const String msgPubDevCopied =
      'pub.dev package URL copied to clipboard';
  static const String msgChangelogCopied =
      'CHANGELOG.md repository URL copied to clipboard';

  // ── Demo Showcase Content ──
  static const String demoAgentLabel = 'Agent';
  static const String demoYouLabel = 'You';
  static const String demoThinking = 'Thinking...';
  static const String demoAgentPrompt1 = 'What annotations do I have?';
  static const String demoAgentReply1 =
      '**12 annotations across 4 screens.** 7 are on CheckoutScreen — mostly spacing and alignment. Want me to fix them?';
  static const String demoAgentPrompt2 = 'Yes';
  static const String demoAgentReply2 =
      '**Done.** Fixed card padding, stat row alignment, button colors, and header spacing. All 12 marked as resolved.';
  static const String demoDiffFile1 = 'checkout_screen.dart';
  static const String demoDiffFile2 = 'app_theme.dart';
  static const String demoComputedStylesUrl = 'localhost:3000/settings';
  static const String demoComputedStylesWidget = 'CircleAvatar';
  static const String demoComputedStylesFeedback = 'Make avatar 48px';
  static const String demoComputedStylesPlaceholder = 'What should change?';
  static const String demoComputedStylesCaption =
      'Click the chevron to expand widget bounds and source details inside the annotation popup.\nUseful for debugging layout sizing issues or inspecting widget geometry specs.';
  static const String demoCancelLabel = 'Cancel';
  static const String demoAddLabel = 'Add';
  static const String demoDashboardUrl = 'localhost:3000/dashboard';
  static const String demoProfileUrl =
      'https://www.linkedin.com/in/sanket-kalathiya/';
  static const String demoProfileName = 'Sanket Kalathiya';
  static const String demoProfilePronouns = 'He/Him';
  static const String demoProfileHeadline =
      'Software Engineer & Architecture Specialist | 7+ Years Turning\n'
      'Complex Problems into Scalable Systems | AI Engineering •\n'
      'Intelligent Products | Performance & Open Source Builder';
  static const String demoProfileBuilding = 'Building  ·  ';
  static const String demoProfileProject = 'flutter_agentation on pub.dev';
  static const String demoProfileActionGithub = 'View GitHub';
  static const String demoProfileActionDocs = 'Explore Docs';
  static const String demoProfileActionCopy = 'Copy link';
  static const String demoSettingsOutputDetail = 'Output Detail';
  static const String demoSettingsHideUntilRestart = 'Hide Until Restart';
  static const String demoSettingsMarkerColor = 'Marker Color';
  static const String demoSettingsClearAfterCopy = 'Clear on copy/send';
  static const String demoSettingsBlockInteractions = 'Block page interactions';
  static const String demoSettingsManageMcp = 'Manage MCP & Webhooks';

  // Common Copy & Action Labels
  static const String actionCopy = 'Copy';
  static const String actionCopied = 'Copied';
  static const String msgCodeCopied = 'Code copied to clipboard';
  static String copiedWithCommand(String command) => 'Copied: $command';
  static const String defaultCodeLanguage = 'dart';

  // Annotation Modes Demo
  static const String demoModesTextLabel = 'Text';
  static const String demoModesTextUrl = 'localhost:3000/article';
  static const String demoModesTextCaption =
      'Select text to annotate typos, content issues, or copy changes.\nThe quoted text is included in the output.';
  static const String demoModesTextQuotePrefix =
      '"Simple can be harder than complex: You have to work hard to get your thinking clean to make it ';
  static const String demoModesTextTypoWord = 'simpl';
  static const String demoModesTextQuoteSuffix =
      '. But it\'s worth it in the end because once you get there, you can move mountains."';
  static const String demoModesTextQuoteAuthor = '— Steve Jobs';
  static const String demoModesTextPopupHeader = '"simpl"';
  static const String demoModesTextTyped = 'Fix typo';

  static const String demoModesElementsLabel = 'Elements';
  static const String demoModesElementsUrl = 'localhost:3000/account';
  static const String demoModesElementsCaption =
      'Tap any widget to add feedback.\nFlutter Agentation identifies it by AgentationTarget, Key, or runtime type.';
  static const String demoModesElementsPopupHeader = 'ElevatedButton';
  static const String demoModesElementsTyped = 'Make this more prominent';
  static const String demoModesElementsButton = 'Upgrade Plan';

  static const String demoModesMultiLabel = 'Multi-Select';
  static const String demoModesMultiUrl = 'localhost:3000/tasks';
  static const String demoModesMultiCaption =
      'Hold Shift+Click or drag across widgets to select multiple items.\nAll selected widgets are captured in a single group annotation.';
  static const String demoModesMultiPopupHeader = '3 widgets selected';
  static const String demoModesMultiTyped = 'Add priority labels';
  static const List<String> demoModesMultiTasks = [
    'Review checkout spacing',
    'Update primary CTA token',
    'Verify tablet breakpoints',
  ];

  static const String demoModesAreaLabel = 'Area';
  static const String demoModesAreaUrl = 'localhost:3000/landing';
  static const String demoModesAreaCaption =
      'Drag to select any region, even empty space.\nUseful for layout spacing feedback or proposing new components.';
  static const String demoModesAreaPopupHeader = 'Area selection';
  static const String demoModesAreaTyped = 'Add chart here';

  static const String demoModesAnimLabel = 'Animation';
  static const String demoModesAnimUrl = 'localhost:3000/upload';
  static const String demoModesAnimCaption =
      'Freeze animations to annotate specific states.\nTap pause (P) in the toolbar to stop active tickers and motion.';
  static const String demoModesAnimPopupHeader = 'SkeletonCard';
  static const String demoModesAnimTyped = 'Skeleton pulses too fast';

  static const String demoPopupCancel = 'Cancel';
  static const String demoPopupAdd = 'Add';
  static const String demoPinOne = '1';
  static const String demoPinTwo = '2';

  // Interactive Preview Hero Demo
  static const String demoPreviewPopupHeader1 = 'EditableText';
  static const String demoPreviewPopupSource1 = 'selectable_text.dart';
  static const String demoPreviewTyped1 = 'Change to primary style';
  static const String demoPreviewPopupHeader2 = 'AreaSelection';
  static const String demoPreviewPopupSource2 = 'card.dart:68';
  static const String demoPreviewTyped2 = 'Add hover states';
  static const String demoPreviewTooltipCopy = 'Copy output';
  static const String demoPreviewTooltipShortcut = 'C';
  static const String demoPreviewInputPlaceholder = 'What should change?';
  static const String demoPreviewTerminalTitle = 'Feedback for your agent';
  static const String demoPreviewCursorBlock = ' █';
  static const List<String> demoPreviewTerminalLines = [
    '## Page Feedback',
    '',
    '### 1. EditableText',
    'Change to primary style',
    'File: selectable_text.dart',
    '',
    '### 2. AreaSelection',
    'Add hover states',
    'File: card.dart:68',
  ];

  // Mobile Menu & Navigation Short Labels
  static const String navInstallShort = 'Install';

  // Tips & Links Section
  static const String githubRepoUrl =
      'https://github.com/bhx20/Flutter-Agentation';
  static const String tipsExploreFeaturesLink =
      'Explore interactive features, toolbar controls & shortcuts';

  // Try It Interactive Playground Section
  static const String tryItPrimaryClicked =
      'Primary action clicked! Try annotating this button.';
  static const String tryItSecondaryClicked =
      'Secondary action clicked! Try annotating this button.';
  static const String tryItModalTitle = 'Modal Annotation Demo';
  static const String tryItModalBody =
      'This modal persists within the MaterialApp builder overlay.\n\n'
      'You can activate the Flutter Agentation toolbar and add feedback directly on this dialog!';
  static const String tryItModalClose = 'Close';
  static const String tryItShadowTitle = 'Shadow Modal Demo';
  static const String tryItShadowBody =
      'Demonstrates deep box-shadows and elevated surfaces for spatial feedback inspection.';
  static const String tryItShadowDone = 'Done';

  // ── Features Page ──
  static const String featSecAnnotationModes = 'Annotation Modes';
  static const String featSecToolbarControls = 'Toolbar Controls';
  static const String featSecMarkerTypes = 'Marker Types';
  static const String featSecSmartIdentification = 'Smart Identification';
  static const String featSecWidgetBoundsContext = 'Widget Bounds & Context';
  static const String featSecFlutterDetection = 'Flutter Detection';
  static const String featSecComponents = 'Components';
  static const String featSecKeyboardShortcuts = 'Keyboard Shortcuts';
  static const String featSecAgentSync = 'Agent Sync';
  static const String featSecSettings = 'Settings';
  static const String featSecFitYourApp = 'Fit Your App';

  static const String featPageTitle = 'Features';
  static const String featPageSubtitle =
      'Everything Flutter Agentation can do — inspect live widget trees, capture text or regions, place wireframe components via ComponentPalette, and sync directly with AI coding agents.';

  static const String featAnnotationModesTitle = 'Annotation modes';
  static const String featAnnotationModesDesc =
      'Click the tabs below to see examples of each annotation mode:';

  static const String featToolbarControlsTitle = 'Toolbar controls';
  static const String featCtrlPauseTitle = 'Pause animations';
  static const String featCtrlPauseDesc =
      'Freeze animations and tickers (P) via FreezeOverlay to annotate moving UI states';
  static const String featCtrlComponentTitle = 'Component';
  static const String featCtrlComponentDesc =
      'Open ComponentPalette to place wireframe skeletons or drag sections in Design mode (L)';
  static const String featCtrlHideTitle = 'Hide / Show markers';
  static const String featCtrlHideDesc =
      'Toggle annotation marker pins on or off (H) while keeping inspection active';
  static const String featCtrlCopyTitle = 'Copy feedback';
  static const String featCtrlCopyDesc =
      'Copy structured [Flutter UI Feedback], Markdown, or JSON (C) to clipboard';
  static const String featCtrlSendTitle = 'Send Annotations*';
  static const String featCtrlSendDesc =
      'Dispatch unsentAnnotations via MCP, onSubmit, and webhookUrl (S)';
  static const String featCtrlClearTitle = 'Clear all';
  static const String featCtrlClearDesc =
      'Remove all active annotations (X) from controller state and local storage';
  static const String featCtrlSettingsTitle = 'Settings';
  static const String featCtrlSettingsDesc =
      'Open SettingsPanel for Output Detail, Marker Color, Block Interactions, Theme, and MCP Server';
  static const String featCtrlExitTitle = 'Exit / Toggle';
  static const String featCtrlExitDesc =
      'Collapse toolbar to a 44px launcher pill with count badge (Esc) or reopen with Ctrl+Shift+F';
  static const String featToolbarNote =
      'Drag the toolbar pill anywhere on screen — releasing snaps to the left or right edge anchor. Hover a marker to preview via AnnotationHoverPreviewCard, or click to open AnnotationDetailCard and edit, delete, or reply.';
  static const String featToolbarSendFootnote =
      '* Send Annotations is visible when mcpEnabled is true and autoSendMcp is false (AgentationController.canSend).';
  static const String featCtrlBulletSep = '  ·  ';

  static const String featMarkerTypesTitle = 'Marker types';
  static const String featMarkerTypesDesc =
      'Different annotation modes use different marker styles.';
  static const String featMarkerSingleLabel =
      'Single element or text selection';
  static const String featMarkerMultiLabel =
      'Multi-select or area (always green)';

  static const String featSmartIdTitle = 'Smart identification';
  static const String featSmartIdDesc =
      'WidgetIdentityResolver automatically names widgets in a way that helps AI agents grep your codebase, filtering internal Ink/GlobalKeys and prioritizing explicit targets:';
  static const List<String> featSmartIdBullets = [
    '1. AgentationTarget(id: ...): highest-priority explicit identifier wrapped around a widget or ancestor.',
    '2. Explicit Key / ValueKey: captures readable developer Keys while ignoring internal framework keys.',
    '3. Runtime widget class & path: uses the Dart class name (e.g. ElevatedButton) plus WidgetPathResolver ancestry.',
  ];
  static const String featSmartTargetSnippetLabel = 'Explicit Target Identity';
  static const String featSmartTargetSnippet = '''AgentationTarget(
  id: 'checkout_submit_btn',
  child: ElevatedButton(
    key: const ValueKey('pay_now'),
    onPressed: _submitOrder,
    child: const Text('Pay Now'),
  ),
)''';

  static const String featBoundsTitle = 'Widget bounds & context';
  static const String featBoundsDesc =
      'Instead of browser DOM CSS styles, BoundsResolver and WidgetContext attach live Flutter geometry, scroll state, navigation route, and accessibility Semantics directly to every annotation:';
  static const String featBoundsCol1 = 'MODEL / FIELD';
  static const String featBoundsCol2 = 'RESOLVER';
  static const String featBoundsCol3 = 'CAPTURED DATA';
  static const List<({String col1, String col2, String col3})>
  featBoundsRows = [
    (
      col1: 'WidgetBounds',
      col2: 'BoundsResolver',
      col3:
          'Global logical x, y, width, height, rect edges, and center offset.',
    ),
    (
      col1: 'semanticsLabel',
      col2: 'SemanticsResolver',
      col3: 'Screen-reader label and hint surfaced in Accessibility fields.',
    ),
    (
      col1: 'route',
      col2: 'RouteResolver',
      col3: 'Active Navigator/Router route name when the pin is created.',
    ),
    (
      col1: 'isFixed / scrollOffset',
      col2: 'WidgetContext',
      col3:
          'Scroll axis, viewportBounds, scrollOffset, and sticky header status.',
    ),
    (
      col1: 'selectedText / text',
      col2: 'TextResolver',
      col3: 'Selected or nearby widget text captured alongside the target.',
    ),
  ];

  static const String featFlutterDetectionTitle = 'Flutter component detection';
  static const String featFlutterDetectionDesc =
      'Flutter Agentation detects widget hierarchies automatically via ElementInspector. When you hover over an element, you\'ll see its enclosing component tree and AST file:line source locations (--track-widget-creation), making it easy for AI agents to locate the exact widget in your codebase.';
  static const String featFlutterDetectionToggleDesc =
      'Toggle Flutter component tree capture via flutterComponentsEnabled in settings. Verbosity adapts automatically via outputToFlutterMode based on your output format:';
  static const List<String> featFlutterDetectionBullets = [
    'Compact (off): No Flutter component tree data, keeping output minimal.',
    'Standard (filtered): User components only, with framework internals hidden.',
    'Detailed (smart): Adds widget ancestry, RenderBox bounds, Keys, and Flutter Components.',
    'Forensic (all): Every component, full hierarchy path, semantics, and source metadata.',
  ];

  static const String featComponentsTitle = 'Components';
  static const String featComponentsDesc =
      'Press L (or tap the Component icon in the toolbar) to open ComponentPalette with SkeletonTemplates you can place on the canvas or use with RearrangeController and SpatialGuidePainter:';
  static const List<String> featComponentsBullets = [
    'Elements & Blocks palette: choose from SkeletonTemplates (Text Block, Button, Icon Button, Card, Input Field, Avatar, Chip, and layout blocks).',
    'Place components: tap or drop wireframe components onto any container, rendered live via PlacedComponentPreview.',
    'Rearrange widgets: drag existing widgets into a new position using RearrangeController.',
    'Spatial guides & Sync: SpatialGuidePainter shows insertion index, direction, and bounds, serialized as AnnotationKind.placement or AnnotationKind.rearrange.',
  ];
  static const String featComponentsNote =
      'Component placements act as spatial hints for AI agents, attaching componentType, target container, insertion index, and logical bounds so the agent writes matching Flutter widgets.';

  static const String featShortcutsTitle = 'Keyboard shortcuts';
  static const String featShortcutsCol1 = 'KEY';
  static const String featShortcutsCol2 = 'INTENT';
  static const String featShortcutsCol3 = 'ACTION';
  static const List<({String col1, String col2, String col3})>
  featShortcutRows = [
    (
      col1: 'Cmd/Ctrl+Shift+F',
      col2: 'ToggleFeedbackMode',
      col3: 'Expand or minimize the inspection toolbar.',
    ),
    (
      col1: 'Esc',
      col2: 'CloseAnnotation',
      col3: 'Close active popups, menus, or exit inspection mode.',
    ),
    (
      col1: 'L',
      col2: 'ToggleComponentPalette',
      col3: 'Open or close the ComponentPalette.',
    ),
    (
      col1: 'P',
      col2: 'PauseAnimations',
      col3: 'Pause or resume Flutter animations via FreezeOverlay.',
    ),
    (
      col1: 'H / Alt+V',
      col2: 'ToggleComments',
      col3: 'Hide or show annotation markers on screen.',
    ),
    (
      col1: 'C / S / X',
      col2: 'Copy / Send / Clear',
      col3: 'Copy feedback (C), send annotations (S), clear all pins (X).',
    ),
    (
      col1: 'Cmd/Ctrl+Z',
      col2: 'Undo / Redo',
      col3: 'Undo or redo (Cmd/Ctrl+Shift+Z or Ctrl+Y) annotations.',
    ),
    (
      col1: 'Del / Backspace',
      col2: 'DeleteAnnotation',
      col3: 'Delete the currently selected annotation pin.',
    ),
  ];
  static const String featShortcutsNote =
      'Single-key shortcuts work while the toolbar is open and automatically suspend while typing inside a text field. Cmd/Ctrl+Shift+F and Esc also work when minimized.';

  static const String featAgentSyncTitle = 'Agent sync';
  static const String featAgentSyncPrefix = 'With ';
  static const String featAgentSyncMcpLink = 'MCP integration';
  static const String featAgentSyncMid = ' and the ';
  static const String featAgentSyncSchemaLink = 'Annotation Format Schema';
  static const String featAgentSyncSuffix =
      ', annotations become a two-way conversation. Agents can query, respond to, and manage your feedback:';
  static const String featAgentSyncNote =
      'Agents can acknowledge, ask questions, resolve with summaries, or dismiss with reasons.';

  static const String featSettingsTitle = 'Settings';
  static const String featSettingsPrefix = 'The ';
  static const String featSettingsSuffix =
      ' icon lets you customize Flutter Agentation to fit your workflow.';
  static const String featSettingsCol1 = 'SETTING';
  static const String featSettingsCol2 = 'PROPERTY';
  static const String featSettingsCol3 = 'EFFECT';
  static const List<({String col1, String col2, String col3})>
  featSettingsRows = [
    (
      col1: 'Output Detail',
      col2: 'outputDetail',
      col3: 'Cycles Compact, Standard, Detailed, and Forensic output levels.',
    ),
    (
      col1: 'Hide Until Restart',
      col2: 'hideUntilRestart',
      col3: 'Collapses and hides the floating overlay until next restart.',
    ),
    (
      col1: 'Marker Color',
      col2: 'markerColorId',
      col3: 'Sets marker accent across 7 MarkerColor swatches.',
    ),
    (
      col1: 'Clear on copy/send',
      col2: 'autoClearAfterCopy',
      col3: 'Clears stored annotations after Copy or Send completes.',
    ),
    (
      col1: 'Block interactions',
      col2: 'blockInteractions',
      col3:
          'Controls whether overlay intercepts app gestures while inspecting.',
    ),
    (
      col1: 'MCP & Webhooks',
      col2: 'McpWebhooksPanel',
      col3: 'Toggle local MCP server, set webhookUrl, and send test.ping.',
    ),
  ];

  static const String featFitTitle = 'Fit your app';
  static const String featFitDesc =
      'Pass appName, copyFormat, initialDetailLevel, HighlightStyle, and callbacks like onOpenSource directly on FlutterAgentation.builder():';
  static const String featFitYourAppSnippet = '''MaterialApp(
  builder: FlutterAgentation.builder(
    appName: 'Checkout Preview',
    initialToolbarAlignment: Alignment.bottomRight,
    initialToolbarMinimized: true,
    debugOnly: true,
    highlightStyle: HighlightStyle(
      strokeColor: Color(0xFF2563EB),
      strokeWidth: 1.5,
      borderRadius: 6.0,
    ),
    onOpenSource: (sourceFile) => openInIde(sourceFile),
  ),
  home: const HomeScreen(),
)''';

  static const String featLimitationsTitle = 'Limitations & Platform Scope';
  static const List<String> featLimitationsBullets = [
    'MCP daemon requires IO runtime: Overlay & HTTP client work across Web, Mobile, and Desktop; the embedded HttpServer runs on dart:io platforms while Web syncs over the local HTTP bridge.',
    'Source paths require debug mode: Dart file:line resolution depends on --track-widget-creation (disabled in profile and release builds).',
    'Text & telemetry output: Exports structured feedback, Markdown, JSON, source paths, and RenderBox bounds rather than raster screenshots.',
    'Animation pause scope: FreezeOverlay pauses AnimationControllers and TickerMode descendants within the wrapped subtree.',
  ];

  // ── Output Page ──
  static const String outPageTitle =
      'How Agentation structures feedback for AI agents';
  static const String outPageSubtitle =
      'When you tap Copy in the toolbar, FeedbackContextBuilder defaults to structured [Flutter UI Feedback] text. Switching CopyFormat or tapping Send uses AnnotationMarkdownEncoder or JSON adapters across four OutputDetailLevel tiers:';
  static const List<String> outDetailTabs = [
    'Compact',
    'Standard',
    'Detailed',
    'Forensic',
  ];

  static const String outFeedbackCompact = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945

1.
Widget: ElevatedButton (lib/views/form_actions.dart:42)
Comment: Button text should say "Save" not "Submit"

2.
Widget: Text (lib/views/sidebar.dart:28)
Comment: Typo - should be "Settings"''';

  static const String outFeedbackStandard = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945

1.
Widget: ElevatedButton
File: form_actions.dart
Location: lib/views/form_actions.dart
Line: 42
Comment: Button text should say "Save" not "Submit"

2.
Widget: Text
File: sidebar.dart
Location: lib/views/sidebar.dart
Line: 28
Comment: Typo - should be "Settings"''';

  static const String outFeedbackDetailed = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945

Widget: ElevatedButton
Hierarchy: App > FormView > ElevatedButton
File: form_actions.dart
Location: lib/views/form_actions.dart
Line: 42
Position: x:450, y:320 (120x40px)
Key: submit_btn
Flutter Components: App > Dashboard > FormActions
Selected Text: "Submit"
Comment: Button text should say "Save" not "Submit"''';

  static const String outFeedbackForensic = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945
Viewport: 1920x945
Detail Level: forensic

Widget: ElevatedButton
Full Hierarchy Path: App > FormView > ElevatedButton
File: form_actions.dart
Location: lib/views/form_actions.dart
Line: 42
Position: x:450, y:320 (120x40px)
Key: submit_btn
Accessibility: Save changes button
Flutter Components: App > Dashboard > FormActions
Severity: medium
Status: pending
Comment: Button text should say "Save" not "Submit"''';

  static const String outCopyFormatSnippet = '''FlutterAgentation.builder(
  appName: 'Checkout preview',
  copyFormat: CopyFormat.source,
  initialDetailLevel: OutputDetailLevel.detailed,
)''';

  static const String outExportSnippet =
      '''// Export explicitly in code using AgentationController
final text = await controller.exportAnnotations(
  format: ExportFormat.markdown,
  detailLevel: OutputDetailLevel.forensic,
);''';

  static const String outWhenToUseTitle = 'When to use each format';
  static const String outWhenToUseDesc =
      'Cycle Output Detail in Settings (Compact, Standard, Detailed, Forensic) or configure initialDetailLevel on FlutterAgentation:';
  static const String outWidgetTreeTitle = 'Flutter widget tree & placements';
  static const String outWidgetTreeDesc1 =
      'AgentationController records the inspected element ancestry in flutterComponents and path metadata (for example, App > Dashboard > FormActions). outputToFlutterMode maps detail levels cleanly across off, filtered, smart, and all, while ToolbarSettings.flutterComponentsEnabled toggles widget tree output.';
  static const String outWidgetTreeDesc2 =
      'Component placement (AnnotationKind.placement) and rearrange annotations automatically switch to placement-specific fields: Action (Place Component), Component Type, Target Container, Placement breadcrumb, Direction, Insertion Index, and Bounds.';
  static const String outSourceDetectionTitle = 'Source file detection';
  static const String outSourceDetectionDesc =
      'In debug and profile runs with --track-widget-creation enabled (default in flutter run), SourceLocationResolver reads WidgetInspectorService creation locations to populate file, location, line, and sourceFile (such as lib/views/form_actions.dart:42) so agents jump directly to the Dart widget file.';
  static const String outWhyStructuredTitle = 'Why structured output?';
  static const String outWhyStructuredDesc =
      'Explicit Widget types, Developer Keys, RenderBox bounds, Semantics accessibility labels, and Dart file:line coordinates let coding agents locate exact build methods instead of guessing from screenshots.';
  static const String outCustomizingTitle = 'Customizing output';
  static const String outCustomizingDesc =
      'Copied output is plain text or Markdown you can adjust before pasting, or control directly in the toolbar:';
  static const List<String> outCustomizingBullets = [
    'Add context: prepend the screen or feature task above [Flutter UI Feedback]',
    'Prioritize: reorder numbered items by severity (critical, high, medium, low)',
    'Clear on copy/send: toggle autoClearAfterCopy in Settings to reset pins after export',
    'Export programmatically: call controller.exportAnnotations(format: ..., detailLevel: ...)',
  ];
  static const String outProgrammaticExportLabel = 'Programmatic Export';
  static const String outCopyWhatYouNeedTitle = 'Copy just what you need';
  static const String outCopyWhatYouNeedDesc =
      'Configure copyFormat on FlutterAgentation to pick any ExportFormat for the Copy button. CopyFormat.source and CopyFormat.attributes extract deduplicated source paths or Keys one per line, while Send always dispatches Markdown and structured annotations:';
  static const String outClipboardFootnote =
      'ClipboardExporter deduplicates source and attribute lines via Set formatting, ignores empty values safely, and submitAnnotations() always exports ExportFormat.markdown to onSubmit and webhooks.';
  static const String outConfigureCopyFormatsLink =
      'Configure copy formats and callbacks';

  static const String outDetailCol1 = 'DETAIL';
  static const String outDetailCol2 = 'TREE MODE';
  static const String outDetailCol3 = 'INCLUDED OUTPUT';
  static const List<({String level, String treeMode, String description})>
  outDetailLevels = [
    (
      level: 'Compact',
      treeMode: 'off',
      description:
          'Concise single-block feedback: Widget name, file:line, and comment.',
    ),
    (
      level: 'Standard',
      treeMode: 'filtered',
      description:
          'Default level. Outputs Widget, File, Location, Line, and Comment.',
    ),
    (
      level: 'Detailed',
      treeMode: 'smart',
      description:
          'Adds Hierarchy, RenderBox Position (x, y, width x height), Key, and Flutter Components.',
    ),
    (
      level: 'Forensic',
      treeMode: 'all',
      description:
          'Maximum telemetry: Viewport, Full Hierarchy Path, Accessibility, Severity, and Status.',
    ),
  ];

  static const String outCopyCol1 = 'COPY FORMAT';
  static const String outCopyCol2 = 'ENCODER';
  static const String outCopyCol3 = 'OUTPUT';
  static const List<({String format, String encoder, String description})>
  outCopyFormats = [
    (
      format: 'CopyFormat.feedback',
      encoder: 'FeedbackContextBuilder',
      description:
          'Default toolbar Copy format outputting structured [Flutter UI Feedback] blocks.',
    ),
    (
      format: 'CopyFormat.markdown',
      encoder: 'AnnotationMarkdownEncoder',
      description:
          'Rich Markdown report used by Send and submitAnnotations() callbacks.',
    ),
    (
      format: 'CopyFormat.json',
      encoder: 'AnnotationJsonEncoder',
      description: 'JSON array of serialized Annotation domain objects.',
    ),
    (
      format: 'CopyFormat.agentationJson',
      encoder: 'AgentationFormatAdapter',
      description:
          'Canonical JSON session envelope with platform, screenSize, and count.',
    ),
    (
      format: 'CopyFormat.source',
      encoder: 'ClipboardExporter',
      description: 'Unique AST source file:line paths, one per line.',
    ),
    (
      format: 'CopyFormat.attributes',
      encoder: 'ClipboardExporter',
      description: 'Unique widget Key strings or target IDs, one per line.',
    ),
  ];

  // ── Schema Page ──
  static const String schemaSecOverview = 'Overview';
  static const String schemaSecWhatUnlocks = 'What This Unlocks';
  static const String schemaSecAnnotationObj = 'Annotation Object';
  static const String schemaSecDartModels = 'Dart Models';
  static const String schemaSecEnums = 'Enums & Status';
  static const String schemaSecFormatAdapter = 'Format Adapter';
  static const String schemaSecEventEnvelope = 'Event Envelope';
  static const String schemaSecJsonSchema = 'JSON Schema';
  static const String schemaSecExample = 'Example Annotation';
  static const String schemaSecLayoutExample = 'Layout Example';
  static const String schemaSecMarkdownOutput = 'Markdown Output';
  static const String schemaSecImplementations = 'Package Components';
  static const String schemaSecVersioning = 'Versioning';

  static const String schemaPageTitle = 'Annotation Format Schema';
  static const String schemaPageLead =
      'Exact Annotation data structures, serialization keys, format adapters, and SSE event envelopes emitted by flutter_agentation.';
  static const String schemaOverviewHeading = 'Overview';
  static const String schemaOverviewPara1 =
      'flutter_agentation serializes every visual pin, freeform drawing stroke, area selection, and Design Mode placement into an immutable Annotation domain model anchored to WidgetIdentity, WidgetBounds, and optional WidgetSourceLocation coordinates.';
  static const String schemaOverviewPara2 =
      'All exports (CopyFormat, Send / onSubmit, persistent storage, webhooks, HTTP routes, and MCP tool calls) read from this single Annotation representation in AgentationController.';

  static const String schemaUnlocksHeading = 'What this unlocks';
  static const String schemaUnlocksIntro =
      'Sharing one canonical Dart model across the toolbar overlay, persistence, and MCP server unlocks:';
  static const List<({String title, String body})> schemaUnlocksBullets = [
    (
      title: 'Threaded back-and-forth replies',
      body:
          'Agents append ThreadMessage entries (role: "human" | "agent") via agentation_reply or POST /annotations/:id/thread.',
    ),
    (
      title: 'Synchronized lifecycle state',
      body:
          'Track items across AnnotationStatus values: pending, inProgress, resolved, and rejected.',
    ),
    (
      title: 'Real-time SSE event stream',
      body:
          'Every create, update, delete, reply, submit, and clear broadcasts a sequenced AFS envelope over /sse.',
    ),
    (
      title: 'Placement & rearrange telemetry',
      body:
          'Design Mode attaches PlacementData and RearrangeData with parent containers, childIndex, and sibling context.',
    ),
    (
      title: 'Exact Dart source mapping',
      body:
          'In debug/profile builds, WidgetSourceLocation populates fileName, filePath, line, and column.',
    ),
  ];

  static const String schemaObjectHeading = 'Annotation object';
  static const String schemaObjectIntro =
      'Every entry in AgentationController.annotations serializes through Annotation.toJson() with five required core fields and optional enrichment fields.';
  static const String schemaObjectNote =
      'Optional fields on Annotation.toJson() are omitted when null or empty (for example route, text, placement, rearrange, strokes, resolvedAt, and tapPosition).';
  static const String schemaReqFieldsHeading = 'Required fields';
  static const String schemaReqFieldsLabel = 'Required JSON keys';
  static const String schemaOptContextHeading =
      'Optional context & multi-select fields';
  static const String schemaOptContextLabel = 'Context & metadata JSON';
  static const String schemaDesignSketchHeading = 'Design Mode & sketch fields';
  static const String schemaDesignSketchLabel =
      'Placement, Rearrange & DrawingStroke';
  static const String schemaLifecycleHeading =
      'Lifecycle, source & viewport fields';
  static const String schemaLifecycleLabel = 'Lifecycle & source location JSON';

  static const String schemaDartModelsHeading = 'Dart model definitions';
  static const String schemaDartModelsIntro =
      'Immutable Dart models exported from package:flutter_agentation/flutter_agentation.dart:';
  static const String schemaDartModelsLabel =
      'lib/src/domain/annotation.dart & thread_message.dart';

  static const String schemaEnumsHeading = 'Enums & status mapping';
  static const String schemaEnumsIntro =
      'All categorical enums in lib/src/domain/ and how FlutterMcpServer maps REST/MCP status updates:';

  static const String schemaAdapterHeading = 'AgentationFormatAdapter';
  static const String schemaAdapterIntro =
      'Selecting CopyFormat.agentationJson invokes AgentationFormatAdapter.adaptAll(...) (lib/src/output/agentation_format_adapter.dart), wrapping adapted annotations inside a "version": "1.0" session envelope:';
  static const String schemaAdapterLabel = 'CopyFormat.agentationJson output';

  static const String schemaEventEnvelopeHeading = 'SSE event envelope';
  static const String schemaEventEnvelopeIntro =
      'FlutterMcpServer.broadcastAfsEvent wraps live controller mutations in a monotonic sequenced envelope on /sse, /events, and /sessions/:id/events:';
  static const String schemaEventEnvelopeLabel =
      'FlutterMcpServer SSE envelope';
  static const String schemaSeePrefix = 'See ';
  static const String schemaEventMcpLink = 'MCP endpoints & tools';
  static const String schemaEventMcpSuffix =
      ' for live polling, acknowledge, resolve, and dismiss calls.';

  static const String schemaJsonSchemaHeading = 'JSON schema';
  static const String schemaJsonSchemaIntro =
      'JSON Schema Draft 2020-12 matching Annotation.toJson(), WidgetIdentity.toJson(), WidgetBounds.toJson(), and ThreadMessage.toJson():';
  static const String schemaJsonSchemaLabel =
      'FlutterAgentationAnnotation schema';

  static const String schemaExampleHeading = 'Example annotation';
  static const String schemaExampleLabel = 'Serialized feedback annotation';
  static const String schemaLayoutExampleHeading = 'Layout mode example';
  static const String schemaLayoutExampleIntro =
      'Design Mode placements set kind to "placement" and include structured PlacementData for sibling and container insertion:';
  static const String schemaLayoutExampleLabel =
      'Serialized placement annotation';

  static const String schemaMarkdownHeading = 'Markdown output format';
  static const String schemaMarkdownIntro =
      'AnnotationMarkdownEncoder formats annotations into structured Markdown across Compact, Standard, Detailed, and Forensic detail levels (and is always dispatched on Send / submitAnnotations):';
  static const String schemaMarkdownLabel =
      'AnnotationMarkdownEncoder (Standard)';
  static const String schemaMarkdownOutputLink = 'Output formats';
  static const String schemaMarkdownOutputSuffix =
      ' for Compact, Standard, Detailed, Forensic, and CopyFormat previews.';

  static const String schemaImplHeading = 'Package components';
  static const String schemaImplIntro =
      'Modules inside this repository that produce, persist, or serve the schema:';
  static const String schemaVersioningHeading = 'Versioning';
  static const String schemaVersioningDesc =
      'AgentationFormatAdapter.adaptAll emits "version": "1.0" with "source": "flutter_agentation", while FlutterMcpServer.broadcastAfsEvent streams sequenced AFS envelopes aligned with Annotation.toJson().';

  static const String schemaDiagHumanTitle = 'Human';
  static const String schemaDiagHumanSub = 'Reviewer';
  static const String schemaDiagAgentTitle = 'AI Agent';
  static const String schemaDiagAgentSub = 'MCP Client';
  static const String schemaDiagAnnTitle = 'Annotation';
  static const String schemaDiagAnnSub = 'toJson()';
  static const String schemaDiagCtrlTitle = 'Controller';
  static const String schemaDiagCtrlSub = 'Thread / SSE';
  static const String schemaDiagStoreTitle = 'AnnotationStatus Store';
  static const String schemaDiagStoreSub =
      'pending · inProgress · resolved · rejected';
  static const String schemaDiagAddLabel = 'addAnnotation';
  static const String schemaDiagUpdatedLabel = 'annotation.updated';
  static const String schemaDiagGetPendingLabel = 'get_pending';
  static const String schemaDiagAckResolveLabel = 'ack / resolve';
  static const String schemaDiagLegendCreate = '→  Create & Read (pending)';
  static const String schemaDiagLegendResolve =
      '←  Ack / Resolve (inProgress → resolved)';
  static const String schemaDiagLegendStore = '↕  Annotation Status Store';

  static const String schemaEnumCol1 = 'ENUM';
  static const String schemaEnumCol2 = 'VALUES';
  static const String schemaEnumCol3 = 'NOTES';
  static const List<({String name, String values, String notes})>
  schemaEnumRows = [
    (
      name: 'AnnotationIntent',
      values: 'change, bug, suggestion, question, note',
      notes: 'Categorical objective attached at creation.',
    ),
    (
      name: 'AnnotationSeverity',
      values: 'low, suggestion, medium, high, critical',
      notes: 'Urgency priority level with badge color mapping.',
    ),
    (
      name: 'AnnotationStatus',
      values: 'pending, inProgress, resolved, rejected',
      notes:
          'Server accepts "acknowledged" -> inProgress and "dismissed" -> rejected.',
    ),
    (
      name: 'AnnotationKind',
      values: 'feedback, placement, rearrange',
      notes: 'Distinguishes standard pins from Design Mode drafts.',
    ),
  ];

  static const String schemaImplCol1 = 'COMPONENT';
  static const String schemaImplCol2 = 'ROLE IN PACKAGE';
  static const List<({String project, String description})> schemaImplRows = [
    (
      project: 'Annotation / Domain Models',
      description:
          'Annotation, WidgetIdentity, WidgetBounds, PlacementData, RearrangeData, DrawingStroke, and ThreadMessage in lib/src/domain/.',
    ),
    (
      project: 'Output Encoders & Adapters',
      description:
          'AgentationFormatAdapter, AnnotationMarkdownEncoder, AnnotationJsonEncoder, FeedbackContextBuilder, and ClipboardExporter in lib/src/output/.',
    ),
    (
      project: 'FlutterMcpServer & bin/mcp',
      description:
          'Embedded HTTP/SSE/MCP server and standalone stdio MCP bridge serving live annotations and status transitions.',
    ),
    (
      project: 'WebhookDispatcher',
      description:
          'Retries outbound JSON POST deliveries with X-Agentation-Event headers for creation, update, deletion, thread replies, and submissions.',
    ),
  ];

  static const String schemaRequiredFieldsSnippet =
      '''// Annotation.toJson() required fields
{
  "id": "ann_1733486400000",
  "comment": "Primary CTA wraps onto two lines on compact widths",
  "timestamp": "2026-12-06T12:00:00.000Z", // DateTime ISO 8601
  "targetWidget": {
    "id": "checkout_cta_btn",
    "keyString": "ValueKey('checkout_cta_btn')",
    "widgetType": "ElevatedButton",
    "displayName": "ElevatedButton \\"Complete Order\\"",
    "isExplicitTarget": true
  },
  "bounds": {
    "x": 120.0,
    "y": 480.0,
    "width": 200.0,
    "height": 48.0,
    "left": 120.0,
    "top": 480.0,
    "right": 320.0,
    "bottom": 528.0
  }
}''';

  static const String schemaOptionalContextSnippet =
      '''// Optional widget, route, classification & multi-select fields on Annotation
{
  "route": "/checkout",
  "text": "Complete Order",
  "selectedText": "Complete",
  "intent": "change",          // change | bug | suggestion | question | note
  "severity": "high",          // low | suggestion | medium | high | critical
  "kind": "feedback",          // feedback | placement | rearrange
  "isMultiSelect": false,
  "selectedWidgets": [         // WidgetIdentity[] when multi-selected
    { "id": "subtotal_row", "keyString": null, "widgetType": "Row", "isExplicitTarget": false }
  ],
  "elementBoundingBoxes": [    // WidgetBounds[] for group selections
    { "x": 24.0, "y": 420.0, "width": 320.0, "height": 44.0, "left": 24.0, "top": 420.0, "right": 344.0, "bottom": 464.0 }
  ],
  "metadata": {
    "path": "CheckoutPage > Scaffold > Column > ElevatedButton",
    "flutterComponents": "App > CheckoutPage > FooterActions > ElevatedButton",
    "nearbyElements": "SubtotalRow, PromoInput",
    "computedStyles": "padding: 16px 24px; radius: 8px",
    "accessibility": "Complete Order button"
  }
}''';

  static const String schemaLayoutAndSketchSnippet =
      '''// PlacementData.toJson() (when kind == AnnotationKind.placement)
"placement": {
  "componentType": "FilledButton",
  "label": "Button",
  "width": 140.0,
  "height": 40.0,
  "parentWidget": "Row",
  "relativeTarget": "OutlinedButton ('Cancel')",
  "direction": "after",
  "treePlacement": "inside Row after OutlinedButton ('Cancel')",
  "childIndex": 1,
  "totalChildren": 2,
  "parentBreadcrumb": "CheckoutPage > FooterBar > Row",
  "siblingBefore": "OutlinedButton ('Cancel')"
}

// RearrangeData.toJson() (when kind == AnnotationKind.rearrange)
"rearrange": {
  "selector": "OrderSummaryCard",
  "label": "Order Summary",
  "originalRect": { "x": 24.0, "y": 120.0, "width": 340.0, "height": 140.0, "left": 24.0, "top": 120.0, "right": 364.0, "bottom": 260.0 },
  "currentRect":  { "x": 24.0, "y": 280.0, "width": 340.0, "height": 140.0, "left": 24.0, "top": 280.0, "right": 364.0, "bottom": 420.0 },
  "direction": "after",
  "parentWidget": "Column",
  "childIndex": 2,
  "totalChildren": 4,
  "treePlacement": "after PaymentSection in Column"
}

// DrawingStroke.toJson() (when strokes.isNotEmpty)
"strokes": [
  {
    "points": [{ "x": 128.0, "y": 492.0 }, { "x": 240.0, "y": 492.0 }],
    "color": 4284704497,
    "strokeWidth": 3.0
  }
]''';

  static const String schemaLifecycleAndSourceSnippet =
      '''// Lifecycle, thread, viewport & Dart source fields on Annotation.toJson()
{
  "status": "inProgress",      // pending | inProgress | resolved | rejected
  "sourceFile": "lib/pages/checkout_page.dart:94",
  "sourceLocation": {
    "fileName": "checkout_page.dart",
    "filePath": "lib/pages/checkout_page.dart",
    "rawPath": "package:my_app/pages/checkout_page.dart",
    "line": 94,
    "column": 12
  },
  "sessionId": "default",
  "resolvedBy": "agent",
  "resolvedAt": "2026-12-06T12:08:12.000Z",
  "authorId": "dev_local",
  "isFixed": false,
  "isSubmitted": true,
  "scrollY": 180.0,
  "scrollX": 0.0,
  "tapPosition": { "x": 186.0, "y": 502.0 },
  "thread": [
    {
      "id": "msg_1733486600000",
      "role": "agent",         // "human" | "agent"
      "content": "Wrapped label with Flexible and bumped button minHeight to 48.",
      "timestamp": 1733486600000
    }
  ]
}''';

  static const String schemaDartModelSnippet =
      '''// lib/src/domain/annotation.dart
class Annotation {
  final String id;
  final String comment;
  final DateTime timestamp;
  final WidgetIdentity targetWidget;
  final WidgetBounds bounds;

  final String? route;
  final String? text;
  final AnnotationIntent intent;
  final AnnotationSeverity severity;
  final AnnotationStatus status;
  final String? selectedText;
  final List<WidgetIdentity> selectedWidgets;
  final Map<String, dynamic> metadata;

  final AnnotationKind kind;
  final bool isMultiSelect;
  final List<WidgetBounds> elementBoundingBoxes;
  final List<DrawingStroke> strokes;
  final PlacementData? placement;
  final RearrangeData? rearrange;
  final String? sourceFile;
  final WidgetSourceLocation? sourceLocation;
  final String? sessionId;
  final List<ThreadMessage> thread;
  final String? resolvedBy;
  final DateTime? resolvedAt;
  final String? authorId;
  final bool isFixed;
  final bool isSubmitted;
  final double scrollY;
  final double scrollX;
  final Offset? tapPosition;
}

// lib/src/domain/thread_message.dart
class ThreadMessage {
  final String id;
  final String role;      // "human" | "agent"
  final String content;
  final DateTime timestamp; // Serialized as millisecondsSinceEpoch int
}''';

  static const String schemaAdapterSnippet =
      '''// CopyFormat.agentationJson / AgentationFormatAdapter.adaptAll(...)
{
  "version": "1.0",
  "source": "flutter_agentation",
  "timestamp": "2026-12-06T12:00:00.000Z",
  "platform": "web",
  "screenSize": "1280×860",
  "count": 1,
  "annotations": [
    {
      "id": "ann_1733486400000",
      "type": "annotation",
      "kind": "feedback",
      "platform": "flutter",
      "comment": "Primary CTA wraps onto two lines on compact widths",
      "timestamp": "2026-12-06T12:00:00.000Z",
      "intent": "change",
      "severity": "high",
      "status": "pending",
      "element": {
        "type": "ElevatedButton",
        "identifier": "checkout_cta_btn",
        "key": "ValueKey('checkout_cta_btn')",
        "path": "CheckoutPage > Scaffold > Column > ElevatedButton",
        "text": "Complete Order",
        "route": "/checkout"
      },
      "bounds": { "x": 120.0, "y": 480.0, "width": 200.0, "height": 48.0 },
      "sourceFile": "lib/pages/checkout_page.dart:94",
      "sourceLocation": {
        "fileName": "checkout_page.dart",
        "filePath": "lib/pages/checkout_page.dart",
        "line": 94,
        "column": 12
      },
      "metadata": {
        "flutterComponents": "App > CheckoutPage > FooterActions > ElevatedButton"
      }
    }
  ]
}''';

  static const String schemaEventEnvelopeSnippet =
      '''// Emitted by FlutterMcpServer.broadcastAfsEvent on /sse, /events & /sessions/:id/events
{
  "type": "annotation.created",
  "timestamp": "2026-12-06T12:00:00.000Z",
  "sessionId": "default",
  "sequence": 1,
  "payload": { /* annotation, reply, sessionAction, or count map */ }
}

// All event types emitted by AgentationController & FlutterMcpServer:
// - annotation.created    (payload: annotation.toJson())
// - annotation.updated    (payload: annotation.toJson())
// - annotation.deleted    (payload: { "id": String, ... })
// - thread.message_added  (payload: { "annotationId": String, "message": ThreadMessage.toJson() })
// - annotations.submitted (payload: { "count": int, "markdown": String, "annotations": [...] })
// - annotations.cleared   (payload: { "count": int })
// - action.requested      (payload: { "action": String, "count": int, ... })''';

  static const String schemaJsonSchemaSnippet = r'''{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "FlutterAgentationAnnotation",
  "type": "object",
  "required": ["id", "comment", "timestamp", "targetWidget", "bounds"],
  "properties": {
    "id": { "type": "string" },
    "comment": { "type": "string" },
    "timestamp": { "type": "string", "format": "date-time" },
    "targetWidget": {
      "type": "object",
      "required": ["id", "widgetType", "isExplicitTarget"],
      "properties": {
        "id": { "type": "string" },
        "keyString": { "type": ["string", "null"] },
        "widgetType": { "type": "string" },
        "displayName": { "type": "string" },
        "isExplicitTarget": { "type": "boolean" }
      }
    },
    "bounds": {
      "type": "object",
      "required": ["x", "y", "width", "height", "left", "top", "right", "bottom"],
      "properties": {
        "x": { "type": "number" },
        "y": { "type": "number" },
        "width": { "type": "number" },
        "height": { "type": "number" },
        "left": { "type": "number" },
        "top": { "type": "number" },
        "right": { "type": "number" },
        "bottom": { "type": "number" }
      }
    },
    "route": { "type": "string" },
    "text": { "type": "string" },
    "intent": { "enum": ["change", "bug", "suggestion", "question", "note"] },
    "severity": { "enum": ["low", "suggestion", "medium", "high", "critical"] },
    "status": { "enum": ["pending", "inProgress", "resolved", "rejected"] },
    "kind": { "enum": ["feedback", "placement", "rearrange"] },
    "selectedText": { "type": "string" },
    "isMultiSelect": { "type": "boolean" },
    "sourceFile": { "type": "string" },
    "sessionId": { "type": "string" },
    "resolvedBy": { "type": "string" },
    "resolvedAt": { "type": "string", "format": "date-time" },
    "isFixed": { "type": "boolean" },
    "isSubmitted": { "type": "boolean" },
    "scrollX": { "type": "number" },
    "scrollY": { "type": "number" },
    "metadata": { "type": "object" },
    "thread": {
      "type": "array",
      "items": {
        "type": "object",
        "required": ["id", "role", "content", "timestamp"],
        "properties": {
          "id": { "type": "string" },
          "role": { "enum": ["human", "agent"] },
          "content": { "type": "string" },
          "timestamp": { "type": "integer" }
        }
      }
    }
  }
}''';

  static const String schemaExampleAnnotationSnippet = '''{
  "id": "ann_1733486400000",
  "comment": "Submit button clips vertically on narrow phone screens",
  "timestamp": "2026-12-06T12:00:00.000Z",
  "targetWidget": {
    "id": "checkout_cta_btn",
    "keyString": "ValueKey('checkout_cta_btn')",
    "widgetType": "ElevatedButton",
    "displayName": "ElevatedButton \\"Complete Order\\"",
    "isExplicitTarget": true
  },
  "bounds": {
    "x": 120.0,
    "y": 480.0,
    "width": 200.0,
    "height": 48.0,
    "left": 120.0,
    "top": 480.0,
    "right": 320.0,
    "bottom": 528.0
  },
  "route": "/checkout",
  "text": "Complete Order",
  "intent": "bug",
  "severity": "high",
  "status": "pending",
  "kind": "feedback",
  "sourceFile": "lib/pages/checkout_page.dart:94",
  "sourceLocation": {
    "fileName": "checkout_page.dart",
    "filePath": "lib/pages/checkout_page.dart",
    "line": 94,
    "column": 12
  },
  "metadata": {
    "path": "CheckoutPage > FooterBar > ElevatedButton",
    "flutterComponents": "App > CheckoutPage > FooterBar > ElevatedButton",
    "accessibility": "Complete Order button"
  }
}''';

  static const String schemaLayoutExampleSnippet = '''{
  "id": "ann_1733486670000",
  "comment": "Place a FilledButton next to Cancel",
  "timestamp": "2026-12-06T12:04:30.000Z",
  "targetWidget": {
    "id": "dialog_actions_row",
    "keyString": null,
    "widgetType": "Row",
    "isExplicitTarget": false
  },
  "bounds": {
    "x": 420.0,
    "y": 540.0,
    "width": 140.0,
    "height": 40.0,
    "left": 420.0,
    "top": 540.0,
    "right": 560.0,
    "bottom": 580.0
  },
  "intent": "suggestion",
  "severity": "suggestion",
  "status": "pending",
  "kind": "placement",
  "placement": {
    "componentType": "FilledButton",
    "label": "Primary Button",
    "width": 140.0,
    "height": 40.0,
    "parentWidget": "Row",
    "relativeTarget": "OutlinedButton ('Cancel')",
    "direction": "after",
    "treePlacement": "inside Row after OutlinedButton ('Cancel')",
    "childIndex": 1,
    "totalChildren": 2,
    "parentBreadcrumb": "CheckoutPage > FooterBar > Row",
    "siblingBefore": "OutlinedButton ('Cancel')"
  }
}''';

  static const String schemaMarkdownOutputSnippet =
      '''## Page Feedback: /checkout
**App:** Checkout App
**Platform:** web
**Screen Size:** 1280×860
**Viewport:** 1280×860

### 1. ElevatedButton
**Location:** CheckoutPage > FooterBar > ElevatedButton
**Source:** lib/pages/checkout_page.dart:94
**Flutter:** App > CheckoutPage > FooterBar > ElevatedButton
**Feedback:** Submit button clips vertically on narrow phone screens''';

  // ── MCP Page Remaining Strings & Tables ──
  static const String mcpSecInstallation = 'Installation';
  static const String mcpSecQuickStart = 'Quick Start';
  static const String mcpSecCliCommands = 'CLI Commands';
  static const String mcpSecServerOptions = 'Server Options';
  static const String mcpSecBrowserOrigins = 'Browser Origins';
  static const String mcpSecTools = 'MCP Tools';
  static const String mcpSecHandsFree = 'Hands-Free Mode';
  static const String mcpSecCritique = 'Critique Mode';
  static const String mcpSecSelfDriving = 'Self-Driving Mode';
  static const String mcpSecDartTypes = 'Dart Types';

  static const String mcpInstallTitle = 'Installation';
  static const String mcpInstallDesc =
      'Dart 3.12+ and Flutter 3.16+ are supported. Both the embedded dart:io MCP server and standalone bridge CLI ship inside the flutter_agentation package:';
  static const String mcpCliTerminalLabel = 'CLI Terminal';
  static const String mcpCliFlagsLabel = 'CLI Flags';
  static const String mcpBrowserOriginsTitle =
      'Browser origins and bridge delivery';
  static const String mcpBrowserOriginsDesc =
      'FlutterMcpServer sets Access-Control-Allow-Origin headers for GET, POST, PATCH, DELETE, and OPTIONS preflight requests so Flutter Web dev servers (e.g. localhost:3000) can sync seamlessly with the standalone daemon on port 4747 over /sync, while Android emulators connect via automatic adb forward tcp:4747.';
  static const String mcpBridgeLabel = 'Web & Multi-Platform Bridge';
  static const String mcpBridgeCode =
      'dart run flutter_agentation:mcp --port 4747';
  static const String mcpAgentRulesLabel = 'CLAUDE.md / AGENTS.md';
  static const String mcpDartModelLabel = 'lib/src/domain/annotation.dart';

  static const String mcpModeCritiqueTitle = 'Critique Mode';
  static const String mcpModeCritiqueDesc =
      'Inspect the running Flutter app and create programmatic review annotations via agentation_create_annotation so the team can triage spacing, hierarchy, and polish in the toolbar:';
  static const List<String> mcpModeCritiqueSteps = [
    'Call agentation_get_app_info and inspect active routes and screen geometry',
    'Identify visual, contrast, alignment, or overflow issues across screens',
    'Drop canvas pins with agentation_create_annotation (comment, x/y, and severity)',
    'Review queued pins in the floating Flutter toolbar before applying fixes',
  ];
  static const String mcpModeCritiqueExampleTitle = 'Example prompt';
  static const String mcpModeCritiqueExample =
      'Critique the Flutter UI at http://localhost:3000 and create pins for layout issues.';

  static const String mcpModeSelfDrivingTitle = 'Self-Driving Mode';
  static const String mcpModeSelfDrivingDesc =
      'Pair agentation_watch_annotations and /flutter-agentation-review-feedback in a single closed loop: annotate issues, patch Dart widgets, hot-restart to verify, and resolve:';
  static const List<String> mcpModeSelfDrivingSteps = [
    'Inspect screen and post or read pending annotations via MCP tools',
    'Locate exact Dart files from sourceFile / sourceLocation metadata and edit code',
    'Verify visually after hot reload / hot restart on Desktop, Mobile, or Web',
    'Call agentation_resolve with a summary of the change and continue',
  ];

  static const List<String> mcpDiagramTabs = ['All', 'Inbound', 'Outbound'];
  static const String mcpDiagLegendInbound = '→  Inbound (App to Agent)';
  static const String mcpDiagLegendOutbound = '←  Outbound (Agent to App)';
  static const String mcpDiagLegendStore = '↕  Shared Store';
  static const String mcpDiagFlutterTitle = 'Flutter App';
  static const String mcpDiagFlutterSub = 'Toolbar :3000';
  static const String mcpDiagHttpTitle = 'HTTP';
  static const String mcpDiagHttpSub = ':4747';
  static const String mcpDiagMcpTitle = 'MCP';
  static const String mcpDiagMcpSub = 'stdio / sse';
  static const String mcpDiagStoreTitle = 'Shared Session Store';
  static const String mcpDiagStoreSub = 'Annotations · AST · Status';
  static const String mcpDiagAgentTitle = 'AI Agent';
  static const String mcpDiagAgentSub = 'Claude / Cursor';
  static const String mcpDiagPostLabel = 'POST /annotations';
  static const String mcpDiagSseLabel = 'SSE /events';
  static const String mcpDiagPendingLabel = 'get_pending';
  static const String mcpDiagResolveLabel = 'resolve';

  static const String mcpColMethod = 'METHOD';
  static const String mcpColEndpoint = 'ENDPOINT';
  static const String mcpColDescription = 'DESCRIPTION';
  static const List<({String method, String path, String description})>
  mcpEndpoints = [
    (
      method: 'GET',
      path: '/health, /status',
      description:
          'Server health check, active platform, port, and connected client count.',
    ),
    (
      method: 'GET',
      path: '/sse, /events',
      description:
          'Server-Sent Events stream for live annotation additions, status changes, and action requests.',
    ),
    (
      method: 'POST',
      path: '/mcp, /messages',
      description:
          'JSON-RPC 2.0 protocol endpoint for agent tool invocations and initialization.',
    ),
    (
      method: 'GET',
      path: '/pending',
      description:
          'Retrieves all active, submitted annotations across sessions.',
    ),
    (
      method: 'POST',
      path: '/sessions/{id}/action',
      description: 'Triggers a sync action and dispatches configured webhooks.',
    ),
    (
      method: 'POST',
      path: '/annotations/{id}/thread',
      description:
          'Appends a comment from an agent or developer into the annotation thread.',
    ),
    (
      method: 'PATCH',
      path: '/annotations/{id}',
      description:
          'Updates annotation status (open, in_progress, resolved, rejected).',
    ),
    (
      method: 'DELETE',
      path: '/annotations/{id}',
      description: 'Deletes a resolved or dismissed annotation.',
    ),
  ];

  static const String mcpColTool = 'TOOL';
  static const String mcpColParams = 'PARAMETERS';
  static const String mcpDashNone = '—';
  static const String mcpToolsAliasesNote =
      'Aliases: get_annotations · get_latest_annotation · resolve_annotation · clear_annotations   (* required, ? optional)';
  static const List<({String name, String params, String description})>
  mcpTools = [
    (
      name: 'agentation_list_sessions',
      params: '—',
      description: 'List all active Flutter sessions and routes.',
    ),
    (
      name: 'agentation_get_session',
      params: 'sessionId?',
      description: 'Get a session and all of its annotations.',
    ),
    (
      name: 'agentation_get_pending',
      params: 'sessionId?',
      description:
          'Get pending items for a session with source locations and bounds.',
    ),
    (
      name: 'agentation_get_all_pending',
      params: '—',
      description:
          'Get all pending feedback, placement, and rearrange items across sessions.',
    ),
    (
      name: 'agentation_get_app_info',
      params: '—',
      description:
          'Return app name, platform, viewport size, theme mode, and counts.',
    ),
    (
      name: 'agentation_acknowledge',
      params: 'annotationId*',
      description: 'Mark an annotation as acknowledged in the toolbar.',
    ),
    (
      name: 'agentation_resolve',
      params: 'annotationId*',
      description: 'Mark an annotation resolved with an optional summary.',
    ),
    (
      name: 'agentation_dismiss',
      params: 'annotationId*, reason*',
      description: 'Dismiss an annotation with a reason.',
    ),
    (
      name: 'agentation_reply',
      params: 'annotationId*, message*',
      description: 'Append a reply message to an annotation thread.',
    ),
    (
      name: 'agentation_watch_annotations',
      params: 'sessionId?, batchWindowSeconds?, timeoutSeconds?',
      description:
          'Long-poll until new annotations arrive and return them as a batch.',
    ),
    (
      name: 'agentation_create_annotation',
      params: 'comment*, x?, y?, severity?',
      description:
          'Create a pin on the live canvas with optional coordinates and severity.',
    ),
  ];

  // ── API Page ──
  static const String apiSecOverview = 'Overview';
  static const String apiSecProps = 'Parameters';
  static const String apiSecBasicUsage = 'Basic Usage';
  static const String apiSecCopyFormats = 'Copy Formats';
  static const String apiSecIdentifiers = 'Identifiers';
  static const String apiSecOpenInEditor = 'Open in Editor';
  static const String apiSecRoutingShortcuts = 'Routing & Shortcuts';
  static const String apiSecAnnotationType = 'Annotation Type';
  static const String apiSecHttpApi = 'HTTP API';
  static const String apiSecRealTimeEvents = 'Real-Time Events';
  static const String apiSecStorage = 'Storage';
  static const String apiSecProgrammaticUsage = 'Programmatic Usage';

  static const String apiPageTitle = 'API';
  static const String apiPageSubtitle =
      'Programmatic Dart configuration, callbacks, domain models, and REST/SSE endpoints for integrating Flutter Agentation into custom workflows.';
  static const String apiOverviewHeading = 'Overview';
  static const String apiOverviewIntro =
      'FlutterAgentation exposes typed Dart callbacks, an AgentationController state store, and an HTTP/JSON-RPC server so you can connect feedback to backends, IDE commands, or custom AI agents:';
  static const List<String> apiOverviewBullets = [
    'Attach lifecycle callbacks for annotation creation, edits, copies, and batch submissions.',
    'Read strongly typed Annotation, WidgetBounds, WidgetIdentity, and WidgetSourceLocation payloads.',
    'Query sessions, post thread replies, or listen to real-time SSE streams over port 4747.',
  ];
  static const String apiParametersHeading = 'Parameters';
  static const String apiParametersDesc =
      'Configuration arguments accepted by FlutterAgentation(...) and FlutterAgentation.builder(...):';
  static const String apiColParameter = 'PARAMETER';
  static const String apiColTypeDefault = 'TYPE / DEFAULT';
  static const String apiBasicUsageHeading = 'Basic usage';
  static const String apiBasicUsageDesc =
      'Receive annotation events directly from your MaterialApp root:';
  static const String apiCopyFormatsHeading = 'Copy formats';
  static const String apiCopyFormatsDesc =
      'Choose CopyFormat and OutputDetailLevel to tailor clipboard exports without changing MCP payloads:';
  static const String apiCopyFormatsLabel = 'CopyFormat & OutputDetailLevel';
  static const String apiIdentifiersHeading = 'Identifiers';
  static const String apiIdentifiersDesc =
      'Wrap critical widgets in AgentationTarget or attach explicit Keys so WidgetIdentityResolver emits stable, grep-friendly names:';
  static const String apiIdentifiersLabel = 'AgentationTarget';
  static const String apiOpenInEditorHeading = 'Open in editor';
  static const String apiOpenInEditorDesc =
      'Provide onOpenSource when widget creation tracking (--track-widget-creation) resolves a Dart source file and line number:';
  static const String apiOpenInEditorLabel = 'Source navigation callback';
  static const String apiRoutingHeading = 'Routing & shortcuts';
  static const String apiRoutingDesc =
      'RouteResolver captures the active ModalRoute name on each annotation automatically. Single-key shortcuts (P, L, H, C, S, X) pause automatically while typing in text inputs.';
  static const String apiAnnotationTypeHeading = 'Annotation type';
  static const String apiAnnotationTypeDesc =
      'Core domain entity defined in lib/src/domain/annotation.dart:';
  static const String apiHttpApiHeading = 'HTTP API';
  static const String apiHttpApiDesc =
      'Exposed on port 4747 by both the embedded FlutterMcpServer (dart:io) and standalone flutter_agentation:mcp daemon:';
  static const String apiRealTimeHeading = 'Real-time events';
  static const String apiRealTimeDesc =
      'Subscribe to live Server-Sent Events (SSE) for annotation.created, annotation.updated, annotation.deleted, thread.message_added, annotations.submitted, annotations.cleared, and action.requested events:';
  static const String apiSseLabel = 'SSE Endpoints';
  static const String apiStorageHeading = 'Storage';
  static const String apiStorageDesc =
      'Annotations and settings persist automatically using conditional compilation (dart:io file storage on desktop/mobile via annotations_storage_io.dart and browser local storage via annotations_storage_web.dart), plus MemoryAnnotationStorage and LocalAnnotationStorage for custom stores.';
  static const String apiProgrammaticHeading = 'Programmatic usage';
  static const String apiProgrammaticDesc =
      'Instantiate AgentationController and FlutterMcpServer directly when orchestrating headless exports or embedded tooling:';
  static const String apiProgrammaticLabel =
      'AgentationController & FlutterMcpServer';

  static const List<({String col1, String col2, String col3})>
  apiParameterRows = [
    (
      col1: 'onAnnotationAdd',
      col2: 'ValueChanged<Annotation>?',
      col3: 'Invoked when a new annotation pin or placement is created.',
    ),
    (
      col1: 'onAnnotationUpdate',
      col2: 'ValueChanged<Annotation>?',
      col3:
          'Invoked when an existing annotation comment, status, or thread updates.',
    ),
    (
      col1: 'onAnnotationDelete',
      col2: 'ValueChanged<Annotation>?',
      col3: 'Invoked when a single annotation pin is deleted.',
    ),
    (
      col1: 'onAnnotationsClear',
      col2: 'ValueChanged<List<Annotation>>?',
      col3: 'Invoked when all annotations are cleared from the canvas.',
    ),
    (
      col1: 'onCopy',
      col2: 'ValueChanged<String>?',
      col3: 'Receives the formatted string whenever Copy executes.',
    ),
    (
      col1: 'onSubmit',
      col2: 'FutureOr<void> Function(...)?',
      col3:
          'Awaited callback receiving exported output and annotation list on Send.',
    ),
    (
      col1: 'copyToClipboard',
      col2: 'bool = true',
      col3:
          'Writes exported output to Clipboard unless disabled for custom onCopy.',
    ),
    (
      col1: 'endpoint',
      col2: 'String?',
      col3: 'MCP server or bridge HTTP URL (e.g. http://localhost:4747).',
    ),
    (
      col1: 'sessionId',
      col2: 'String?',
      col3: 'Optional pre-existing Agent Sync session identifier.',
    ),
    (
      col1: 'onSessionCreated',
      col2: 'ValueChanged<String>?',
      col3: 'Called when an Agent Sync session handshake completes.',
    ),
    (
      col1: 'webhookUrl',
      col2: 'String?',
      col3: 'Destination URL for real-time HTTP webhook notifications.',
    ),
    (
      col1: 'appName',
      col2: 'String?',
      col3: 'Application name embedded into copied output and MCP metadata.',
    ),
    (
      col1: 'enableKeyboardShortcuts',
      col2: 'bool = true',
      col3: 'Enables global shortcut handling via AgentationShortcuts.',
    ),
    (
      col1: 'copyFormat',
      col2: 'CopyFormat?',
      col3: 'Sets default copy export format (feedback, markdown, json, etc.).',
    ),
    (
      col1: 'initialDetailLevel',
      col2: 'OutputDetailLevel?',
      col3:
          'Initial verbosity level: compact, standard, detailed, or forensic.',
    ),
    (
      col1: 'onOpenSource',
      col2: 'ValueChanged<String>?',
      col3:
          'Optional callback hook stored on FlutterAgentation and AgentationController for source file links.',
    ),
    (
      col1: 'debugOnly',
      col2: 'bool = true',
      col3: 'Automatically bypasses overlay in profile/release builds.',
    ),
    (
      col1: 'highlightStyle',
      col2: 'HighlightStyle',
      col3:
          'Customizes hover strokeColor, fillColor, strokeWidth, and badge styling.',
    ),
  ];

  static const List<({String col1, String col2, String col3})> apiHttpRows = [
    (
      col1: 'POST',
      col2: '/sessions',
      col3: 'Create or register an active inspection session.',
    ),
    (
      col1: 'GET',
      col2: '/sessions',
      col3: 'List active sessions on the running server.',
    ),
    (
      col1: 'GET',
      col2: '/sessions/:id',
      col3: 'Fetch session metadata and annotations.',
    ),
    (
      col1: 'POST',
      col2: '/sessions/:id/annotations',
      col3: 'Add an annotation to a session.',
    ),
    (
      col1: 'GET',
      col2: '/pending',
      col3: 'Retrieve all pending (unresolved) annotations.',
    ),
    (
      col1: 'PATCH',
      col2: '/annotations/:id',
      col3:
          'Update annotation status (pending, in_progress, resolved, dismissed).',
    ),
    (
      col1: 'POST',
      col2: '/annotations/:id/thread',
      col3: 'Append a reply message to an annotation thread.',
    ),
    (
      col1: 'DELETE',
      col2: '/annotations/:id',
      col3: 'Remove a resolved or dismissed annotation.',
    ),
    (
      col1: 'GET',
      col2: '/health, /status',
      col3: 'Server health check, port, platform, and connection status.',
    ),
  ];

  static const String apiBasicUsageSnippet =
      '''import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: FlutterAgentation.builder(
        appName: 'Checkout App',
        onAnnotationAdd: (Annotation annotation) {
          debugPrint('\${annotation.targetWidget.name}: \${annotation.comment}');
        },
      ),
      home: const HomeScreen(),
    );
  }
}''';

  static const String apiCopyFormatsSnippet = '''MaterialApp(
  builder: FlutterAgentation.builder(
    copyFormat: CopyFormat.feedback, // feedback | markdown | json | agentationJson | source | attributes
    initialDetailLevel: OutputDetailLevel.standard, // compact | standard | detailed | forensic
    onCopy: (String output) {
      debugPrint('Copied \${output.length} chars');
    },
  ),
  home: const HomeScreen(),
)''';

  static const String apiIdentifiersSnippet = '''AgentationTarget(
  id: 'checkout_pay_button',
  child: ElevatedButton(
    key: const ValueKey('pay_now_btn'),
    onPressed: _submitOrder,
    child: const Text('Pay Now'),
  ),
)''';

  static const String apiOpenInEditorSnippet = '''MaterialApp(
  builder: FlutterAgentation.builder(
    // Source location hook stored on FlutterAgentation / AgentationController
    onOpenSource: (String sourceFile) {
      debugPrint('Open in IDE: \$sourceFile');
    },
  ),
  home: const HomeScreen(),
)''';

  static const String apiAnnotationTypeSnippet = '''class Annotation {
  final String id;
  final String comment;
  final DateTime timestamp;
  final WidgetIdentity targetWidget;
  final WidgetBounds bounds;

  final String? route;
  final String? text;
  final String? selectedText;
  final WidgetSourceLocation? sourceLocation;
  final AnnotationIntent intent;    // change | bug | suggestion | question | note
  final AnnotationSeverity severity; // low | suggestion | medium | high | critical
  final AnnotationStatus status;     // pending | inProgress | resolved | rejected

  final AnnotationKind kind;         // feedback | placement | rearrange
  final PlacementData? placement;
  final RearrangeData? rearrange;
  final List<ThreadMessage> thread;
  final List<DrawingStroke> strokes;
  final Map<String, dynamic> metadata;
}''';

  static const String apiSseCurlSnippet =
      '''# Subscribe to live SSE events (annotations, thread replies, action requests)
curl -N http://127.0.0.1:4747/sse

# Subscribe to session-filtered SSE stream
curl -N http://127.0.0.1:4747/sessions/:id/events

# Check MCP server health & platform status
curl http://127.0.0.1:4747/status''';

  static const String apiProgrammaticSnippet =
      '''import 'package:flutter_agentation/flutter_agentation.dart';

Future<void> main() async {
  final controller = AgentationController(
    endpoint: 'http://127.0.0.1:4747',
  );

  // Export structured feedback or start the embedded dart:io MCP server
  final markdown = await controller.exportAnnotations(
    format: ExportFormat.markdown,
  );
  await controller.mcpServer.start(port: 4747);
}''';

  // ── Webhooks Page ──
  static const String webhooksFlowTitle = 'Webhook Dispatch Flow';
  static const String webhooksFlowSubtitle =
      'Outbound HTTP POST with X-Agentation-Delivery-Id & bounded backoff.';
  static const String webhooksRuntimeTitle =
      'Runtime Configuration & Test Ping';
  static const String webhooksRuntimeDesc =
      'You can also update and verify webhook URLs live without rebuilding:';
  static const List<String> webhooksRuntimeBullets = [
    'Open the floating toolbar and navigate to Settings > MCP & Webhooks',
    'Enter your target HTTP/HTTPS URL in the Webhook URL field to persist it in app settings',
    'Click Test Webhook Ping to dispatch a live test.ping payload (message, timestamp, platform)',
    'Confirm the panel reports Success (200 OK) before sending real feedback annotations',
  ];
  static const String webhooksProgrammaticTitle = 'Programmatic Event Dispatch';
  static const String webhooksProgrammaticDesc =
      'Send custom events directly from your app using AgentationController.notifyWebhook:';
  static const String webhooksProgrammaticLabel = 'Dart Controller API';
  static const String webhooksHeadersTitle = 'HTTP Request Headers';
  static const String webhooksHeadersDesc =
      'Every outbound POST sets standard identification and deduplication headers:';
  static const String webhooksPayloadTitle = 'Payload Format & Examples';
  static const String webhooksPayloadDesc =
      'AgentSyncClient wraps each dispatch with event, timestamp (Unix ms), top-level event keys, and a data alias. Switch tabs to preview standard JSON or relay templates:';
  static const String webhooksHttpHeadersLabel = 'HTTP Headers';
  static const String webhooksPayloadSchemaLabel =
      'Payload Schema (application/json)';
  static const String webhooksEventsTitle = 'Webhook Events';
  static const String webhooksEventsDesc =
      'All lifecycle and toolbar events dispatched with their payload fields and X-Agentation-Event header:';
  static const String webhooksRetriesServerTitle =
      'Handling Retries on Your Server';
  static const String webhooksRetriesServerDesc =
      'Track X-Agentation-Delivery-Id values in memory or Redis and return HTTP 2xx quickly so transient retries never create duplicate tickets:';
  static const String webhooksHandlerFile = 'webhook_handler.dart';

  static const List<String> webhooksPayloadTabs = [
    'Generic JSON',
    'Slack Incoming',
    'Discord Webhook',
  ];
  static const List<String> webhooksDiagramTabs = [
    'All',
    'Dispatch',
    'Retry / Ack',
  ];
  static const String webhooksDiagLegendDispatch =
      '→  Outbound POST (App to Endpoint)';
  static const String webhooksDiagLegendRetry =
      '←  Ack / Retry (2xx · 429 / 5xx)';
  static const String webhooksDiagLegendBackoff = '↕  Backoff & Delivery ID';
  static const String webhooksDiagAppTitle = 'Flutter App';
  static const String webhooksDiagAppSub = 'Controller / UI';
  static const String webhooksDiagHostTitle = 'Webhook Host';
  static const String webhooksDiagHostSub = 'Slack · CI · API';
  static const String webhooksDiagDispatcherTitle = 'Dispatcher';
  static const String webhooksDiagDispatcherSub = 'X-Delivery-Id';
  static const String webhooksDiagPolicyTitle = 'Retry Policy';
  static const String webhooksDiagPolicySub = 'maxRetries: 3';
  static const String webhooksDiagBackoffTitle = 'Backoff & Header Policy';
  static const String webhooksDiagBackoffSub = '1s–30s · Jitter · Retry-After';
  static const String webhooksDiagNotifyLabel = 'notifyWebhook';
  static const String webhooksDiagOkLabel = '200 OK';
  static const String webhooksDiagPostLabel = 'POST JSON';
  static const String webhooksDiagRetryCodesLabel = '429 / 5xx';

  static const String webhooksColHeader = 'HEADER';
  static const String webhooksColExample = 'EXAMPLE';
  static const String webhooksColPurpose = 'PURPOSE';
  static const List<({String header, String example, String purpose})>
  webhooksHeaders = [
    (
      header: 'Content-Type',
      example: 'application/json',
      purpose: 'UTF-8 JSON payload encoding for all outbound requests.',
    ),
    (
      header: 'User-Agent',
      example: 'Agentation-Webhook/1.0',
      purpose:
          'Identifies traffic originating from the Flutter Agentation client.',
    ),
    (
      header: 'X-Agentation-Delivery-Id',
      example: 'del_1747578720_48219',
      purpose:
          'Stable ID per logical dispatch, reused on retries for deduplication.',
    ),
    (
      header: 'X-Agentation-Event',
      example: 'annotation.created',
      purpose: 'Matches the dispatched event name for fast receiver routing.',
    ),
  ];

  static const String webhooksColSetting = 'SETTING';
  static const String webhooksColDefault = 'DEFAULT';
  static const String webhooksColBehavior = 'BEHAVIOR';
  static const List<({String setting, String value, String behavior})>
  webhooksRetryPolicies = [
    (
      setting: 'maxRetries',
      value: '3 retries',
      behavior: '1 initial delivery plus up to 3 retry attempts (4 total).',
    ),
    (
      setting: 'backoff',
      value: 'Exponential',
      behavior:
          'Scales from 1000ms base delay (base * 2^attempt) with 0%–25% jitter.',
    ),
    (
      setting: 'maxDelayMs',
      value: '30000 ms',
      behavior:
          'Caps per-retry backoff and parsed Retry-After header delays at 30s.',
    ),
    (
      setting: 'timeoutMs',
      value: '10000 ms',
      behavior: 'Aborts each webhook POST attempt after a 10-second timeout.',
    ),
    (
      setting: 'retryTriggers',
      value: '429 & 5xx',
      behavior:
          'Retries network errors, timeouts, HTTP 429, and 5xx server responses.',
    ),
    (
      setting: 'deduplication',
      value: 'Delivery ID',
      behavior:
          'Reuses the same X-Agentation-Delivery-Id header across all retries.',
    ),
  ];

  static const String webhooksColEvent = 'EVENT';
  static const String webhooksColPayloadKeys = 'PAYLOAD KEYS';
  static const List<({String event, String payloadKeys, String description})>
  webhooksEvents = [
    (
      event: 'annotation.created',
      payloadKeys: 'sessionId?, annotation',
      description: 'Dispatched when a new UI feedback pin is created.',
    ),
    (
      event: 'annotation.updated',
      payloadKeys: 'sessionId?, annotation',
      description:
          'Dispatched when comment, intent, severity, or status changes.',
    ),
    (
      event: 'annotation.deleted',
      payloadKeys: 'id, annotation, sessionId?',
      description: 'Dispatched when an annotation pin is removed.',
    ),
    (
      event: 'thread.message_added',
      payloadKeys: 'sessionId?, annotationId, message, annotation',
      description: 'Dispatched when a human or agent adds a thread reply.',
    ),
    (
      event: 'agent.action_requested',
      payloadKeys: 'sessionId, result',
      description: 'Dispatched when an AI action sync completes via Send.',
    ),
    (
      event: 'submit',
      payloadKeys: 'output, annotations, sessionId?',
      description: 'Dispatched when draft annotations are submitted manually.',
    ),
    (
      event: 'annotations.cleared',
      payloadKeys: 'annotations, count',
      description: 'Dispatched when all annotations in memory are cleared.',
    ),
    (
      event: 'test.ping',
      payloadKeys: 'message, timestamp, platform',
      description:
          'Dispatched from Settings > MCP & Webhooks > Test Webhook Ping.',
    ),
  ];

  static const String webhooksCustomDispatchSnippet =
      '''// Dispatch custom webhook events via AgentationController
final ok = await controller.notifyWebhook(
  'review.requested',
  {
    'sessionId': 'sess_mobile_checkout',
    'reviewer': 'design-team',
  },
);''';

  static const String webhooksHttpHeadersSnippet =
      '''Content-Type: application/json; charset=utf-8
User-Agent: Agentation-Webhook/1.0
X-Agentation-Delivery-Id: del_1747578720000_48219
X-Agentation-Event: annotation.created''';

  static const String webhooksGenericJsonSnippet = '''{
  "event": "annotation.created",
  "timestamp": 1747578720000,
  "id": "ann_1729864200000",
  "targetWidget": {
    "widgetType": "ElevatedButton",
    "keyString": "action_btn"
  },
  "bounds": {
    "x": 140.0,
    "y": 280.0,
    "width": 190.0,
    "height": 56.0
  },
  "sourceFile": "lib/screens/dashboard.dart:64",
  "comment": "Use primary style with 24.0 padding"
}''';

  static const String webhooksSlackJsonSnippet = '''{
  "text": "New UI pin on ElevatedButton",
  "blocks": [
    {
      "type": "section",
      "text": {
        "type": "mrkdwn",
        "text": "*Pin:* `dashboard.dart:64`\\nUse 24.0 padding"
      }
    }
  ]
}''';

  static const String webhooksDiscordJsonSnippet = '''{
  "content": "**Flutter Agentation Feedback Event**",
  "embeds": [
    {
      "title": "ElevatedButton (dashboard.dart:64)",
      "description": "Use primary style with 24.0 padding",
      "color": 2451950
    }
  ]
}''';

  static const String webhooksReceiverSnippet =
      '''// Deduplicate retries with X-Agentation-Delivery-Id
final seenIds = <String>{};

void handleWebhook(HttpRequest req, String body) {
  final event = req.headers.value('x-agentation-event');
  final id = req.headers.value('x-agentation-delivery-id');
  if (id != null && !seenIds.add(id)) {
    req.response.statusCode = HttpStatus.ok;
    return;
  }
  final json = jsonDecode(body) as Map<String, dynamic>;
  debugPrint('Webhook \$event: \${json['event']}');
}''';
}
