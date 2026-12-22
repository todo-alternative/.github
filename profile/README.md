# todo-alternative

A personal task manager, in the style of Microsoft To Do, whose data does not
depend on anyone's central service.

<p>
  <img src="https://raw.githubusercontent.com/todo-alternative/windows-app/main/screenshots/task.png" width="72%" alt="The Windows app: the lists, My Day, and the details of a task">
  <img src="https://raw.githubusercontent.com/todo-alternative/.github/main/profile/iphone.webp" width="22%" alt="My Day on an iPhone">
</p>

- **Your tasks stay on your devices.** Each app keeps its tasks locally and
  works offline.
- **Sync through storage you control.** Devices sync through an S3-compatible
  bucket of your choosing. Everything is encrypted on the device first, so
  whoever runs the storage cannot read it.
- **Web, Android, iOS and Windows, and a command line.** One data format and
  sync protocol, with independent implementations (JavaScript, Kotlin and
  Swift) that are tested against shared test vectors.

## Repositories

| Repository | What it is |
| --- | --- |
| [overview](https://github.com/todo-alternative/overview) | System-level notes: architecture, data model, sync and encryption, formats, and the decisions behind them. Start here. |
| [web-app](https://github.com/todo-alternative/web-app) | The web app: a static single-page app that can be installed and used offline. |
| [android-app](https://github.com/todo-alternative/android-app) | The Android app, in Kotlin with Jetpack Compose. |
| [ios-app](https://github.com/todo-alternative/ios-app) | The iOS app, in Swift with SwiftUI. |
| [windows-app](https://github.com/todo-alternative/windows-app) | The Windows app: a small native Win32 program that runs the web app in a WebView2 window and adds reminders as Windows notifications. |
| [cli](https://github.com/todo-alternative/cli) | `todo-alt`, a command-line client that syncs like the apps: for debugging, scripts and CI, and AI agents that manage tasks. Plain JavaScript on store-js and sync-s3-js. |
| [store-js](https://github.com/todo-alternative/store-js) | The data layer: mergeable records, storage backends, and the task, list and step model. Plain JavaScript with no dependencies. |
| [sync-s3-js](https://github.com/todo-alternative/sync-s3-js) | Encrypted sync between a user's devices through S3-compatible object storage. Plain JavaScript with no dependencies. |
| [web-site](https://github.com/todo-alternative/web-site) | The product web site. |
| [deployment](https://github.com/todo-alternative/deployment) | How the web site and web app are deployed. |
