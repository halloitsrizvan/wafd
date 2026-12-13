# Design QA

- Source visual truth: six user-attached reference images in the active conversation (welcome/login, signed-in home, signed-out home, Wellwisher registration, Alumni registration, and public website inspiration).
- Implementation: `apps/mobile` and `apps/web`.
- Intended web viewport: responsive desktop (1440 × 1000 CSS px) and mobile (390 × 844 CSS px), density 1.
- State: public website landing page; mobile welcome, guest home, signed-in home, Wellwisher registration, and Alumni registration.
- Implementation screenshot: unavailable.
- Source pixels: mixed mobile and desktop reference dimensions as attached; no density normalization possible without a browser capture.

## Full-view comparison evidence

Blocked. The local in-app browser is unavailable in this session, so the rendered implementation could not be opened or captured. The production web build succeeds, but build output is not visual evidence.

## Focused region comparison evidence

Blocked for the same reason. Source-level review confirms the intended hierarchy, roles, copy, palette, and responsive breakpoints, but does not substitute for visual comparison.

## Findings

- [P2] Browser-rendered visual comparison is unavailable.
  - Location: public website and all mobile states.
  - Evidence: the browser provider returned “Browser is not available: iab”; Flutter is also not installed in the execution environment.
  - Impact: typography wrapping, external image loading/crops, and exact small-screen rhythm have not been visually verified.
  - Fix: open the running web app in an available browser and the Flutter app in an emulator, capture matching desktop/mobile states, then compare against the supplied references.

## Required fidelity surfaces

- Typography: editorial Georgia display type and compact Arial UI type are implemented; render/wrapping verification is blocked.
- Spacing/layout: responsive grids and mobile breakpoints are implemented; browser measurement is blocked.
- Colors/tokens: ivory, deep teal, mint, lime, and yellow action tokens consistently map to the references.
- Image quality: web imagery uses high-resolution remote editorial photography; live crop/loading verification is blocked. Mobile uses native Material icons for the conceptual welcome/campus art.
- Copy/content: role-specific registration content is retained and reorganized into contribution-plan and personal-detail stages.

## Comparison history

- Pass 1: blocked before visual comparison because no browser surface or Flutter runtime was available. No visual iteration could be completed.

## Implementation checklist

- Capture the web landing page at desktop and mobile widths.
- Capture the five mobile routes/states in a Flutter emulator.
- Check external image crops, headline wrapping, persistent navigation, and form keyboard avoidance.
- Repeat comparison and resolve any P0/P1/P2 findings.

## Follow-up polish

- Replace preview app-store links with production URLs when the apps are published.
- Consider replacing the campus icon treatment with approved institutional photography.

final result: blocked
