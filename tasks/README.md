# tasks

The issue tracker, in plain markdown. One file per issue, named
`<type>-<slug>.md` where type is `feat`, `fix`, `perf`, `refactor`, or `chore`.

Write the issue the way you would brief a person: what the problem is, what
"done" looks like, and any constraint that is not obvious from the code. An agent
reads this file and nothing else before starting, so ambiguity here becomes
rework later.

When an issue is finished, append a `## Resolution` section — what was actually
done, what was cut and why, and anything the next person would otherwise have to
re-derive — then move the file to `archive/`. `archive/` is history only; nothing
in it is outstanding work.

**The contents of this folder are gitignored** — see the last lines of the repo's
`.gitignore`, which commit this README and nothing else. The backlog stays on
your machine. Delete those lines if you would rather share it.
