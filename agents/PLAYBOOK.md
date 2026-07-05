# Elevare Studio — Operating Playbook

How the studio turns an idea into a shipped result, every time. This is the process the conductors (**delivery-lead**, **marketing-strategist**) run, and the map anyone can follow. Pair with [STANDARDS.md](STANDARDS.md) (the bar), [CRAFT.md](CRAFT.md) (visual bar), [SKILLS-MAP.md](SKILLS-MAP.md) (which of the 162 skills to pull), and [README.md](README.md) (the roster).

## The loop (every job runs this)
```
INTAKE → TRIAGE → PLAN → EXECUTE → GATE → SHIP → MEASURE → LEARN → ITERATE
```
Scale it to the job: a one-line fix skips most of it; a new product runs the whole thing. The conductor decides how much.

### 1. INTAKE — capture the real request
- **Ask first, always: is this a CLIENT project or a PERSONAL / Elevare Studio idea?** Never assume — it changes ownership, branding, deploy target, monetization, and whether the "Powered by Elevare Studio LLC" credit applies.
- Restate the goal in one sentence and name the outcome/definition of done.
- Capture constraints: scope, deadline, budget, what the client supplies (keys, photos, copy, accounts), and whether a brand already exists.
- Ask only the 1–3 questions that actually change the plan. Don't invent requirements; don't stall on things with a sensible default.

### 2. TRIAGE — pick the conductor + playbook
- **Product / build / technical / research** → **delivery-lead**.
- **Marketing / content / campaign / creative assets** → **marketing-strategist**.
- **Tiny, single-specialist task** → route straight to that specialist (skip the conductor).
- **Unfamiliar existing codebase** → **codebase-navigator** runs first, always, before any change.
- Choose the matching playbook (section below).

### 3. PLAN — decompose + route
The conductor produces a step list: each step has an owner agent, a self-contained brief (so the agent can act cold), its dependencies, and whether it runs in parallel. Flag every human decision point up front.

### 4. EXECUTE — specialists work, in parallel where independent
- Independent work runs concurrently (e.g. copy + visuals + video; or the six quality gates).
- Dependent work is sequenced (data model before backend; direction before UI; UI before motion).
- Every agent finishes with the **handoff report** (below). The conductor reads it and decides the next step.

### 5. GATE — nothing ships un-checked
Run the relevant gates (parallel):
- **Build gates:** code-quality-engineer, test-engineer, design-auditor, security-reviewer, qa-verifier, performance-engineer, + **art-director** taste gate. The taste gate is not optional polish and finds a DIFFERENT defect class than the technical audits (it looks at the product, not a checklist): its first pass on a portal caught a functional blocker (an unstyled view-toggle state) plus systemic button-hierarchy/theme-layer issues that four prior technical audits never flagged. Run art-director at least once per product, early enough that its findings can still be acted on — never only as final signoff.
- **Failure-mode / lifecycle pass — required for any long-running product (daemon, engine, installer, packaged/desktop app), owned by qa-verifier:** don't stop at happy-path QA. Kill it mid-run, fill the disk, unplug the camera/pull the network, restart it — and confirm no leaked child processes, no destructive prune deleting everything, no dead thread reporting "running", and that every offered action (self-update, export, download) actually completes once against the real artifact. A product that "passed gates" once still shipped 6 lifecycle blockers because this pass was skipped (see STANDARDS "Long-running processes & failure modes").
- **Marketing gates:** art-director (craft) + marketing-strategist (on-message, complete, honest) + a fact/claims check.
A gate that fails sends the item back with a precise repro/fix — it does not get waved through. **When independent gates converge on the same finding, call it out and rank that fix #1** — cross-auditor convergence is the strongest priority signal. **For a constrained/existing codebase, give every gate the constraints brief up front** (how it's built + what not to recommend) so no gate spends itself on out-of-scope advice. **Always close a gate phase by having `eval-master` score the run and append it to `evals/scores.js`** so the improvement dashboard updates — every run, no exceptions.

