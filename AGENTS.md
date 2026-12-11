# Project Instructions

## New Flutter code must be GetX-free

- Do not introduce any new GetX or GetStorage dependency, import, API usage, or generated scaffold. This includes `GetView`, `GetWidget`, `GetxController`, `GetxService`, `GetStorage` (`get_storage`), `Obx`, GetX reactive types and workers, bindings and service locators such as `Get.find` and `Get.put`, and GetX navigation, overlays, and translations. The rule applies to every new feature, widget, service, and piece of functionality added to a legacy feature.
- Use Flutter and Dart primitives where they fit, including constructor injection, plain Dart services and ViewModels, Flutter state and navigation APIs, and the project's approved storage and localization abstractions. Keep new implementation code independent of GetX even when an existing legacy entry point calls it.
- Preserve working legacy behavior and keep existing GetX calls confined to their current boundaries until that area is migrated. Integrate through the existing boundary or migrate the smallest necessary seam. A full rewrite is unnecessary. Earlier instructions that prescribe GetX apply only to already-existing legacy code.

## Android toolchain

- This is a Flutter project. Pin `ndkVersion = "29.0.14206865"` for the app and Android subprojects.
- Use only `distributionUrl=https\://services.gradle.org/distributions/gradle-9.5.1-all.zip`.
- Do not select or download another Gradle distribution or NDK version; this machine must reuse these versions to conserve disk storage.

## SECURITY — PERMISSION APPROVAL POLICY

Before performing any operation that may request macOS permissions,
including Full Disk Access, Files & Folders, Accessibility,
Screen Recording, Automation, Contacts, Photos, Camera, or Microphone:

1. STOP before triggering the permission request.
2. Explain exactly:
   - Which macOS permission is required
   - Why it is required for my current request
   - Which files, folders, apps, or data will be accessed
   - What command/tool/action will use it
   - Whether a safer, narrower alternative exists
   - What functionality will fail if permission is denied
3. Do not ask me to click Allow yet.
4. Tell me to consult ChatGPT Codex for an independent security review.
5. Continue only after I explicitly approve that specific permission.

Never request Full Disk Access when access to a specific project folder,
file, or temporary directory is sufficient.
Never treat a previous permission approval as approval for a new task.

## STUDIO-WIDE ATT REJECTION PREVENTION — RELEASE-BLOCKING

This project is covered by the August 30, 2026 App Review rejection: Guideline 2.1, because App Review could not locate the App Tracking Transparency prompt on iPadOS 26.6. This must never recur.

- If this project contains or later adds AdMob, Google Mobile Ads, IDFA access, personalized advertising, or any SDK/data use declared as tracking, iOS/iPadOS must implement ATT before that tracking-related work starts.
- On a fresh install, ATT must be the first native permission prompt. Wait until the app is active/resumed, read the current tracking status, and request authorization only when it is not determined.
- Mandatory order: app active/resumed → check ATT status → request and await ATT if not determined → enable analytics/crash reporting or other tracking-related collection → request Location/Notification/Media or any other native permission → run UMP consent → initialize Mobile Ads and load ads.
- Never race ATT with another permission, call it from an inactive launch state, initialize Mobile Ads first, or use an unawaited/parallel startup call.
- Keep `NSUserTrackingUsageDescription` accurate in the built iOS artifact. When Firebase Analytics exists, keep automatic iOS collection disabled in `Info.plist` with `FIREBASE_ANALYTICS_COLLECTION_ENABLED = false` and enable it only after ATT settles.
- If the app does not track, do not add a fake ATT prompt merely to satisfy review; keep App Store privacy answers accurate. AdMob introduced later triggers a fresh privacy/ATT audit before release.
- Before every iOS submission, test a release build on a physical iPhone/iPad from a fresh install or reset tracking state with “Allow Apps to Request to Track” enabled. Record launch → ATT appearing before other permissions/tracking collection → user choice → usable post-prompt flow, and attach the recording to App Review Notes.
- Simulator-only, debug-only, or previously authorized/denied testing does not verify this requirement. An iOS release that has not passed the physical-device ATT recording check must not be submitted.

## AdMob ID Safety (Mandatory)

- Every project that uses AdMob must use official Google AdMob test app IDs and test ad-unit IDs in Debug/development mode only. Never request live ads with production IDs from debug, emulator, simulator, development, test, preview, or CI builds.
- Release/production builds must use the project's real production AdMob app IDs and ad-unit IDs only. Test IDs must never be packaged, selected, injected, or reachable in Release mode.
- Before running or handing off any release/production build command—such as `flutter build ios --release`, an obfuscated Flutter release, a Kotlin/Android or Swift/iOS release, a Python-driven build, CI/CD packaging, or equivalent tooling—the AI must audit every platform, manifest/plist, build flavor, environment variable, remote config, and runtime selection path and confirm with 100% certainty that the resulting release artifact resolves only to the real production AdMob IDs.
- An unverified, missing, placeholder, sample, or ambiguous AdMob ID is a release blocker. Do not build, sign, archive, upload, submit, or report a release as ready until the production IDs are verified. Never guess production IDs; obtain them from the project's authorized configuration or ask the user.
- Keep Debug and Release selection explicit and fail closed: Debug resolves only to test IDs, while Release resolves only to verified production IDs. Add or preserve automated checks where practical so a test ID in Release or a production ID in Debug fails the build.

## Sustainable Monetization, Retention, and Sharing (Mandatory)

The app is a commercial product. Every new or materially changed user-facing feature must be designed as a complete product loop that considers user value, retention, ethical AdMob monetization, and organic sharing from the start. Do not implement the feature first and leave ads or sharing as an unspecified follow-up.

