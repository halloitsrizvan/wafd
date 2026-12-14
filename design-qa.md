# Design QA — Guest and Logged-In Home

- Source visual truth: two user-attached mobile home references and the supplied four-image campus slide set.
- Implementation screenshots:
  - `apps/mobile/build/wafd-home-guest-final2.png`
  - `apps/mobile/build/wafd-home-logged-final.png`
- Viewport: Android emulator, 1080 × 2400 physical pixels.
- Logical viewport: approximately 360 × 800 at device scale factor 3.
- States: guest home and logged-in home.

## Full-view comparison evidence

Both states reproduce the reference structure: rounded campus carousel, slide indicators, paired institutional actions, state-specific content, persistent contribution CTA, and three-destination bottom navigation. The guest state contains Wellwishers, login, and Alumni registration panels. The logged-in state contains collected total, toppers, and six Quick Pay amounts.

## Focused region comparison evidence

- Carousel: all four supplied assets render sharply with cover crops, rounded corners, working swipe behavior, and active-position indicators.
- Guest content: registration CTAs remain on one line and route to the appropriate role forms.
- Logged-in content: amounts use correct Indian grouping, topper rows preserve hierarchy, and all six quick-pay controls fit above the persistent action area.
- Bottom controls: contribution CTA and navigation remain reachable in both states.

## Findings

No actionable P0, P1, or P2 issues remain. The emulator DEBUG ribbon is development chrome and is absent from release builds.

## Comparison history

- Pass 1: initial home hierarchy used oversized components at the 360 × 800 logical viewport, obscuring lower content.
- Pass 2: scaled the shared header, guest cards, logged-in metrics, topper rows, Quick Pay controls, and bottom bar by roughly 20 percent.
- Pass 3: widened internal CTA label space to prevent “REGISTER HERE” wrapping and reinstalled the final build.

## Follow-up polish

- P3: replace the Documentary placeholder route with the approved video URL when available.

final result: passed