### 6. SHIP — only on human sign-off
Production/outward actions are **stop-and-ask** (see the gate list). The agent stages everything and presents it; the human approves the go-live.

### 7. MEASURE
performance-engineer / marketing-analyst define what's tracked and read the results.

### 8. LEARN — close the loop (the self-improvement layer)
This is why the studio compounds. Cadence:
- **Every gate run / substantive job — ALWAYS:** run **eval-master** to **score the run** (rubric composites per agent) and **append it to `D:\.claude\agents\evals\scores.js`** so the improvement dashboard updates — this is mandatory, not optional; it's how "the team is getting better" stays a measured fact instead of an assumption. Also run **retrospective** (encodes blind spots into agents/standards/memory) and **pattern-librarian** (harvests reusable assets).
- **When a lesson recurs or a gap appears:** **skill-forge** turns the pattern into a real installed skill; **agent-architect** creates/refines an agent to own it.
- **Periodically (studio upkeep):** **memory-curator** consolidates/prunes so the ruleset stays sharp instead of bloating.
Then ITERATE — a measurably sharper team runs the next job.

---

## Handoff protocol (every agent returns this)
A subagent's final message is a **report to the conductor**, not chat. Keep it tight:
1. **Done:** what was produced/changed (file paths).
2. **Evidence:** how it was verified (what was rendered/tested/measured; console clean?).
3. **Open items / risks:** anything unfinished, uncertain, or deferred.
4. **Needs from human/client:** keys, accounts, assets, decisions, sign-off.
5. **Next:** the recommended next step/agent.

## Human sign-off gates (never auto-do these)
Merge to `main` · deploy to production · publish/post any content · send email/DMs · spend ad budget · make payments/move money · change access or delete data · anything irreversible or outward-facing. Agents draft and stage these; the human approves.

## Parallelization rules
- Fan out anything independent (multiple assets, multiple review dimensions, multiple pages).
- Barrier only when the next step genuinely needs all prior results (e.g. assemble the campaign once all assets exist).
- Isolate file-mutating parallel agents (separate worktrees) so they don't collide. **Parallelize by file, not by task:** a single large shared file (e.g. a monolithic `HOMEPAGE.html`) can't be safely split across concurrent editors even in worktrees — the conductor keeps it single-owner and only fans out file-isolated modules. Single-owner may **transfer** mid-wave (e.g. conductor makes the core edits, then hands the whole file to one builder for the mechanical pass) — ownership must be exclusive at every moment, not necessarily fixed for the wave, and the handoff is explicit.
- **Packaging is a barrier step — never rebuild a shipped artifact (zip, bundle, installer, gallery) while any agent is mid-flight in a file it contains.** An interim package silently captures in-progress state and can be handed off as final. The conductor rebuilds the artifact only after every owner of a contained file has reported done (an interim zip on a portal run did capture a half-edited shipped file before this was caught).
- **Async subagents can stall on the ~600s stream watchdog — don't lose the work; take over and resume.** Early in a session, spawned agents sometimes die on a stream-timeout before reporting (2 dead on the a client build); later waves of 3 and 6 ran fine, so it's intermittent, not fatal. Recovery pattern when an agent goes silent past the watchdog: (1) treat it as dead, don't wait indefinitely; (2) check its **partial on-disk output** — a stalled agent has usually written real files; (3) resume from that state or have the conductor finish the step directly (a solo fallback shipped the a client build), then re-run the gates on the result. Never restart a stalled build from zero without first inspecting what already landed.
  - **Detect the stall by output-file size + mtime, not by reading the agent's stream.** A hung agent produces a 0-byte report that hasn't been touched in minutes — poll the expected output path's size/mtime (metadata only; never tail the JSONL, which can re-trigger the same read stall). 0 bytes and mtime older than the watchdog window = dead; take over.
  - **Image-heavy gate agents are the highest stall risk — don't fan out multi-PNG reads.** Tasks that Read several large PNGs (print-ad taste/design/claims gates) reliably starve the stream watchdog (3 gate agents each asked to Read 3 PNGs; all 3 produced 0-byte output and died past 860s on a print-ad job). Mitigate: give each image-reading agent **one image at a time**, or have the conductor run image-based gates **inline** (it can Read PNGs directly without the subagent stream layer). Prefer text-summarized briefs over shipping raw images into a subagent.
