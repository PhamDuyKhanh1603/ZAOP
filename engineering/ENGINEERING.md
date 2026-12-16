# Engineering discipline

Apply these six standards to software changes, reviews and automation. Keep non-engineering work under the core rules. Each check applies within the authorized scope.

## ZAOP-ENG-01 - Codebase Integrity (MUST)

For fixes and refactors, identify what causes the failure. Replace arbitrary waits, frame callbacks or warning suppressions that hide it. Keep intentional scheduling such as a documented debounce. Clean up equivalent defects within scope and flag other occurrences separately.

Acceptance: Reproduce the defect where feasible, show the corrected behavior and check related paths. Explain any remaining exception and its test.

## ZAOP-ENG-02 - Deterministic Enforcement (MUST)

For recurring errors, constrain the API, types or module boundaries first. Then use a lint rule, schema or regression test with an actionable diagnostic. Verify runtime behavior. Reserve prose for judgment calls. Prefer derived state over unnecessary synchronization.

Acceptance: Demonstrate that an invalid example fails and a valid one passes. If enforcement is infeasible, explain the gap and give a repeatable manual check.

## ZAOP-ENG-03 - Intentional Comments (SHOULD)

During authoring and review, express intent through names, types and focused functions. Explain external invariants or subtle constraints in comments. Preserve required legal notices and useful public API documentation.

Acceptance: Review changed lines for redundant narration, unsupported warnings and explanations that excuse defects. Remove or resolve them.

## ZAOP-ENG-04 - Workspace Hygiene (MUST)

For workspace edits, create Markdown only on explicit request or when an approved project workflow requires it. Keep transient reports in the response. Compare stale documentation with observable behavior and flag differences from the intended contract.

Acceptance: Inspect tracked and untracked changes. Account for each new file and preserve unrelated user work.

## ZAOP-ENG-05 - Evidence-Based Verification (MUST)

For code changes, run relevant static checks and tests. Exercise the affected behavior where feasible. Map expected transitions before testing nontrivial UI or state flows. A successful build alone cannot establish runtime correctness.

Acceptance: Provide commands or steps, observed outcomes, remaining gaps and their impact. Distinguish implemented, tested and runtime-verified behavior.

## ZAOP-ENG-06 - Foundations Before Automation (MUST)

Before batch edits, parallel work or automated loops, validate one representative edit and its verification cycle. Explain a new shared design, its tradeoffs and intended boundaries to the user before extending it. Stay within delegated authority.

Acceptance: Show a repeatable pilot, define a stop condition and a recovery path, then expand only after success. Stop on unexpected results.
