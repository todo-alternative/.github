# todo-alternative

A personal task manager, in the style of Microsoft To Do, whose data does not
depend on anyone's central service.

- **Your tasks stay on your devices.** Each app keeps its tasks locally and
  works offline.
- **Sync through storage you control.** Devices sync through an S3-compatible
  bucket of your choosing. Everything is encrypted on the device first, so
  whoever runs the storage cannot read it.
- **Web, Android and iOS.** One data format and sync protocol, with
  independent implementations that are tested against shared test vectors.

## Repositories

| Repository | What it is |
| --- | --- |
| [overview](https://github.com/todo-alternative/overview) | System-level notes: architecture, data model, sync and encryption, formats, and the decisions behind them. Start here. |
| [web-app](https://github.com/todo-alternative/web-app) | The web app: a static single-page app that can be installed and used offline. |
| [android-app](https://github.com/todo-alternative/android-app) | The Android app, in Kotlin with Jetpack Compose. |
| [ios-app](https://github.com/todo-alternative/ios-app) | The iOS app, in Swift with SwiftUI. |
| [store-js](https://github.com/todo-alternative/store-js) | The data layer: mergeable records, storage backends, and the task, list and step model. Plain JavaScript with no dependencies. |
| [sync-s3-js](https://github.com/todo-alternative/sync-s3-js) | Encrypted sync between a user's devices through S3-compatible object storage. Plain JavaScript with no dependencies. |
| [web-site](https://github.com/todo-alternative/web-site) | The product web site. |
| [deployment](https://github.com/todo-alternative/deployment) | How the web site and web app are deployed. |