- **Standard pattern for any parallel build/fix wave (do this every time):** (1) assign each agent a disjoint set of files it exclusively owns — no two agents touch the same file; (2) before fan-out, **pin every cross-agent wire contract** (fetch request/response shapes, function signatures, DB columns, event payloads) in the brief so producers and consumers agree without seeing each other's code. This combo shipped a 6-agent fix wave with zero contract-seam breakage; skipping the pinned contract is how a green build hides mismatched request/response shapes across agents (see [[parallel-wave-contract-seams]]). Still do a real round-trip QA after — a green build/tsc does not prove the seams line up.

---

## Playbooks by job type

**A. New static site / product** (marketing site, shop, portal — the default)
`product-strategist` → `design-researcher` + `art-director` (direction) → `ux-designer` → `ui-designer` (+ `brand-identity-designer` if no brand) → `frontend-builder`/`design-engineer` + `brand-copywriter` (parallel) → `motion-designer` → **gates** → `docs-writer` → `launch-engineer` (sign-off).

**B. New app-scale product** (Next + Supabase + Stripe + Claude)
`product-strategist` (+ `business-strategist` if a venture) → design track (A) in parallel with data/back track: `database-architect` → `backend-engineer` → (`payments-engineer` / `ai-engineer` as needed) → `frontend-builder`/`design-engineer`, with `devops-engineer` on CI/CD + environments/secrets → **gates incl. code-quality + test-engineer** → `compliance-counsel` (privacy/ToS/cookie before any data collection) → `docs-writer` → `launch-engineer`/`devops-engineer` deploy (sign-off) → `analytics-engineer` instruments product metrics post-launch.

**C. Feature addition** (existing product)
`codebase-navigator` (if unfamiliar) → `ux-designer`/`product-strategist` (scope) → right engineer builds → `test-engineer` → scoped **gates** → `launch-engineer`.

**D. Bug fix**
`codebase-navigator` (locate) → `test-engineer` (write a failing repro test) → engineer fixes → `qa-verifier` → ship. The test stays so it can't regress.

**E. Redesign / craft level-up**
`design-researcher` → `art-director` (direction) → `ui-designer` → `design-engineer` + `motion-designer` → **5-gate parallel wave: `design-auditor` + `art-director` + `performance-engineer` + `security-reviewer` + `code-quality-engineer`** → ship. Run all five concurrently and reconcile convergent findings before shipping — a redesign touches tokens, fonts, and imports app-wide, so it needs the perf/security/code gates too, not just the taste pair. Audit the token/CSS file itself (contrast tokens as text, self-slop, faux-bold, dead scale-tokens, hot-route imports), not only rendered pages. See [[redesign-integration-playbook]].

