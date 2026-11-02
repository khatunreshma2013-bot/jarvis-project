# MARK LVI Auto Life add-on

This source add-on is connected to the PC launcher. On launch, it starts a
synthetic paper journal and stops its worker when the process exits.

- `core/auto_trading_24x7.py` writes synthetic demo entries to
  `core/memory/auto_trades.json` every ten seconds. Prices and P/L are fabricated;
  there is no market feed, brokerage connection, or live order path.
- `core/family_client_intelligence.py` accepts a caller name and transcript,
  returns suggested reply/message text, and creates a local website starter
  draft from `templates/CLIENT_WEBSITE.html`. It does not access a phone or send
  messages. The price and timeline in the response are estimates for review.
- `core/auto_life_core.py` groups the above interfaces.
- `core/agents/catalog.py` loads the 86 inert generated agent stubs. The
  existing `core/brain_team.py` is the head router for its 88 specialist roles;
  the stubs do not independently perform work.

On Windows, run `run_windows.bat` or launch directly with
`.venv\Scripts\python.exe main.py` from this folder.

This is a PC source bundle, not an Android app or Play Store upload package.
Google Play submissions require a signed Android App Bundle and subscription
entitlements need server-side purchase verification. Provider API credentials
must stay on a protected backend, not inside an Android package.
