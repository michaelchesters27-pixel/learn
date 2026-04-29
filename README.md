# XAUUSD Liquidity Sweep Learning Scanner

This is a separate **learning-mode** version of the XAUUSD Liquidity Sweep scanner.

It is designed to run independently from any live scanner and to learn from its own strategy outcomes.

## What it does

- Reads XAUUSD candle data from your **Gold Market Data Hub**.
- Does **not** call Twelve Data directly.
- Runs the Liquidity Sweep strategy logic.
- Logs every scanner state and every trade idea.
- Tracks pending, triggered, win, loss, and expired outcomes.
- Records setup snapshots, market snapshots, and runtime settings at the time of the idea.
- Tests virtual RR outcomes at 1.1R, 1.2R, 1.5R, 2R, and 2.5R.
- Produces early learning suggestions without changing strategy settings automatically.

## Netlify environment variables

Add these variables to the new learning scanner Netlify project:

```text
SUPABASE_URL
SUPABASE_SERVICE_ROLE_KEY
GOLD_DATA_HUB_URL
APP_TIMEZONE
```

Use:

```text
APP_TIMEZONE = Europe/London
GOLD_DATA_HUB_URL = https://golddatahub.netlify.app
```

Use the base Supabase URL only:

```text
https://your-project.supabase.co
```

Do not include `/rest/v1/`.

## Supabase setup

Create a new Supabase project for this learning scanner and run:

```text
supabase/sql/schema.sql
```

This creates the scanner tables and the learning tables:

- `learning_scan_journal`
- `learning_trade_journal`
- `learning_insights`

## Test links after deploy

```text
https://YOUR-SITE.netlify.app/api/state
https://YOUR-SITE.netlify.app/api/manual-scan?force=1
https://YOUR-SITE.netlify.app/api/settings
```

## Important

This scanner is for learning and audit. It should not be treated as a live trade instruction screen.
