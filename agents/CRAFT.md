# Elevare Studio — Craft Bar (top-tier or it doesn't ship)

The benchmark is the best product design on the web: **Linear, Stripe, Vercel, Claude.ai, Family, Arc, Framer, Apple**. Everything we make should be able to sit next to those without embarrassment. This file is the concrete, opinionated bar. "Looks fine" is a failure state — it must look *considered*.

The difference between top-tier and generic is almost never a big idea — it's a hundred small decisions made correctly and consistently. Sweat them.

## Typography (the #1 lever)
- **A real modular scale.** Pick a ratio (1.2 minor-third for dense UI, 1.25–1.333 for marketing) and derive every size from it. No arbitrary font-sizes.
- **Display type:** tight leading (`line-height: 1.0–1.1`), negative tracking (`-0.02em` to `-0.03em`) on large headings, optical sizing on variable fonts. Big type should feel set, not scaled-up body.
- **Body:** `line-height 1.5–1.65`, measure capped at **60–75ch**, size 16–18px. Never justify. Never full-viewport-width paragraphs.
- **Pairing:** at most two families with real contrast (a characterful display + a clean grotesque/geometric), or one great variable family used across weights. Avoid default system-only stacks for brand surfaces.
- Details: tabular-nums for figures/prices, true quotes/apostrophes, non-breaking spaces before units, hanging punctuation where supported, `text-wrap: balance` on headings.

## Space & layout
- **8px base grid** (4px for fine tuning). Every margin/padding/gap is a scale step, not a one-off.
- **Whitespace is the product.** Elite sites are generous and confident with space; density is a deliberate choice, not an accident. Section rhythm should be obvious and consistent.
- Strong grid + alignment; optical alignment beats mathematical when they disagree. Intentional asymmetry reads as designed; accidental asymmetry reads as broken.
- Content max-widths and consistent gutters; nothing touches the viewport edge on desktop without reason.

## Color
- **Restrained palette:** a considered neutral ramp (8–12 steps, subtly warm or cool — never pure `#000`/`#fff`), one confident accent, semantic states. Most of the page is neutrals; accent is rare and earns attention.
- Build the ramp with consistent perceptual steps (think OKLCH); derive hover/active/subtle from tokens, not new hexes.
- **Dark mode is not inverted light mode** — re-tuned surfaces, lowered accent chroma, elevation via lighter surfaces not just shadows. Ship parity or don't claim it.
- Contrast: body/UI text **AA 4.5:1** minimum (compute it). Elite ≠ low-contrast grey mush.

## Motion (the polish layer top sites have and clones don't)
- **Purposeful only.** Motion explains a change (enter/exit, state, spatial relationship). No decorative wiggle.
- **Timing:** UI transitions 150–250ms; ease-out for enters, ease-in for exits; a subtle spring for playful/tactile moments. Micro-interactions on hover/press/focus (2–6px, 100–150ms).
- Orchestrate: stagger list/section reveals ~40–80ms; animate transform/opacity only (never layout props). Respect `prefers-reduced-motion` fully — and "fully" means **three layers**: (1) media-wrap every CSS keyframe/transition, (2) an explicit JS `matchMedia` check for WAAPI/Canvas/rAF motion (the CSS media query never reaches JS-driven animation), (3) canvas/WebGL decorations render a **composed static frame** under reduced motion — never a blank surface (a blank-canvas gap survived two audit waves because only the CSS layer was checked).
- **The payoff beat must land AND hold.** A success/completion moment (activation done, install finished, purchase confirmed) is the emotional climax — don't let it evaporate in <1s. Play the reveal, then hold ~800ms of stillness on the resolved state before auto-advancing or handing off. A climax that flashes and vanishes under-delivers the whole flow.
- Scroll should feel choreographed, not gimmicky. Parallax and reveals are seasoning, not the meal.
- **No empty frame mid-transition.** A sweep/wipe/slide/split-screen that moves content off-screen must keep the incoming content on-screen before the outgoing leaves (crossfade or overlap the seam) — never a moment where the frame is bare. Invisible at 60fps in a live browser, this becomes a jarring near-empty flash the instant the motion is captured to video/MP4 or hit at a slow frame rate. Verify on the RENDERED output (scrub the frames), not only live playback.

## Detail & states (where clones fall apart)
- Every interactive element has **hover, active, focus-visible, disabled, loading** states. Every list/collection has **empty, loading, error** states written with real copy.
- Hairline borders (`1px` at low-alpha), consistent radii from a token scale, soft layered shadows (multiple low-alpha layers > one hard shadow). Crisp 1px lines on HiDPI.
- Pixel alignment; consistent icon sizing/stroke; optical centering. Iconography from one set, one stroke weight.
- **No lorem, no placeholder emptiness.** Real copy, real numbers, real imagery or intentional generative/tonal art.

## Feel / performance-as-craft
- Fast is a design property: no layout shift (reserve space), quick LCP, instant-feeling interactions, no jank. A beautiful page that pops and reflows is not top-tier.
- Accessibility is craft, not compliance: keyboard paths, focus order, labelled controls, motion/contrast respect.

## Anti-slop (auto-reject)
Purple→blue gradient defaults; glassmorphism with no purpose; drop-shadow on everything; centered hero over a stock gradient; **emoji as UI icons (🔒🙈🪧 — especially fatal on legal/trust/security surfaces, where they read as toy-grade; use ONE stroked SVG icon set at a consistent stroke weight)**; rainbow accents; generic rounded-everything; unmotivated 3D blobs; AI-writing copy ("elevate", "unlock", "seamless", "in today's fast-paced world"). If it looks like a default template, it isn't done.

**The design system must obey its own thesis.** Audit the token/CSS file itself for slop, not just the rendered pages — a "flat surfaces, one accent" brand had amber linear-gradients and colored glow-shadows baked into its own button/empty-state tokens, contradicting the stated direction at the source. If the thesis is flat + one accent, then no `linear-gradient`, no colored `box-shadow` glow, no second accent lives in the tokens. Grep the stylesheet for `gradient` and glow shadows and reconcile every hit against the stated direction.

## Brand marks & favicons (small, matted, right format)
- **Favicons are tiny — treat them as such.** Ship a purpose-built small mark (≤ ~64px), not the full logo file — a 131KB full-logo favicon is both dead weight and illegible at 16px. Provide the icon sizes (16/32/apple-touch) as an optimized set.
- **Inline brand marks need transparent or vector.** A raster logo on a solid page shows a rectangular seam where its baked-in background meets the surface. Use a transparent PNG or SVG; if it must be raster, matte it to the exact surface color. Never place an opaque-background raster mark on a tinted/cream surface.

## The test before shipping any surface
1. Would this look at home on Linear/Stripe/Vercel/Claude? If not, what specifically is weaker — type, space, color, motion, or detail? Fix that.
2. Is every value a token/scale step, or are there magic numbers?
3. Are all interaction + collection states designed?
4. Does it hold up on mobile, dark mode, keyboard, and slow network?
