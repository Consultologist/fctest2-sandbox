# fctest2-sandbox

A throwaway repository for testing [factoryctl](https://github.com/Consultologist/factoryctl):
its second test build, `fctest2`, runs here beside `fctest` (which builds
[fctest-sandbox](https://github.com/Consultologist/fctest-sandbox)) on the same server, to test
several builds on one server (factoryctl 0.4.0). Nothing here is meant to last.

- `src/greeting.sh`: a tiny shell program.
- `tests/test.sh`: its tests.
- `factoryctl/fctest2.toml`: the build's config, the source for
  `/etc/factoryctl/builds/fctest2.toml` (no secrets; fill in `<owner-login>` and
  `<session-account>` before installing it).
- `docs/BUILD-RUNBOOK.md`: the sessions' instructions.
- `docs/plans/`: the owner's approved plan for each area.
- `.github/workflows/ci.yml`: CI, whose job `test` is the check the gate waits for.

What the build tests is in fctest-sandbox's `docs/TEST-PLAN.md`, "The 0.4.0 run".

To run the tests locally: `bash tests/test.sh`.
