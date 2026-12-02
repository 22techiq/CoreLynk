# Deployment
## Google Sheets
Create a spreadsheet and a service account with Sheets API enabled. Share the spreadsheet with the service-account email as Editor. Copy the sheet ID from the URL.

## Vercel
Deploy this repository as Other. Set the output directory to `public` if prompted. Add all `.env.example` variables. Use unique long random strings for the admin token, router token and webhook challenge. Never put these secrets in browser JavaScript. Redeploy after changing environment variables.

## Packages
After the first visit to `/api/packages`, open the sheet and populate the Packages tab. Example package: `DAY1 | 1 Day | 50 | KES | 86400 | default | TRUE`. Set your actual prices/durations.

## IntaSend
Start with test keys. Configure webhook URL `/api/webhook`, event `collection_event`, and the matching challenge. Verify request payload, response fields, status endpoint and webhook challenge mechanism against current official IntaSend documentation before production. Test successful, failed, cancelled, delayed and duplicate events.

## Router
Back up and export first. Check WAN/LAN/bridge/Hotspot profile. Ensure outbound HTTPS works and test `fetch`/JSON parsing manually. The supplied RouterOS 6 script is illustrative only. Do not enable it as a scheduler until you have verified its syntax and behavior on the actual RB941.

## Important
`limit-uptime` is connected-time allowance, not 24-hour wall-clock expiry. Google Sheets is not an atomic database; use a transactional datastore/locking mechanism for high concurrency. After payment, the portal displays credentials; the user still needs to enter them on the MikroTik captive login page unless you integrate the portal into the router's Hotspot files and configure walled-garden access.
