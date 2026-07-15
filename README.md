# infra-ci-lab
Infrastructure CI pipeline: every push is linted (shellcheck, yamllint),
tested (ansible syntax check, dry run, real run, idempotency proof),
and only then eligible for deploy — gated to the main branch.
