# Android companion: permission plan

There is no Android project in this workspace yet. This plan is the starting
point for a companion app; it is not a Play Store submission or a permissions
declaration for an implemented app.

## Request only when the related feature is used

| Feature | Access to consider | Safer default |
|---|---|---|
| Connect to the user's PC dashboard / AI backend | `INTERNET`, `ACCESS_NETWORK_STATE` | Connect only after the user enters or scans the PC endpoint and confirms pairing. Keep provider API keys on a protected backend. |
| Voice input | `RECORD_AUDIO` | Ask when the user starts voice input; explain whether audio leaves the device. |
| Alerts | `POST_NOTIFICATIONS` | Ask when the user enables alerts. Make the service easy to stop. |
| Choose a contact | No broad contacts permission by default | Use Android's contact picker for a user-selected contact. |
| Choose or capture a photo | No broad gallery permission by default | Use Android Photo Picker or a user-initiated camera intent. |
| Save a generated website | No broad storage permission | Save inside app storage or use the Storage Access Framework to ask where. |
| Subscription purchase | Google Play Billing Library | Verify purchase tokens on a protected backend before granting access. |

## Do not request for the current feature set

- `READ_SMS`, `SEND_SMS`, `RECEIVE_SMS`, `READ_CALL_LOG`, or `ANSWER_PHONE_CALLS`:
  the app is not an approved default phone, SMS, or assistant handler, and it
  has no implemented call or messaging service. Google Play restricts these
  permissions to qualifying default-handler use cases and review.
- `WRITE_CONTACTS`, `MANAGE_EXTERNAL_STORAGE`, `SYSTEM_ALERT_WINDOW`, or broad
  location access: no implemented feature needs them.
- `CALL_PHONE`: it initiates outgoing calls; it does not answer an incoming call.
- A phone-call foreground service: the project has no Telecom integration or
  real call service. A placeholder service declaration cannot provide that.

Android runtime prompts should appear in context after the user chooses the
feature that needs the permission, with a clear explanation and a usable path
when permission is declined. Never request the entire permission set on launch.

## Release gates

Before creating an Android app bundle, implement the actual Android features,
choose a stable package ID, add a privacy policy and Play Console disclosures,
verify subscriptions on a backend, and test every permission flow. A permission
list by itself does not implement the feature or make an app Play Store ready.