- For every feature proposal and implementation, explicitly include a short `Monetization & Growth` decision: the natural ad opportunity, chosen format and placement, frequency/cooldown, the share entry point, and why the flow will not harm task completion or long-term retention. If ads or sharing are inappropriate (for example security, account, permission, payment, emergency, or private-data flows), document that decision instead of forcing them.
- Inspect and reuse the app's existing AdMob infrastructure and inventory. The agent may freely choose among available `interstitial`, `rewarded`, `banner`, `native small`, and `native large` formats, or a suitable combination, based on the feature's actual UI/UX flow. Do not default to one format everywhere, and do not add every format to one screen merely because it exists.
- Place interstitial ads only at genuine natural breaks after a completed action or content transition. Never interrupt typing, reading, media playback, navigation, onboarding, launch/resume, or a critical task. Apply session frequency caps and cooldowns so repeated use does not become harassment.
- Rewarded ads must be an explicit, optional user choice with a clearly stated and genuinely delivered benefit. Refusing or failing an ad must not remove an essential feature or trap the user.
- Banner and native ads must be visually distinct from app content, must not invite accidental taps, and must not displace primary controls. Choose small or large native layouts according to content density and available space, not maximum ad size.
- Handle loading, timeout, error, offline, and no-fill states without blank blockers, layout jumps, dead ends, or delaying the feature. Never request an ad when it cannot be shown in a policy-compliant placement.
- Optimize for sustainable lifetime value, not raw impression count. Useful content, fast and stable UI, respectful ad pacing, accessibility, and repeat visits take priority because longer retention creates more legitimate impressions and revenue.
- Give each user-facing feature a context-appropriate Share action for its useful result or content wherever technically and ethically possible. Use the native share sheet, provide a clean preview and useful message/deep link when available, and let the user edit, cancel, or decline. Never expose private data, credentials, precise location, or hidden identifiers in a share payload.
- Make shared output compelling enough to communicate the feature's value and bring recipients back into the relevant app context. Track privacy-safe events for share opened/completed and ad opportunity/request/impression/reward so placement quality can be evaluated rather than guessed.
- Interesting or debate-worthy features may be used to encourage discovery and conversation, but do not manufacture outrage, deception, misinformation, hate, harassment, or unsafe engagement merely to increase time-in-app or shares. Add moderation/reporting and safety boundaries where user-generated or controversial content requires them.
- Treat AdMob policy, App Store/Google Play rules, consent/privacy requirements, ATT/UMP sequencing, child-directed-content rules, and the project's Debug-versus-Release ad-ID safeguards as release blockers. Monetization never overrides compliance or user trust.
- A feature is not complete until its core flow, relevant ad states, share flow, analytics hooks, accessibility, and failure/no-fill behavior are implemented and tested, or an explicit reason for omission is recorded in the handoff.

# STUDIO-WIDE MANDATORY AD FORMAT RULE — DEATHLY / RELEASE-BLOCKING

This rule has highest priority over any conflicting monetization guidance in this file. Every monetized iOS and Android app must implement, keep functional, and actually display all three of these ad categories at appropriate moments:

1. `banner` or `native` (`small` or `large`) — at least one of these persistent/content-integrated formats is mandatory.
2. `app open` — mandatory at policy-compliant app-open moments after required consent/ATT flow.
3. `interstitial` — mandatory at genuine natural breaks after completed actions or content transitions.

Having an ad class, ad-unit ID, loader, or dormant code path does not satisfy this rule. Each category must be reachable in normal user journeys and verified to render on every supported mobile platform. Before any release, audit both iOS and Android independently and record the placement, trigger, frequency/cooldown, consent gating, load-failure fallback, and proof that each of the three categories displays. A missing, unreachable, never-shown, or unverified category is a release blocker; stop and implement or repair it before building, signing, uploading, submitting, or declaring the release ready.

Timing remains policy- and UX-sensitive: banner/native ads belong on stable non-critical content surfaces without obstructing controls; app-open ads must never bypass ATT/UMP/consent or disrupt onboarding/critical startup work; interstitial ads belong only at natural pauses and must use sensible frequency caps/cooldowns. Never force an ad into emergency, permission, payment, authentication, or private-data flows. If platform policy or a documented product constraint makes a format legally or technically impossible, do not silently omit it—treat that as a blocker and obtain an explicit project-owner decision documented in this file.

## Desktop house ads and mobile AdMob recovery

Apply this policy to existing or approved ad placements on supported targets.

- **macOS, Linux, and Windows** use first-party app promotions from `https://thawdezin.netlify.app/ads`. Fetch the JSON feed and load creative images from their remote URLs so promotional icons stay out of the app bundle. Use valid campaigns with destinations appropriate for the desktop target. If the feed is unavailable, empty, or has no usable campaign, omit the placement gracefully.
- **iOS and Android** display AdMob ads only. Keep house ads and the desktop feed out of mobile ad flows, including when AdMob cannot load. Keep core content and navigation usable while a placement is unavailable.
- For transient connectivity-related AdMob failures, including Wi-Fi, VPN, or cellular/SIM data changes, persist a deduplicated pending retry per eligible placement or format. Coalesce repeated misses into one marker. Expire stale markers and clear pending work when consent, ad-free state, or placement eligibility disallows ads. A pending retry never counts as a delivered impression or an earned reward.
- When connectivity recovers or the app returns to the foreground, use a debounced, backoff-aware retry to reload eligible AdMob inventory. Clear the pending marker when the load succeeds. Connectivity changes must never trigger an ad on screen. Show a loaded banner or native ad only in its normal active placement. Show an interstitial only at the next eligible natural break, subject to existing cooldowns and frequency caps. Rewarded ads require a fresh explicit opt-in. Never stack missed ads, interrupt an active task, or block progress while trying to recover ads.
