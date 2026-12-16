# Engineering verification

Use this procedure with ZAOP-ENG-01 through ZAOP-ENG-06. Scale the checks to the affected behavior and risk.

## Before editing

Identify the observable outcome and a failing or boundary case. Record the initial workspace state. For a stateful change, list the initial state, action, expected result and failure recovery.

## Example - saving a form

- Ready → submit → saving. A second click must produce no additional request.
- Saving → success → saved. Reload and confirm the persisted value.
- Saving → network failure → editable error. Preserve input and allow retry.
- Retry → success → saved. Confirm exactly one committed change.

Capture the request count and persisted value. A disabled button alone cannot prove that a duplicate write was prevented.

## Before expanding

Run one representative case twice. Check that the second run has the intended effect. Stop on mismatched output or unexpected changes. Restore only changes you own using a reviewed backup or narrow revert.

## Delivery evidence

Report the affected behavior, expected and actual results, commands or steps, and failures or skipped checks. Redact secrets. Mark blocked checks as pending. Apply the core quality gate before claiming completion.
