# CoreLynk Hotspot source
Vercel serverless + Google Sheets + IntaSend + MikroTik RouterOS 6.49.18 example.

## Setup
1. Create a Google Sheet. Create a Google Cloud service account, enable Google Sheets API, and share the sheet with its `client_email` as Editor.
2. Import this project to GitHub and deploy it to Vercel. Add all values from `.env.example` in Vercel Project Settings → Environment Variables.
3. Deploy, then visit `/api/packages` once to initialize the tabs.
4. In `Packages`, add columns: package_id, name, amount, currency, duration_seconds, profile, active.
   Example row: DAY1 | 1 Day | 50 | KES | 86400 | default | TRUE
5. Configure IntaSend webhook to `https://YOUR-DOMAIN/api/webhook`, event `collection_event`, challenge matching `INTASEND_WEBHOOK_CHALLENGE`.
6. Test with IntaSend test credentials first. Check the current official IntaSend API docs and webhook schema before live deployment.
7. Review the router notes and adapt the agent to the actual RB941 interface/profile setup.

## Endpoints
GET /api/packages
POST /api/order {phone, packageId}
POST /api/order-status {orderId}
POST /api/webhook
GET /api/router/poll (Bearer ROUTER_TOKEN)
POST /api/router/ack (Bearer ROUTER_TOKEN)
POST /api/voucher/redeem {code, phone}
GET /api/admin/summary (Bearer ADMIN_TOKEN)
POST /api/admin/vouchers (Bearer ADMIN_TOKEN) {packageId,count}

## Limitations before production
This is a starter implementation, not a certified production billing platform. Google Sheets read/modify/write is not transactional: concurrent voucher redemption can race, and queued jobs may be returned repeatedly until acknowledged. Add atomic locking/transactional storage, rate limiting, audit trail, reconciliation and robust router job leasing before scaling. Confirm IntaSend endpoint/payload/webhook fields against current provider documentation. RouterOS script is an example and needs manual testing. Captive portal frontend must be integrated into the router's Hotspot files/walled garden for a seamless login experience.
