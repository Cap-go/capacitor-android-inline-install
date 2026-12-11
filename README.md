# @capgo/capacitor-android-inline-install

Open the Google Play inline install overlay from your Capacitor app so users can install another app without leaving yours. Useful for cross-promotion in apps that qualify for Premium Growth Tools.

<a href="https://capgo.app/?ref=plugin_android_inline_install"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-android-inline-install" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_android_inline_install">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_android_inline_install) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-android-inline-install` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-android-inline-install to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_android_inline_install) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_android_inline_install)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-android-inline-install/main/assets/github-social-preview.png" alt="@capgo/capacitor-android-inline-install for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Inline install**: `startInlineInstall()` opens the Google Play install overlay for a package.
- **Stay in app**: users install without leaving your app.
- **Fallback**: with `fallback` on (the default), the plugin opens the full Play Store page when the overlay is unavailable. The call rejects if neither can start.
- **Tiny API**: one install method, no extra SDK dependency.
- **Platforms**: Android. Android only, and only for apps that Google enabled for inline install.

Trigger the Google Play Inline Install overlay from a Capacitor app.

> [!NOTE]
> Inline Install is [only available to certain apps that qualify for Premium Growth Tools](https://developer.android.com/quality/core-value/app-eligibility). See eligibility and program details here: https://play.google.com/console/about/guides/premium-growth-tools/

> [!CAUTION] 
> When using an app id that is published on the Play Store, but might not necessarily be eligible for Premium Growth Tools, the fallback will be used. (No overlay will be shown.)

## Why Android Inline Install?

The only plugin supporting Google Play's **Inline Install API** - no other Capacitor plugin implements this:

- **In-app installations** - Install apps without leaving your app
- **Premium Growth Tool** - Access to Google's exclusive promotion features
- **Seamless UX** - Overlay install experience keeps users engaged
- **Fallback handling** - Automatically falls back to Play Store if overlay unavailable
- **Cross-promotion** - Perfect for app families and ecosystem growth

Essential for apps eligible for Google Play Premium Growth Tools and app ecosystem builders.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/android-inline-install/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-android-inline-install` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-android-inline-install@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-android-inline-install` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-android-inline-install
npx cap sync
```

## Usage

```ts
import { AndroidInlineInstall } from '@capgo/capacitor-android-inline-install';

// Start inline install for a target app by package name
await AndroidInlineInstall.startInlineInstall({
  id: 'com.example.targetapp',
  referrer: 'campaign=my-campaign', // optional but recommended
  // callerId defaults to your app's package name
  // csl_id: 'your-custom-store-listing-id',
  overlay: true,   // default true
  fallback: true,  // default true: open full Play Store page if overlay unavailable
});
```

### Behavior

- The plugin attempts to open the Google Play overlay via an intent that targets `com.android.vending` with a deep link of the form `https://play.google.com/d?id=…&referrer=…&listing=…` and extras `overlay` and `callerId`.
- If the overlay is not available on the device or for your app, and `fallback` is true, it opens the full Play Store details page for the target app as a deep link.
- The promise resolves with `{ started: true, fallbackUsed: boolean }` when an intent is started.
- The promise rejects with a descriptive error if neither the overlay nor the fallback can be started, or if required parameters are missing.

### Supported platforms

- Android: Supported, subject to Google Play eligibility and device support.
- iOS/Web: Not supported; the method rejects with an informative error.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-app-update`](https://github.com/Cap-go/capacitor-app-update) ([docs](https://capgo.app/docs/plugins/app-update/)) — Google Play Inline Install bottom-sheet overlay to install promoted apps without leaving your app (Android). In-app Play Store install sheet alternative to redirecting externally via `capacitor-native-market`.
- [`@capgo/capacitor-native-market`](https://github.com/Cap-go/capacitor-native-market) ([docs](https://capgo.app/docs/plugins/native-market/)) — Use `capacitor-android-inline-install` for in-app Play Store install overlays (eligible apps) or `capacitor-native-market` to open external Play Store / App Store pages.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`startInlineInstall(...)`](#startinlineinstall)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Android Inline Install Plugin for triggering Google Play in-app install flows.

### startInlineInstall(...)

```typescript
startInlineInstall(options: StartInlineInstallOptions) => Promise<StartInlineInstallResult>
```

Start an inline install flow using the Google Play overlay.

Note: Only eligible apps can use Inline Install. See:
https://play.google.com/console/about/guides/premium-growth-tools/

| Param         | Type                                                                            | Description                            |
| ------------- | ------------------------------------------------------------------------------- | -------------------------------------- |
| **`options`** | <code><a href="#startinlineinstalloptions">StartInlineInstallOptions</a></code> | - Configuration for the inline install |

**Returns:** <code>Promise&lt;<a href="#startinlineinstallresult">StartInlineInstallResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### StartInlineInstallResult

Result of starting an inline install flow.

| Prop               | Type                 | Description                                                      |
| ------------------ | -------------------- | ---------------------------------------------------------------- |
| **`started`**      | <code>boolean</code> | True when the inline install intent has been started.            |
| **`fallbackUsed`** | <code>boolean</code> | True if a fallback deep link was used instead of inline overlay. |


#### StartInlineInstallOptions

Options for starting an inline install flow.

| Prop           | Type                 | Description                                                                                  |
| -------------- | -------------------- | -------------------------------------------------------------------------------------------- |
| **`id`**       | <code>string</code>  | Package name of the app to be installed (target app).                                        |
| **`referrer`** | <code>string</code>  | Referrer string to pass to Play. Optional but recommended.                                   |
| **`callerId`** | <code>string</code>  | Package name of your app (caller). Defaults to the current app package if omitted.           |
| **`csl_id`**   | <code>string</code>  | Optional Custom Store Listing ID.                                                            |
| **`overlay`**  | <code>boolean</code> | Whether to request the Play overlay. Defaults to true.                                       |
| **`fallback`** | <code>boolean</code> | If true, falls back to full Play Store deep link when overlay unavailable. Defaults to true. |

</docgen-api>
