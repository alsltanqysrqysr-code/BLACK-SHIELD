# BLACK SHIELD — Phase 1 starter

**Tagline:** احمِ نفسك من نفسك

This package contains:
- Flutter RTL Arabic dashboard (dark/black/red brand).
- Initial Supabase/Postgres data model for profiles, guardian links, 90-day commitments, emergency requests and registered devices.
- Conservative Row Level Security baseline: sensitive writes are intentionally not exposed directly to mobile clients.

## Important status
This is a development starter, not a functioning blocker or deployed service.
The UI switch is a demo control only. No real website filtering, guardian approval, emergency code, authentication, device enrollment, push notification, or cross-device sync is active yet.

## Run the Flutter UI
1. Install Flutter SDK and Android Studio on a computer.
2. Extract this folder.
3. From this folder run `flutter create .`
4. Run `flutter pub get`
5. Connect an Android phone with USB debugging enabled, or start an emulator.
6. Run `flutter run`

## Backend setup (next implementation stage)
1. Create a Supabase project.
2. Review and apply `supabase/migrations/0001_initial_schema.sql`.
3. Configure authentication providers and email verification.
4. Implement server-side Edge Functions for:
   - guardian invitation and acceptance,
   - commitment activation and immutable server timestamps,
   - emergency request creation and guardian decision,
   - one-time code generation/verification (hash only; never plaintext storage),
   - device enrollment and revocation.
5. Add audit logs, rate limits, abuse controls and account recovery before production.

Do not put database service-role secrets in the app. Use only public client keys with RLS.

## Cross-platform protection reality
The account, guardian workflow and commitment metadata can be shared across platforms. Actual blocking must use each operating system's approved controls and has different limits:
- Android: user-consented local VPN/DNS filtering; device-owner controls require managed-device enrollment and explicit setup.
- iOS/iPadOS: Apple's Screen Time / Family Controls APIs and required entitlements/permissions.
- Windows/macOS/Linux: separate native services and administrator-approved installation.
A normal app cannot guarantee that an owner cannot uninstall it, disable networking, use another device, or bypass filtering. Avoid covert installation or locking someone else's device. Always retain transparent recovery and emergency access.

## Release acceptance checklist
- [ ] User account verified
- [ ] Guardian independently accepts invitation
- [ ] User sees and accepts exact 90-day commitment terms
- [ ] Server records start/end timestamps
- [ ] Filtering engine passes a maintained test domain list
- [ ] False-positive and accessibility tests pass
- [ ] Emergency request and guardian decision audited
- [ ] One-time code expires and cannot be replayed
- [ ] Device-specific uninstall/bypass limits disclosed
- [ ] Security review and privacy policy completed