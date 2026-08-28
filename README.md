# Tiptop Fashion

Working repository for Tiptop Fashion.

## Marketing skills

This repo is wired up to the [marketingskills](https://github.com/coreyhaines31/marketingskills)
plugin by Corey Haines (MIT) — 50 marketing skills covering conversion optimization,
copywriting, SEO, paid ads, ad creative, pricing, retention, and growth.

The plugin is referenced, not vendored: `.claude/settings.json` registers the upstream
marketplace and enables the plugin, so the skills stay in sync with upstream rather than
being copied into this repo.

```json
{
  "extraKnownMarketplaces": {
    "marketingskills": {
      "source": { "source": "github", "repo": "coreyhaines31/marketingskills" }
    }
  },
  "enabledPlugins": { "marketing-skills@marketingskills": true }
}
```

### Using them

Open this repo in Claude Code and approve the marketplace when prompted. The skills then
load automatically — describe the task ("rewrite the product page copy", "plan the spring
launch") and the matching skill triggers on its own. To browse or manage them:

```
/plugin marketplace add coreyhaines31/marketingskills   # if not auto-registered
/plugin install marketing-skills
```

### What's included

| Area | Skills |
| --- | --- |
| Copy & creative | `copywriting`, `copy-editing`, `ad-creative`, `image`, `video`, `offers` |
| Conversion | `cro`, `ab-testing`, `signup`, `onboarding`, `popups`, `paywalls`, `pricing` |
| SEO | `seo-audit`, `ai-seo`, `programmatic-seo`, `schema`, `site-architecture`, `competitors`, `aso` |
| Demand gen | `ads`, `social`, `emails`, `sms`, `cold-email`, `prospecting`, `lead-magnets`, `free-tools` |
| Partnerships & PR | `influencer-marketing`, `co-marketing`, `public-relations`, `events`, `community-marketing`, `referrals`, `directory-submissions` |
| Strategy | `marketing-plan`, `content-strategy`, `launch`, `product-marketing`, `marketing-ideas`, `marketing-loops`, `marketing-psychology`, `marketing-council` |
| Research | `customer-research`, `competitor-profiling`, `analytics`, `attribution` |
| Revenue & retention | `churn-prevention`, `revops`, `sales-enablement` |

Full skill documentation lives in the [upstream repo](https://github.com/coreyhaines31/marketingskills).
