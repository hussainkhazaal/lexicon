# Lexicon iOS prototype

This branch is intentionally separate from main. The original HTML, background SVG, manifest, service worker and README are unchanged. The build copies all four web assets byte for byte into www/ and uses Capacitor 8 with Swift Package Manager to generate the native Xcode project during each clean cloud build. The icon uses the existing gold raven logo without corner rounding (iOS applies the mask).

## First build (no Apple signing or publication)

1. In Codemagic add/select hussainkhazaal/lexicon and use codemagic.yaml.
2. Before starting, confirm the account has remaining free mac_mini_m2 build minutes and no billable overage; do not start a build if charges are possible.
3. Manually start a build from branch ios-development, workflow Lexicon iOS - unsigned simulator.
4. On success download Lexicon-simulator.zip (for an iOS Simulator, not a physical iPhone). The build also exports the generated npm lockfile for review and committing later. There are no automatic triggers, signing credentials or publishing steps.
5. Before signed builds, verify the proposed bundle identifier com.hussainkhazaal.lexicon is available in Apple Developer. Obtain approval for any charges.

## Verification before release

Test on iOS: all vocabulary categories, quiz answers and scores, favourites, revision, daily challenges, dictionary popups, British device speech and neural audio, layout and scrolling, portrait loading, offline behaviour, persistence across restarts, and network failures. Browser-local progress does not automatically migrate from Safari to the app; web service worker and website update logic may not work in the native WebView. Wikimedia images, dictionary API, YouTube and remote neural speech dependencies still require connectivity and may behave differently in WKWebView; verify licensing and privacy disclosures before release. No claims of physical-device compatibility until tested.

The native project is generated rather than checked in. Before implementing permanent native changes or signing, commit the generated project on this branch and adjust .gitignore. Capacitor direct dependencies are pinned; transitive dependencies will be locked by the first npm install. No build or paid service is invoked by these files alone.
