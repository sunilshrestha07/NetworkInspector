# network_inspector

A from-scratch, Chucker-style debug network inspector for Flutter apps using
Dio. Captures every request/response through a Dio interceptor, keeps a
bounded in-memory log, and exposes a Material 3 UI to search, filter and
inspect traffic.

Runs in debug builds, and in profile and release builds only when
`showChucker: true` is passed. Captured traffic includes auth headers, cookies
and bodies, so keep it off in builds shipped to end users.

## Setup

```dart
NetworkInspector.initialize(
  navigatorKey: navigatorKey, // your app's root GlobalKey<NavigatorState>
  notificationsPlugin: flutterLocalNotificationsPlugin, // optional
  showChucker: true, // turns capturing on, in every build mode
);
```

The notification title (e.g. "Chandragiri Chucker") is picked up automatically
from the host app's own name — no config needed, the same way the
notification's icon is automatically the host app's icon. Pass `appName: '...'`
to `initialize()` only if you want to override it.

```dart
dio.interceptors.add(NetworkInspectorInterceptor());
```

The interceptor follows the `showChucker` value given to `initialize()`, which
defaults to `false`. Pass `true` or `false` to the interceptor only to override
it for one Dio instance.

Route notification taps to the inspector:

```dart
onDidReceiveNotificationResponse: (response) {
  if (NetworkInspector.isRelevantPayload(response.payload)) {
    NetworkInspector.open();
  }
},
```

## Scope

This is Phase 1: capture, in-memory storage, search/filter list, tabbed
detail page (Overview/Request/Response), cURL generation, and the
long-press action sheet (copy/share/retry/pin/delete).

Deferred to a later phase: statistics screen, waterfall timeline, HAR/CSV/
ZIP export, JWT decoding, XML/HTML/image/binary response viewers, response
diffing, endpoint grouping, optional persistent storage, JSON syntax
highlighting with search/line numbers, Edit-and-Resend, Favorite, and
Export-from-bottom-sheet.
