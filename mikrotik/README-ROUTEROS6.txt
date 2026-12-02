CORELYNK / MIKROTIK RB941 / ROUTEROS 6.49.18
Do not paste a generic reset script over your existing router configuration.
First run:
  /system backup save name=before-corelynk
  /export file=before-corelynk
Identify the WAN interface, customer bridge, existing Hotspot server/profile and LAN subnet.
The Vercel API is polled by the router over HTTPS. Confirm DNS, certificate trust and TCP/443
connectivity from the router before enabling any scheduler. The example below must be tested
interactively on your exact 6.49.18 device before use.
Hotspot users are provisioned with limit-uptime, which is accumulated connected time, not
calendar expiry after first login. For true elapsed-time expiry, add a separate expiry job.
