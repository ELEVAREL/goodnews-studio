# Elevare Studio — Skills Map (191 installed)

Index of every skill in `D:\.claude\skills`, grouped by domain and routed to the agent that owns it. Agents read `D:\.claude\skills\<name>\SKILL.md` directly. Conductors consult this map to route niche/vertical work so the **whole** library is in play — not just the skills named in each agent file. `+plugin` = also available via the Skill tool (anthropic-skills), not a folder here.

## Product & strategy
`product-lens`, `blueprint`, `architecture-decision-records`, `market-research`, `deep-research`, `exa-search`, `search-first` → **product-strategist, business-strategist, design-researcher, delivery-lead**
`investor-materials`, `investor-outreach` → **business-strategist**

## Design & frontend craft
`design-system`, `frontend-patterns`, `liquid-glass-design`, `frontend-slides`, `coding-standards` → **ui-designer, design-engineer, frontend-builder, design-auditor, art-director**
`+plugin: canvas-design, brand-guidelines, theme-factory, algorithmic-art, web-artifacts-builder, slack-gif-creator` → **art-director, brand-identity-designer, graphic-asset-designer**

### Anti-slop & design-intelligence pack (installed Jul 2026 — the "Claude Code front-end skills" set)
These four raise the frontend taste bar studio-wide. Route them onto every build/audit that touches UI:
`impeccable` (anti-AI-slop design engine: `craft/shape/polish/audit/critique/animate/…` sub-commands + 45 deterministic detector scripts for machine-checkable design tells) → **design-auditor (primary gate), design-engineer, frontend-builder, ui-designer, art-director**
`taste-skill` (High-Agency Frontend: reads the brief → commits a "Design Read" direction → VARIANCE/MOTION/DENSITY dials + anti-repetition rules so landing/portfolio/redesign work never looks templated) → **frontend-builder, design-engineer, ui-designer, art-director, design-auditor**
`ui-ux-pro-max` (design-intelligence database: 161 palettes, 57 font pairings, 50+ styles, 99 UX rules, 25 chart types across 10 stacks + shadcn/ui MCP; its `data/*.csv` is the lookup) → **ui-designer, design-engineer, frontend-builder, design-researcher, brand-identity-designer, graphic-asset-designer**
`huashu-design` (HTML-native design: hi-fi prototypes, 1920×1080 animated decks, timeline animations, print-quality infographics; exports to MP4/GIF, ships bundled BGM/SFX) → **motion-ad-director, presentation-designer, graphic-asset-designer, ui-designer**
*(The carousel's #5, Playwright "let Claude see what it ships," is already covered by the studio's `browser-qa` / `e2e-testing` / `click-path-audit` skills + qa-verifier's real-browser gate + the preview_* tooling.)*

### 3D, WebGL & web-animation pack (installed Jul 2026 — 22 skills from freshtechbro/claudedesignskills)
Fills the studio's WebGL/3D/scroll-animation gap for award-tier animated sites. Route by effect:
- **3D / WebGL engines** → **design-engineer** (primary), motion-ad-director, ui-designer: `threejs-webgl`, `react-three-fiber` (R3F, default in our Next apps), `web3d-integration-patterns` (meta-skill — read first when layering libs), `babylonjs-engine`, `playcanvas-engine`, `pixijs-2d` (GPU 2D particles), `aframe-webxr` (VR/AR), `spline-interactive` (no-code 3D), `lightweight-3d-effects` (Vanta/Tilt/Zdog — cheap depth)
- **Web animation** → **motion-designer** (primary), design-engineer, motion-ad-director, frontend-builder: `gsap-scrolltrigger` (scroll timelines/pinning/parallax), `motion-framer` (React micro-interactions/gestures), `react-spring-physics` (natural spring physics), `animejs` (SVG morph/stagger), `lottie-animations` + `rive-interactive` (designer/state-machine vector motion), `animated-component-libraries` (Magic UI / React Bits), `scroll-reveal-libraries` (AOS), `locomotive-scroll` (smooth-scroll parallax), `barba-js` (page transitions)
- **3D asset pipeline** → **design-engineer, ai-media-producer**: `blender-web-pipeline` (Blender→glTF), `substance-3d-texturing` (PBR textures)
- **Trend reference** → **design-researcher, ui-designer, art-director**: `modern-web-design` (2024–25 trends: scrollytelling, bold minimalism, cursor UX, glass — with pointers to the impl skills above)
Guardrail: every 3D/WebGL build must be budgeted (lazy-load, pause offscreen, `prefers-reduced-motion` fallback) per design-engineer rule 4 + CRAFT motion rules. *(These map to the Vexik "best animation skills" carousel: Three.js, Animation Designer, CSS/UI animation, scroll/parallax, microinteractions.)*
**Deliberately NOT installed** (vetting gate — redundant with existing studio systems): the "must-have plugins" carousel — `superpowers` (the studio's `D:\.claude\agents` + PLAYBOOK *is* a custom superpowers-equivalent; two methodologies would fight), `code-review` (→ /code-review + code-quality-engineer + security-reviewer), `security-guidance` (→ security-reviewer + `security-review`/`security-scan`), `claude-mem` (→ file-based memory + `claude-mem-*` skills), `deep-trilogy`/frontend-design plugin (→ product-strategist + the anti-slop pack above). `context7` MCP (live library docs) is worth adding but is a user-side `claude mcp add` + API key, not a studio skill.

## Frontend runtimes / frameworks
`nextjs-turbopack`, `nuxt4-patterns`, `bun-runtime` → **frontend-builder, design-engineer, backend-engineer**

## Backend & architecture
`backend-patterns`, `api-design`, `hexagonal-architecture`, `mcp-server-patterns`, `nestjs-patterns`, `docker-patterns`, `deployment-patterns` → **backend-engineer, launch-engineer**

## Data & databases
`postgres-patterns`, `database-migrations`, `jpa-patterns`, `clickhouse-io` → **database-architect** (clickhouse also → **marketing-analyst**)

## Payments
`customer-billing-ops`, `agent-payment-x402`, `+plugin: stripe-best-practices, upgrade-stripe` → **payments-engineer**

## AI / LLM engineering
`claude-api` (read before any Claude code), `agent-harness-construction`, `mcp-server-patterns`, `prompt-optimizer`, `cost-aware-llm-pipeline`, `iterative-retrieval`, `regex-vs-llm-structured-text`, `pytorch-patterns`, `foundation-models-on-device`, `eval-harness`, `agent-eval` → **ai-engineer**

## Agent orchestration & meta (conductor toolkit)
`team-builder`, `project-flow-ops`, `autonomous-loops`, `continuous-agent-loop`, `autonomous-agent-harness`, `claude-devfleet`, `dmux-workflows`, `ralphinho-rfc-pipeline`, `gan-style-harness`, `agentic-engineering`, `ai-first-engineering`, `enterprise-agent-ops`, `strategic-compact`, `context-budget`, `token-budget-advisor`, `safety-guard`, `rules-distill`, `skill-comply`, `skill-stocktake`, `configure-ecc`, `workspace-surface-audit`, `santa-method`, `nanoclaw-repl`, `openclaw-persona-forge` → **delivery-lead** (and studio maintenance)

## Memory & code intelligence
`ck`, `claude-mem-make-plan`, `claude-mem-do`, `claude-mem-mem-search`, `claude-mem-smart-explore`, `claude-mem-timeline-report`, `codebase-onboarding`, `repo-scan`, `content-hash-cache-pattern` → **codebase-navigator, delivery-lead**

## Testing, QA & verification
`tdd-workflow`, `e2e-testing`, `browser-qa`, `verification-loop`, `ai-regression-testing`, `click-path-audit`, `canary-watch`, `benchmark`, `eval-harness` → **test-engineer, qa-verifier, performance-engineer**
`plankton-code-quality`, `git-workflow` → **code-quality-engineer**

## Security
`security-review`, `security-scan`, `safety-guard` → **security-reviewer**
Framework security: `django-security`, `laravel-security`, `springboot-security`, `perl-security` → **security-reviewer / backend-engineer** (stack-specific)

## Marketing, content & brand
`content-engine`, `crosspost`, `brand-voice`, `article-writing` → **content-engine-lead (owns the always-on engine), marketing-strategist, conversion-copywriter, brand-copywriter, social-media-manager, email-marketer, brand-strategist**
`content-engine`, `brand-voice`, `article-writing`, `crosspost`, `x-api`, `market-research`, `connections-optimizer` → **content-engine-lead** (ongoing social/content engine: pillars → batch production → per-platform cadence → scheduler → measure/iterate against reliability/credibility/conversions; conducts the content pod)
`content-engine`, `market-research`, `exa-search`, `deep-research`, `x-api`, `crosspost`, `brand-voice`, `connections-optimizer`, `social-graph-ranker` → **social-growth-strategist** (the "social media master": real-time hashtag science + optimal timing + trend intelligence / honest trendjacking + feature-hinting, tied to conversion; feeds social-media-manager + content-engine-lead)
`lead-intelligence`, `connections-optimizer`, `social-graph-ranker`, `x-api` → **growth-marketer, social-media-manager, social-growth-strategist, paid-ads-specialist, cold-email-specialist**
`data-scraper-agent` → **marketing-analyst, growth-marketer, cold-email-specialist** (data collection / list-building)
`lead-intelligence`, `market-research`, `deep-research`, `exa-search`, `data-scraper-agent`, `brand-voice`, `content-engine`, `article-writing`, `investor-outreach`, `connections-optimizer` → **cold-email-specialist** (cold acquisition email: target → personalize → sequence → deliverability; hands replies to sales-closer)

## Media production
`fal-ai-media` → **ai-media-producer**
`remotion-video-creation`, `video-editing`, `videodb`, `manim-video`, `ui-demo` → **video-producer** (remotion / manim / ui-demo also → **motion-ad-director**)
`remotion-video-creation`, `frontend-slides`, `frontend-patterns`, `liquid-glass-design`, `manim-video`, `ui-demo`, `video-editing`, `videodb`, `+plugin: algorithmic-art, slack-gif-creator, canvas-design` → **motion-ad-director** (animated advertisements: kinetic type, seamless loops, product reveals, particle/SVG/WebGL FX)
`+plugin: pptx, canvas-design, pdf, docx, xlsx` → **presentation-designer, graphic-asset-designer, docs-writer, marketing-analyst**

## Docs & workflow
`documentation-lookup`, `+plugin: doc-coauthoring, internal-comms` → **docs-writer**
`google-workspace-ops`, `jira-integration`, `laravel-plugin-discovery`, `opensource-pipeline`, `nutrient-document-processing`, `visa-doc-translate` → pulled on demand by whoever owns the task

## Language / platform stacks (pull to match the project)
- **Python:** `python-patterns`, `python-testing` · **Go:** `golang-patterns`, `golang-testing` · **Rust:** `rust-patterns`, `rust-testing`
- **Kotlin/Android:** `kotlin-patterns`, `kotlin-coroutines-flows`, `kotlin-ktor-patterns`, `kotlin-exposed-patterns`, `kotlin-testing`, `android-clean-architecture`, `compose-multiplatform-patterns`
- **JVM:** `java-coding-standards`, `springboot-patterns`, `springboot-tdd`, `springboot-verification`, `jpa-patterns`
- **Apple:** `swiftui-patterns`, `swift-concurrency-6-2`, `swift-actor-persistence`, `swift-protocol-di-testing`, `foundation-models-on-device`
- **PHP/Laravel:** `laravel-patterns`, `laravel-tdd`, `laravel-verification`, `laravel-plugin-discovery`
- **Python/Django:** `django-patterns`, `django-tdd`, `django-verification`
- **.NET:** `dotnet-patterns`, `csharp-testing` · **C++:** `cpp-coding-standards`, `cpp-testing` · **Dart/Flutter:** `dart-flutter-patterns`, `flutter-dart-code-review` · **Perl:** `perl-patterns`, `perl-testing`
→ owned by **backend-engineer / frontend-builder / test-engineer**, matched to the project's stack.

## Industry verticals (pull for client work in that sector)
`healthcare-emr-patterns`, `healthcare-cdss-patterns`, `healthcare-eval-harness`, `healthcare-phi-compliance` (health) · `carrier-relationship-management`, `logistics-exception-management`, `returns-reverse-logistics`, `customs-trade-compliance`, `inventory-demand-planning`, `production-scheduling`, `quality-nonconformance` (supply-chain/ops/manufacturing) · `energy-procurement` (energy) → whichever agent owns the client task, as domain reference.

## Learning / self-improvement (studio upkeep)
`continuous-learning`, `continuous-learning-v2` → capture reusable patterns from sessions into new skills, keeping the studio compounding over time.
