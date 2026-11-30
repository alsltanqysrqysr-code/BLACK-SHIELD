# Product specification

## Roles
- **Member:** owns the account, sees the active commitment, submits emergency requests and sees enrolled devices.
- **Guardian:** accepts an invitation from their own verified account, reviews requests, and approves/denies only the explicitly agreed actions.

## Commitment
- Fixed duration: 90 days.
- The commitment starts only after the member confirms the terms, a guardian is linked, and the protection engine reports a successful setup.
- Server time is authoritative; the mobile clock is not.
- No silent extension or hidden lockout.

## Emergency process
- Member submits a request.
- Server records request time and a 24-hour review deadline.
- Guardian receives a notification and approves or denies.
- If approved, server issues a narrowly scoped, single-use, short-lived authorization.
- Store only a hash of any code; enforce rate limits and audit every attempt.
- The member must be told exactly what the authorization permits.

## Protection boundaries
- Block known adult domains and selected categories through supported OS mechanisms.
- Provide an override/report flow for false positives.
- Do not inspect private messages or unrelated traffic.
- Do not claim 100% blocking or tamper-proof deletion prevention.