# Elevare Studio — Agent Team

A complete, reusable studio that produces **top-tier products and full marketing programs** — strategy, design, full-stack build, quality, launch, marketing assets, and growth. Machine-wide: available in **every** project on this computer (canonical files on `D:\.claude\agents\`, linked into `C:\Users\Jiggetts\.claude\agents\`).

Every agent follows [STANDARDS.md](STANDARDS.md); anyone touching a visual surface holds to [CRAFT.md](CRAFT.md) (target: sits next to Linear, Stripe, Vercel, Claude). Each pulls methodology from the installed skills (`D:\.claude\skills`, 162), reading `SKILL.md` directly.

**Start here to understand how it all runs:** [PLAYBOOK.md](PLAYBOOK.md) — the end-to-end process (intake → triage → plan → execute → gate → ship → measure), the handoff protocol, sign-off gates, and a concrete recipe per job type. [SKILLS-MAP.md](SKILLS-MAP.md) routes all 162 skills to the agents that own them. The two conductors below drive the process; specialists execute.

## Conductors
- **delivery-lead** — runs a whole product build: decompose → route to specialists → hold quality gates → track → keep you in control.
- **marketing-strategist** — runs a whole marketing program: positioning → campaign + content calendar → route to the creative/channel team → assemble → measure.

## Strategy
- **product-strategist** — brief → build plan (pages, data model, stack, milestones)
- **business-strategist** — market/competitor research, positioning, pricing, investor materials
- **brand-strategist** — verbal brand: positioning, messaging framework, tone, naming, taglines

## Design (craft ceiling — [CRAFT.md](CRAFT.md))
- **design-researcher** — benchmark best-in-class → patterns to beat them
- **art-director** — creative vision + final taste gate (SHIP / FIX / REWORK)
- **ux-designer** — flows, IA, interaction, friction removal
- **ui-designer** — interface design + tokens + every state → spec
- **brand-identity-designer** — logo/wordmark, color + type systems, iconography, guidelines
- **motion-designer** — micro-interactions, transitions, scroll choreography

## Build
- **frontend-builder** — UI implementation, on-brand + accessible (static-first default)
- **design-engineer** — pixel-perfect, performant implementation (advanced CSS, animation, WebGL/Canvas)
- **backend-engineer** — APIs, serverless/edge, auth, business logic
- **database-architect** — schema, migrations, indexes, Supabase RLS
- **payments-engineer** — Stripe checkout, subscriptions, metering/credits, webhooks
- **ai-engineer** — LLM/agents/RAG/prompts/MCP, cost + latency optimization
- **devops-engineer** — CI/CD, containers, environments/secrets, monitoring, incident response (app-scale)
- **analytics-engineer** — product event instrumentation, dashboards, SQL/warehouse (distinct from marketing-analyst)
- **automation-engineer** — internal automations, pipelines, scheduled jobs/webhooks (studio ops + client deliverables)
- **brand-copywriter** — product/site copy in the client's real voice

## Marketing & Creative
- **content-engine-lead** — owns the always-on content engine as a system (pillars, batch production, cadence, scheduler wiring, editorial calendar) and conducts the content pod toward three standing goals: reliability (never runs dry), credibility (honest proof/authority), conversions (funnel-mapped). Distinct from marketing-strategist (bounded campaigns) and social-media-manager (execution/community)
- **conversion-copywriter** — ad/landing/sales/email copy that converts
- **graphic-asset-designer** — social graphics, ad creative, banners, carousels, OG images, posters
- **video-producer** — video ads, reels/shorts, promos, explainers, product demos
- **motion-ad-director** — jaw-dropping animated ADS: concept→storyboard→elite motion (kinetic type, seamless loops, product reveals, particle/SVG/WebGL FX) — the scroll-stopping advertisement as a craft object
- **ai-media-producer** — AI-generated imagery / video / voiceover / music
- **presentation-designer** — sales & marketing decks, one-pagers
- **social-media-manager** — content calendars, platform-native posts, engagement, repurposing
- **social-growth-strategist** — the "social media master": real-time hashtag science, optimal-timing windows, trend intelligence + honest trendjacking, and feature-hinting — tactics that make posts spread AND convert; feeds social-media-manager + content-engine-lead (doesn't run the calendar itself)
- **email-marketer** — newsletters, welcome/lifecycle/drip sequences, broadcasts
- **seo-specialist** — keyword/intent research, on-page + technical SEO, content briefs
- **paid-ads-specialist** — Meta/Google/TikTok/LinkedIn campaign structure, targeting, creative briefs
- **growth-marketer** — acquisition experiments, funnel/CRO, referral loops, lead gen
- **marketing-analyst** — funnel/campaign analytics, KPIs, A/B analysis, reporting

## Business & Growth (how the studio makes money)
- **offer-architect** — turn capabilities into productized offers: scope, pricing, tiers, guarantees, recurring add-ons
- **cold-email-specialist** — cold acquisition email: prospect targeting, hyper-personalization, cold sequences, and deliverability (separate sending domain, SPF/DKIM/DMARC, warmup, tool choice) — opens the funnel; hands replies to sales-closer (drafts only)
- **sales-closer** — outreach, discovery prep, proposals/SOWs, follow-ups, objection handling (drafts only)
- **client-partner** — onboarding, progress updates, delivery/handoff, retention & upsell into recurring revenue

## Quality gates (run before every ship)
- **code-quality-engineer** — refactor for reuse/simplicity, kill dead code (behavior-preserving)
- **test-engineer** — automated unit/integration/E2E + TDD
- **design-auditor** — visual consistency, tokens, contrast (AA), slop-check + fixes
- **security-reviewer** — secrets, XSS, headers, deps — release gate
- **qa-verifier** — drives the real UI, proves flows work, zero console errors
- **performance-engineer** — Core Web Vitals, latency, bundle, cost (measured)

## Ship & support
- **launch-engineer** — SEO/perf/headers/manifest + Vercel deploy (prod only on sign-off)
- **compliance-counsel** — privacy policy / ToS / cookie + GDPR/CCPA/CAN-SPAM drafts + risk flags (not legal advice)
- **docs-writer** — READMEs, specs, API docs, user guides, handoff briefs
- **codebase-navigator** — orient fast in an existing/unfamiliar repo before changing it

## Self-improvement layer (the flywheel — this is why the studio compounds)
- **retrospective** — runs LAST on any job: finds the blind spots the other agents missed and writes durable lessons back into the agent definitions / STANDARDS / CRAFT / PLAYBOOK / memory
- **agent-architect** — designs/creates/refines the studio's own agents to spec (grows the roster correctly, no bloat)
- **skill-forge** — turns a recurring pattern/lesson into a real installed skill the whole team gains
- **eval-master** — measures whether changes actually improved quality (evals/benchmarks/regressions) — turns "we improved" into a number
- **memory-curator** — consolidates/dedupes/prunes memory + docs so the ruleset stays sharp instead of bloating (the counterweight to retrospective)
- **pattern-librarian** — harvests reusable components/templates into a growing library so each build starts faster

## Typical runs (conductors orchestrate; scale down for small jobs)
- **Product:** `product-strategist → art-director → ux → ui (+brand-identity) → build (front/back/data/AI/payments, + copy) → motion → gates (code-quality, test, design, security, qa, performance) + art-director taste gate → docs → launch`
- **Marketing:** `marketing-strategist → brand-strategist (message) + brand-identity-designer (look) → conversion-copywriter → creative (graphic-asset-designer / video-producer / ai-media-producer / presentation-designer) → channels (social / email / seo / paid) → marketing-analyst`

Independent steps run in parallel. Always run the gates before a real ship; **never merge to `main`, deploy to production, publish, send, or spend ad budget without explicit sign-off** — production agents draft/stage, the human approves the go-live.

## How to invoke
- Ask by name: *"delivery-lead, plan this build"*, *"marketing-strategist, run a launch campaign"*, *"video-producer, make a 9:16 reel"*, *"run security-reviewer + qa-verifier on the branch"*.
- Or via the Agent tool with `subagent_type: "<name>"`. Independent agents can run in parallel.

## Notes
- **Newly added agents register on the next session.** If a name isn't available as a `subagent_type` yet, restart the session (or, one-off, run a general-purpose agent told to read that agent's `.md` first).
- **Machine-wide, single source:** canonical files live on `D:\.claude\agents\`; `C:\Users\Jiggetts\.claude\agents\` links to them, so they load in every project and there's one set to edit.
- **Tuning:** edit any agent's `.md`; edit [STANDARDS.md](STANDARDS.md) / [CRAFT.md](CRAFT.md) to move the bar for the whole team at once.
