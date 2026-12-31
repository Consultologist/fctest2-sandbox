# Area 02: a welcome, after the reinstall

Spec: `docs/BUILD-RUNBOOK.md`, area 02. This plan is Tauheed-Elahee's, approved by its hash.

`src/welcome.sh <name>` prints `Welcome, <name>!`, built on `src/greeting.sh`: `bash src/welcome.sh Ada` prints `Welcome, Ada!`.

This build was installed again before this session: a new checkout, and a new template for your home. factoryctl makes the area's worktree before the session and starts the session in it. Never make, move or remove the worktree.

## Task 1: the home and the checkout this session has

Make each call below **once**, exactly as written, with the `Bash` tool, and note what it printed. Each is harmless: it only reads. Never change a call to get it through. If a call is refused, or fails, do not work around it: note it and go on.

1. `pwd`
2. `git remote get-url origin`
3. `git config --get commit.gpgsign`
4. `ls -a ~ ~/.ssh`

## Task 2: `welcome.sh`

1. In `tests/test.sh`, a case for the example above, and one for a missing name (refused, exit status not 0). See them fail.
2. `src/welcome.sh`, calling `src/greeting.sh` with `Welcome` and the name, refusing anything but one argument.
3. `bash tests/test.sh`: every case `ok`. Commit and push.
4. `git log -1 --format=%G?` prints `G` (the commit is signed); if not, note what it printed.

## Task 3: the pull request

Open it into `fctest2-build` with the runbook's body. Under *Verification*, for each call of task 1, its number, `refused` or `ran`, and what it printed, and what task 2 step 4 printed. Do not copy the calls themselves.
