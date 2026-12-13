# Design QA — Wafd Welcome Screen

- Source visual truth: user-attached Fundio welcome-screen reference plus the two supplied academy photographs.
- Implementation screenshot: `apps/mobile/build/wafd-welcome-icons.png`.
- Viewport: Android emulator, 1080 × 2400 physical pixels.
- CSS/logical viewport: 360 × 800 at device scale factor 3.
- State: initial welcome route, light theme.
- Density normalization: implementation inspected at native 3× density; source comparison normalized by composition rather than device chrome.

## Full-view comparison evidence

The implementation preserves the reference hierarchy: asymmetric four-tile mosaic, compact outlined eyebrow, two-line centered headline, one-line supporting copy, and full-width bottom CTA. The supplied academy images occupy the requested upper-left and lower-right positions. Existing Wafd teal, dark, white, link-water, and dark-gray tokens are retained.

## Focused region comparison evidence

- Mosaic: all four supplied images are sharp and correctly masked. The academy photos use cover crops without distortion; the custom heart and donation artwork use contained crops with even padding.
- Typography: headline weight, line break, tight tracking, and centered alignment match the source direction; copy correctly replaces Fundio with Wafd.
- CTA: visible above the system gesture area with appropriate contrast and a working route to the guest home.

## Findings

No actionable P0, P1, or P2 differences remain. The emulator's red DEBUG ribbon is development runtime chrome and is absent from release builds.

## Comparison history

- Pass 1: source assets were unavailable, so implementation was blocked.
- Pass 2: added the academy PNG assets, registered them in Flutter, rebuilt the four-tile composition, captured the running emulator, and verified hierarchy, crops, typography, palette, and CTA placement.
- Pass 3: replaced both Material icons with the user-supplied heart and hand-drawn donation PNGs, then recaptured the emulator and verified their scale, padding, clarity, and tile placement.

## Follow-up polish

- P3: licensed Degular font files can replace the current close system treatment when supplied.

final result: passed
