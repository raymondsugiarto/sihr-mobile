# Data safety answers (draft: verify against the final backend and your privacy policy)

Data is encrypted in transit (HTTPS). Users can request deletion through their employer (HR);
state your real deletion process in the form.

| Data type | Collected | Shared | Purpose | Optional |
|---|---|---|---|---|
| Precise location | Yes, only at clock in/out | No | App functionality (attendance verification) | No (needed to clock) |
| Name, email, phone, address | Yes | No (visible to the employer's HR) | App functionality, account management | Phone/address optional |
| Emergency contact (name, phone) | Displayed from the employer's records | No | App functionality | n/a |
| Photos / files | Only when the user attaches a document to a leave request | No | App functionality | Yes |
| Device or other IDs | Yes (random per-install ID for optional device binding) | No | Security, fraud prevention | No |
| App activity (clock, leave, overtime requests) | Yes | No | App functionality | No |
| Crash logs / diagnostics | No (not wired yet; update if Crashlytics is added) | - | - | - |

Not collected: financial info, health, contacts, SMS, calendar, advertising ID, browsing history.
Location is foreground only; there is no background location.
