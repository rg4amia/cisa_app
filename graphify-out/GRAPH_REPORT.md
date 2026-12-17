# Graph Report - cisa_app  (2026-12-17)

## Corpus Check
- 48 files · ~16,993 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 278 nodes · 364 edges · 21 communities (17 shown, 4 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 18 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Win32Window
- package:flutter/material.dart
- home_page.dart
- my_application.cc
- FlutterMacOS
- win32_window.cpp
- StatelessWidget
- AppDelegate
- wWinMain
- manifest.json
- cisa_modules.dart
- app.dart
- widget_test.dart
- RegisterPlugins
- MainActivity.kt
- cisa_app
- LaunchImage.imageset/README.md

## God Nodes (most connected - your core abstractions)
1. `Win32Window` - 24 edges
2. `MessageHandler` - 12 edges
3. `FlutterWindow` - 10 edges
4. `Create` - 10 edges
5. `WndProc` - 10 edges
6. `MessageHandler` - 9 edges
7. `_MyApplication` - 7 edges
8. `OnCreate` - 7 edges
9. `WindowClassRegistrar` - 7 edges
10. `Destroy` - 7 edges

## Surprising Connections (you probably didn't know these)
- `OnCreate` --calls--> `RegisterPlugins()`  [INFERRED]
  windows/runner/flutter_window.h → windows/flutter/generated_plugin_registrant.cc
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  windows/runner/main.cpp → windows/runner/utils.cpp
- `Win32Window::Win32Window()` --calls--> `Destroy`  [INFERRED]
  windows/runner/win32_window.cpp → windows/runner/win32_window.h
- `my_application_activate()` --calls--> `fl_register_plugins()`  [INFERRED]
  linux/runner/my_application.cc → linux/flutter/generated_plugin_registrant.cc
- `main()` --calls--> `my_application_new()`  [INFERRED]
  linux/runner/main.cc → linux/runner/my_application.cc

## Import Cycles
- None detected.

## Communities (21 total, 4 thin omitted)

### Community 0 - "Win32Window"
Cohesion: 0.07
Nodes (33): RECT, unique_ptr, DartProject, HWND, LPARAM, LRESULT, UINT, WPARAM (+25 more)

### Community 1 - "package:flutter/material.dart"
Cohesion: 0.07
Nodes (27): app/app.dart, dart:html, dart:ui_web, main, build, modules, ModuleShortcuts, onOpen (+19 more)

### Community 2 - "home_page.dart"
Cohesion: 0.08
Nodes (25): Bindings, GetView, GetxController, home_controller.dart, IconData, dependencies, HomeBinding, changeTab (+17 more)

### Community 3 - "my_application.cc"
Cohesion: 0.09
Nodes (22): FlPluginRegistry, FlView, GApplication, gboolean, gchar, GObject, GtkApplication, fl_register_plugins() (+14 more)

### Community 4 - "FlutterMacOS"
Cohesion: 0.10
Nodes (16): Cocoa, Flutter, FlutterMacOS, FlutterPluginRegistry, FlutterSceneDelegate, FlutterViewController, Foundation, SceneDelegate (+8 more)

### Community 5 - "win32_window.cpp"
Cohesion: 0.15
Nodes (22): HWND, LPARAM, LRESULT, UINT, wchar_t, WPARAM, EnableFullDpiSupportIfAvailable(), Scale() (+14 more)

### Community 6 - "StatelessWidget"
Cohesion: 0.09
Nodes (21): cisa_modules.dart, ../home/home_controller.dart, CisaApp, _DashboardView, _SummaryCard, build, _Bullet, ModulesPage (+13 more)

### Community 7 - "AppDelegate"
Cohesion: 0.16
Nodes (10): Any, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, AppDelegate, Bool, AppDelegate, Bool (+2 more)

### Community 8 - "wWinMain"
Cohesion: 0.22
Nodes (9): _In_, _In_opt_, string, vector, wWinMain(), wchar_t, CreateAndAttachConsole(), GetCommandLineArguments() (+1 more)

### Community 9 - "manifest.json"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 10 - "cisa_modules.dart"
Cohesion: 0.20
Nodes (9): CisaModuleContent, cisaModules, goals, keyPoints, module, summary, title, week (+1 more)

### Community 11 - "app.dart"
Cohesion: 0.22
Nodes (8): build, ../modules/home/home_binding.dart, ../modules/home/home_page.dart, ../modules/modules/modules_page.dart, ../modules/quiz/quiz_page.dart, ../modules/revision/revision_page.dart, ../modules/settings/settings_page.dart, ../theme/app_theme.dart

### Community 12 - "widget_test.dart"
Cohesion: 0.50
Nodes (3): package:cisa_app/app/app.dart, package:flutter_test/flutter_test.dart, main

## Knowledge Gaps
- **69 isolated node(s):** `build`, `main`, `dependencies`, `currentIndex`, `selectedModuleWeek` (+64 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `FlutterWindow` connect `Win32Window` to `wWinMain`, `FlutterMacOS`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Why does `Win32Window` connect `Win32Window` to `wWinMain`, `win32_window.cpp`?**
  _High betweenness centrality (0.080) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `MessageHandler` (e.g. with `Destroy` and `GetClientArea`) actually correct?**
  _`MessageHandler` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `build`, `main`, `dependencies` to the rest of the system?**
  _69 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Win32Window` be split into smaller, more focused modules?**
  _Cohesion score 0.07142857142857142 - nodes in this community are weakly interconnected._
- **Should `package:flutter/material.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.06653225806451613 - nodes in this community are weakly interconnected._
- **Should `home_page.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.07936507936507936 - nodes in this community are weakly interconnected._