# GroovyScript Layout

This pack uses GroovyScript instead of CraftTweaker.

- `runConfig.json`: GroovyScript load-order configuration.
- `preInit/`: early definitions that must exist before registry-dependent scripts.
- `postInit/`: recipe removals, additions, and integration scripts.

Keep scripts grouped by design intent rather than by mod name.
