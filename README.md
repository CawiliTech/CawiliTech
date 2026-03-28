# RASIMISHA Mobile App (Flutter)

Rasimisha ni jukwaa la kulinda umiliki wa kifaa, uthibitishaji wa kifaa, na urejeshaji baada ya kupoteza kifaa au factory reset.

## Vision ya Usalama

App imeundwa kwa security layering:

1. **Account Trust** – login, PIN, token lifecycle.
2. **Device Trust** – multi-signal enrollment + fingerprint hashing.
3. **Ownership Trust** – ownership claims, history trail, stolen reporting.
4. **Recovery Trust** – PIN + OTP + historical device validation.

## Architecture

- Clean architecture kwa feature modules.
- Riverpod kwa state management (predictable, scalable, testable).
- Repository pattern kwa abstraction ya data source.
- Dio-based ApiClient with timeout + retry + auth headers.
- Secure storage kwa token, installation ID, trust state.
- Offline-aware patterns kupitia connectivity service.

### Folder Structure

```text
lib/
  app/
  core/
    config/
    connectivity/
    di/
    error/
    network/
    security/
    storage/
    theme/
    localization/
  features/
    auth/
    dashboard/
    devices/
    device_trust/
    notifications/
    onboarding/
    profile/
    recovery/
    settings/
  shared/
    components/
    models/
    widgets/
```

## Device Trust System

### Device Signals

System inakusanya signals tofauti kwa Android na iOS bila kutegemea single permanent identifier.

- Android signals: manufacturer, model, hardware, build/security info, locale/timezone, biometric, emulator/root/debug indicators, install source, n.k.
- iOS signals: model/system/version/vendor_identifier, locale/timezone, biometric, simulator detection, n.k.

### Installation ID

- UUID inatengenezwa mara ya kwanza app ikiwekwa.
- Inahifadhiwa kwenye encrypted secure storage.

### Device Fingerprint

`SHA256` hash ya multi-signal payload:
- model
- OS version
- app version
- screen metrics
- locale
- timezone
- install source

### Enrollment Contract

Login ikifanikiwa, app inatuma:

`POST /device/enroll`

Payload:
```json
{
  "device_signals": {...},
  "device_fingerprint": "sha256...",
  "installation_id": "uuid"
}
```

Response expected:
```json
{
  "trust_level": "TRUSTED|LOW_TRUST|UNVERIFIED|SUSPICIOUS",
  "risk_score": 0,
  "device_status": "active|blocked|review"
}
```

## Recovery baada ya Factory Reset/Reinstall

App ikitambua device mpya au mismatch:

1. PIN verification
2. OTP verification
3. Ownership confirmation
4. Historical device matching

## Security Events zinazofuatiliwa

- `device_registered`
- `device_reinstalled`
- `device_reset_detected`
- `device_mismatch`
- `device_reported_stolen`
- `ownership_verified`

## Design System

Imetekelezwa kupitia reusable tokens/components:

- **Color system**: deep navy + grayscale + success/warning/danger semantics.
- **Typography**: display/headline/title/body/caption/button levels.
- **Spacing**: 4/8/12/16/20/24/32/40/48.
- **Radius**: 8/12/16/24.
- **Reusable components**: buttons, cards, badges, text fields, empty states, loaders.

## API Assumptions

- Auth endpoints zinatoa `access_token` na `refresh_token`.
- `/devices` inarudisha list ya devices pamoja na status na activity metadata.
- `/devices/{id}/report-stolen` inahitaji PIN validation.
- Notification endpoint inarudisha schema:
  - `id`, `title`, `body`, `created_at`, `is_read`.

## Security Limitations (Platform Reality)

- Android/iOS hazitoi permanent immutable device IDs kwa matumizi ya kawaida ya app.
- Baadhi ya identifiers hubadilika baada ya reinstall/reset/update.
- IMEI/hardware identifiers zimewekewa restrictions.

Kwa sababu hiyo Rasimisha inatumia **multi-signal probabilistic trust**, si single static identifier.

## Run

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=https://api.yourdomain.com/v1
```

## Next Production Steps

- Add full remote/local data caching (Hive/Isar).
- Add analytics + tamper signals + jailbreak/root libraries.
- Add comprehensive widget/unit/integration tests.
- Hook push notifications (FCM/APNs) and background handlers.
- Add i18n arb files kwa Swahili + English.
