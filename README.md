# Canter for iOS

The Canter SDK: analytics, feature flags, crash and hang counts, a rating prompt that asks at the
right moment, and an in-app loop with your users: a roadmap with votes, What's New, known issues,
help articles, feedback, referral codes and creator campaigns. Everything you see in the
[Canter](https://canter.sh) dashboard for your app starts here.

**Alpha · 0.11.1 (prerelease)** · iOS 16+ on iPhone, iPad and the Simulator (no Mac Catalyst or
macOS build) · Xcode 27 or later · Swift 6

Canter was called ProductTree. The package, its products and its imports keep that name for now
(`import ProductTree`).

## Install

1. In Xcode: **File → Add Package Dependencies…**
2. Paste `https://github.com/canter-sh/canter-ios`. The package is public: no invitation and no
   GitHub sign-in.
3. **Dependency Rule:** Up to Next Minor Version, from `0.11.1`.
4. Add **ProductTree** to your app target, plus whichever modules you want:

| Product | What it adds | Import |
| --- | --- | --- |
| **ProductTree** | The core and the ready-made views: rating prompt, roadmap, What's New, help, feedback, referral codes | `import ProductTree` |
| **ProductTreeAnalytics** | Events and screens | `import PTAnalytics` |
| **ProductTreeFlags** | Feature flags and remote config | `import PTFlags` |
| **ProductTreeHealth** | Daily crash, hang and exception counts from MetricKit | `import PTHealth` |
| **ProductTreeCreators** | A creator campaign offer inside your app | `import ProductTreeCreators` |
| **ProductTreePurchases** | Keeps each StoreKit purchase on the device until it is sent once, so it can be credited to the creator code the user claimed | `import ProductTreePurchases` |
| **ProductTreeExtension** | The core alone, for app extensions | `import PTKernel` |

### A generated project

If your Xcode project is generated (XcodeGen) or your app is built from a `Package.swift`, the
package goes in that file, not in Xcode's menu.

`project.yml`, then run `xcodegen generate`:

```yaml
packages:
  ProductTree:
    url: https://github.com/canter-sh/canter-ios
    minorVersion: 0.11.1
targets:
  YourApp:
    dependencies:
      - package: ProductTree
        product: ProductTree
      - package: ProductTree
        product: ProductTreeAnalytics
      - package: ProductTree
        product: ProductTreeHealth
```

`Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/canter-sh/canter-ios", .upToNextMinor(from: "0.11.1"))
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "ProductTree", package: "canter-ios"),
            .product(name: "ProductTreeAnalytics", package: "canter-ios"),
            .product(name: "ProductTreeHealth", package: "canter-ios")
        ]
    )
]
```

## Get a key

In the Canter dashboard, open your app → **SDK**, and mint a key. A `pt_test_…` key is for
development builds; a `pt_live_…` key is for TestFlight and the App Store. The key is shown once,
so copy it straight into your project.

## Ten lines

```swift
import ProductTree
import PTAnalytics
import PTHealth

// At launch, e.g. in your App's init:
ProductTree.configure(apiKey: "pt_live_…")   // sends from the first launch
ProductTreeSurfaces.enable()       // the rating presenter and the app lifecycle hooks
PTAnalytics.enable()               // a session event per launch; then track what you like
PTHealth.enable()                  // daily crash and hang counts

// An app that asks first: configure(apiKey:options: .init(consentMode: .required)),
// then ProductTree.setConsent(.granted) where the person agrees.

// When something good happens, and at a calm moment afterwards:
ProductTree.Rating.registerSignificantEvent()
ProductTree.Rating.maybePrompt()
```

Then add one key to your **Info.plist**: `PTAppStoreID`, your app's numeric App Store ID. The
rating prompt uses it for the "Review on the App Store" link.

By default the SDK sends from the first launch, and your own privacy policy and terms cover what
it sends. An app that asks first passes `consentMode: .required` to `configure` and calls
`ProductTree.setConsent(.granted)` where the person agrees: until then nothing is sent with a
device identifier, and events tracked before it are held in memory and sent with the time they
happened, or dropped if the person declines. In either mode `ProductTree.setConsent(.denied)`
stops the collection and is kept across launches; events already queued under a yes still leave. If nothing arrives, `await ProductTree.diagnose()`
says why. The full guide is at
[canter.sh/docs/sdk-quickstart](https://canter.sh/docs/sdk-quickstart).

**Coming from 0.10.0:** every call compiles unchanged, and one default changes. An app that calls
`setConsent(.granted)` only after asking must now pass `consentMode: .required`, or it sends
before the answer.

## What else you can call

```swift
PTAnalytics.track("milestone_saved", ["kind": "first_smile"])
PTAnalytics.screen("Timeline")

if PTFlags.bool("new_paywall", default: false) { … }      // synchronous, never waits

ProductTree.identify(userId: user.id)                     // your own user id, after sign-in

PTRoadmapView()                                           // a ready roadmap screen with votes
PTHelpView()                                              // your help articles, searchable
ProductTree.WhatsNew.presentIfNeeded()                    // once per app version
ProductTree.Feedback.present()                            // a "Send feedback" row
PTReferralClaimView()                                     // "Have a code?"

PTPurchases.enable()                                      // at launch, if your app sells in the app
if case .success(let verification) = try await product.purchase() {
    PTPurchases.record(verification)                      // after every purchase
}
```

Every call is safe to make from anywhere and never throws. If something fails (offline, not
configured yet, a module switched off from the dashboard), you get an empty answer or your
default, and the reason in the Xcode console under the subsystem `ee.productr.sdk`. If nothing
arrives in the dashboard, start at
[canter.sh/docs/sdk/nothing-arrives](https://canter.sh/docs/sdk/nothing-arrives).

## Good to know

- **Switching over an SDK enum:** `PTValue`, `PTConsentState`, `PTClaimResult` and
  `PTClaimMethod` are closed, so switch over them exhaustively. Every other SDK enum can grow
  (a new outcome from the server, say), so give its `switch` an `@unknown default:`; Swift
  requires it because the SDK ships as a compiled binary.
- **Your data goes to** `api.appbackbone.com`, the one host the SDK dials: allow-list or declare
  that one if your app restricts or reports its network traffic. Nothing to configure.
- **Never put a person's name, email or other personal content in an event property.**
- **Questions or anything confusing:** write to hello@canter.sh. Every question we get becomes a
  fix to these docs or to the product.

## Privacy

Every module carries its own `PrivacyInfo.xcprivacy`, which Xcode aggregates into the report under
**Product → Generate Privacy Report** on an archive. Across every module:

- `NSPrivacyTracking` is `false` and the tracking-domains list is empty. No module tracks, and the
  SDK never fingerprints a device.
- No module declares a required-reason API, because none is called.

What each module collects, for your App Store privacy label:

| Module | Collected | Notes |
| --- | --- | --- |
| **PTKernel** | Device ID · User ID · Email address · Customer support · Product interaction · Other data | The only module that makes a request. The device ID is a random UUID in the Keychain, sent from the first launch by default and only after a yes under `consentMode: .required`. After a "no", two requests can still leave with it: the no itself, and the user's own request to erase this install. "Other data" is device model, BCP-47 locale, OS version (major.minor), app version, the build channel (`simulator`, `debug`, `testflight`, `appstore` or `other`), the UTC offset in whole minutes, and an attribution code if you pass one. |
| **ProductTree** | Email address · Customer support · Other data | Makes no request. This is where a person types: the feedback sheet's free text and optional email, and a pasted referral code. |
| **PTHealth** | Crash data · Performance data · Other diagnostic data | Counts only, read from MetricKit. No stack frame, symbol or binary path is read. |
| **PTAnalytics** | Product interaction · Other usage data | An event is a name, a timestamp, a session UUID, an event UUID and the properties you attach. If you put user content in a property, declare it in your own app's manifest. |
| **PTFlags** | _nothing_ | Evaluation is local. The signed payload arrives over an HTTPS GET that carries no identifier. A flag read can cause an exposure record, which PTKernel sends and declares; it carries a hash of the value, never the value. |
| **ProductTreePurchases** | Purchase history | Apple's signed transaction, as Apple issued it, once per original transaction, and nothing after a "no". Until the server answers it, the token waits on the device, for up to 30 days. It reads StoreKit's transactions and never finishes, buys or prompts. An app that does not link it declares none of this. |
| **ProductTreeCreators** | Email address · Other user content | Only what a creator types to be paid by you, and only when they press Join. None of it is joined to the device, the identified user, analytics or attribution. An app that does not link it declares none of this. |

The SDK derives, stores and sends no country or region. The locale it sends carries the region set
on the device (`en-US`), and no named time zone is sent: only the offset from UTC.

## Versions

- **0.11.1** (prerelease), built 2026-12-22 with Xcode 27.1 (Swift 6.4). Fixes only. A request to
  delete a user's data is kept on the device until the server answers it, and the app goes on
  working after it. Ready views shown as a sheet have a Done button. A blank key is reported as no
  key, and a refused one in the console. Every 0.11.0 call compiles unchanged.
- **0.11.0** (prerelease), built 2026-12-08 with Xcode 27.1 (Swift 6.4). The SDK sends from the
  first launch by default and stops on every no. A purchase and a creator code are kept on the
  device until the server answers them, so a weak network loses neither. `ProductTree.diagnose()`
  says why nothing arrives. Every 0.10.0 call compiles unchanged.
- **0.10.0** (prerelease), built 2026-11-11 with Xcode 27.0 (Swift 6.4). The first version
  published here. The ready views speak twelve languages, support is available as functions,
  purchases can be credited to creators, and the SDK says in the console what it is doing.

## Licence

The SDK is distributed as compiled frameworks, under the licence in [LICENSE](LICENSE): use it in
apps that use Canter, and ship it only inside your app.