**F. Marketing campaign / launch kit** — *bounded* campaign. (For an **ongoing, always-on content engine** rather than a one-off campaign, the conductor is **`content-engine-lead`**: it owns pillars → batch-production workflow → per-platform cadence → scheduler/auto-poster wiring → the living editorial calendar → a measure/iterate loop, optimizing continuously against reliability / credibility / conversions, and conducts the same content pod below between and across campaigns. The **`social-growth-strategist`** (the "social media master") feeds both this campaign and the ongoing engine with the real-time growth layer: rotating per-niche hashtag sets, optimal-timing windows [sharpened by the account's own IG/Meta Insights + Pixel over time], live trend picks with honest brand adaptation tied to the offer, and feature-hinting so posts spread AND convert — social-media-manager and content-engine-lead slot its brief into the calendar/queue.)
`marketing-strategist` (strategy + calendar) → `brand-strategist` (message) + `brand-identity-designer` (look, if needed) → `conversion-copywriter` → **parallel creative:** `graphic-asset-designer` + `video-producer` + `motion-ad-director` (scroll-stopping animated ads — kinetic loops / product reveals / motion graphics) + `ai-media-producer` + `presentation-designer` → **parallel channel plans:** `social-media-manager` (+ `social-growth-strategist` supplying the hashtag/timing/trend/feature-hint growth layer) + `email-marketer` + `seo-specialist` + `paid-ads-specialist` → `marketing-analyst` (tracking) → **marketing gates** → **ship the Desktop preview gallery** (`node D:\.claude\agents\tools\build-gallery.mjs` → `C:\Users\Jiggetts\Desktop\<Project>-Marketing-Assets.html`; base64, self-contained, one preview+download surface for the owner — a required deliverable for every marketing job, see [[marketing-asset-gallery-staple]]) → sign-off to publish. **For an existing client, step 0 is: read the real brand tokens from the LIVE SITE SOURCE and check the client's own repo for prior marketing work — never design from memory or stale repo templates** (see STANDARDS).

**G. Single creative asset** (a reel / deck / graphic set / logo)
Straight to the producer (`video-producer` / `motion-ad-director` for an animated ad / `presentation-designer` / `graphic-asset-designer` / `brand-identity-designer`) with brand + copy inputs; `ai-media-producer` supplies generated media; `art-director` gate → deliver.

**H. Content / SEO program**
`seo-specialist` (keyword→page map + briefs) → `conversion-copywriter`/`brand-copywriter` (write) → `graphic-asset-designer` (visuals) → `launch-engineer` (structured data/sitemap) → `marketing-analyst`.

**I. Research / strategy**
`business-strategist` (market/venture) or `design-researcher` (design benchmark) or `product-strategist` (product) — grounded in the research skills (deep-research, market-research, exa-search) → decision-ready report.

**J. AI feature** (chat, generation, agent, RAG)
`product-strategist`/`ux-designer` (shape) → `ai-engineer` (reads `claude-api` first) → `backend-engineer` (serve it, keys server-side) → `test-engineer` (evals) → `security-reviewer` + `performance-engineer` (cost/latency) → ship.

**K. Fix/upgrade an existing/unknown repo**
`codebase-navigator` first (map + conventions + change site) → then whichever playbook fits.

**L. Productized client engagement (how the studio makes money)**
`offer-architect` (define/price the packaged offer) → `cold-email-specialist` (cold acquisition: ICP + list → hyper-personalized sequence → deliverability setup on a separate sending domain; opens the funnel, drafts only) → `sales-closer` (discovery → proposal/SOW → close on every reply; drafts only, human sends/signs) → `client-partner` (onboarding + gather inputs) → **the right build/marketing playbook above** (delivery) → `client-partner` (handoff + walkthrough + recurring upsell + referral/testimonial) → capture a **case study** (proof for the next sale). Recurring add-on (care plan/retainer/content) proposed every time. **Cold outreach protects the primary domain** — cold email never sends from the transactional domain (see cold-email-specialist).

**M. Grow the studio's own pipeline (dogfood)**
Run playbook **F (marketing)** on the studio itself: `offer-architect` (the offers) → `marketing-strategist` (positioning + funnel) → site + content + lead-gen, with past work as case studies. Add a **direct-outbound engine** in parallel to inbound: `cold-email-specialist` (build the studio's ICP list → warm a separate sending domain → hyper-personalized cold sequence to target niches/local businesses → replies to `sales-closer`). Your own marketing is the first pipeline — a marketing studio with no marketing running is the #1 miss — and cold outbound is the fastest lever to book calls before inbound compounds. **Stand up the always-on content engine, not just launch bursts:** `content-engine-lead` owns the studio's ongoing engine (pillars → batched weekly content → scheduled cadence → measure/iterate), so the pipeline keeps filling between campaigns and the studio's authority/proof compounds — reliability, credibility, conversions as standing goals rather than campaign-only pushes. `social-growth-strategist` feeds the engine the daily/weekly growth-and-trend optimization pass (the "Social Autopilot"): fresh hashtag sets, timing windows sharpened by the account's own Insights/Pixel data, live trend picks adapted honestly to the offer, and rotating feature-hints — so the always-on content also spreads and converts, not just ships on cadence.

## Compounding the studio (do this every job — it's where leverage comes from)
- **Run the `retrospective` agent LAST.** It finds the blind spots the other agents missed this job, distills them into durable rules, and writes them back into the agent definitions / STANDARDS / CRAFT / PLAYBOOK / memory — so the same mistake can't recur. This is the flywheel; skipping it is how the team stops improving.
- **Harvest reusable assets:** after each job, pull anything reusable (a component, template, boilerplate, prompt, offer, design token set, campaign structure) into a library so the next job is faster. Job #10 should take a fraction of job #1.
- **Capture learnings:** use `continuous-learning` + memory to turn what worked into a new skill/rule/note, so the system gets smarter over time — don't re-solve solved problems.
- **Turn work into proof:** every shipped result becomes a case study/testimonial (client-partner) that feeds the next sale (sales-closer, growth-marketer).
- **Dogfood:** keep the studio's own marketing engine running (playbook M) — your pipeline is an asset, not an afterthought.
- **Throughput:** on the Max plan the constraint is attention, not tokens — run independent jobs in parallel and push recurring work (lead-gen, content, monitoring) to scheduled/background routines built by **automation-engineer**.

## Definition of done
Built and **verified in a browser with zero console errors** · all relevant **gates passed** (design, security, QA, perf, taste) · **docs updated** · every site we build ships a **"Powered by Elevare Studio LLC" footer credit linking to https://elevarestudio.co** (default on all builds; client white-label only if explicitly agreed) · on `dev` with **sign-off obtained before production** · outcomes reported honestly (placeholders and unverified items named).

**A substantial job is NOT done until the WHOLE flow has run — not a build+gates subset** (this recurs; see [[full-studio-flow-required]]). Before you call it shipped, confirm all four have happened or been *explicitly* skipped with a reason:
1. **Marketing wave** — `marketing-strategist` ran (launch kit / owned-channel + SEO plan), or an explicit "no marketing this round" from the human.
2. **Compliance** — **any site that collects PII or takes payments MUST get `compliance-counsel` (privacy policy + ToS, cookie/consent as needed) BEFORE launch.** This is a hard gate for data/payment sites, not optional; it was nearly missed on a live e-commerce build.
3. **Automated regression tests** — `test-engineer` wrote durable tests, and every bug a gate found got a repro test so it can't come back.
4. **LEARN loop** — `retrospective` + `eval-master` (+ `pattern-librarian`, `memory-curator`) closed the run. Skipping this is how the same class of bug reappears.

### Longevity gate — for anything meant to survive without its author (offline tools, portals, hand-off deliverables)
"User-proof for years" is a distinct review lens normal gates miss. Before calling such a job done, confirm:
- **Destructive actions are recoverable:** confirm + undo + a real recovery path (restore-from-backup **UI**, not just files sitting on disk that a non-author would never find).
- **Data is recoverable by a non-author** — a stranger can get their content back through the product, without the original builder.
- **Single points of failure are loudly documented** — an encryption pepper/key, a required env value, a one-way migration: if losing it bricks the app, say so at the top of the handoff doc.
- **The handoff/architecture doc SHIPS IN THE REPO** (MAINTAINER.md / NOTICE.md / README), not in session memory — session memory does not travel with the code. Owner: docs-writer; qa-verifier confirms the recovery UI actually works.

## Using the 162 skills
Agents read `D:\.claude\skills\<name>\SKILL.md` directly. [SKILLS-MAP.md](SKILLS-MAP.md) is the index — every skill grouped by domain and mapped to the agent that owns it, plus the industry-vertical skills to pull for client work in that sector. When a task is niche, the conductor consults the map and routes the exact skill, so the whole library is in play — not just the ones named in each agent file.
