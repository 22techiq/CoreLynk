# EXAMPLE ONLY. Replace URL/token; test manually before scheduler use.
:global apiBase "https://YOUR-VERCEL-DOMAIN"
:global routerToken "YOUR_ROUTER_TOKEN"
:local response [/tool fetch url=("$apiBase/api/router/poll") http-method=get http-header-field=("Authorization: Bearer ".$routerToken) output=user as-value]
:local body ($response->"data")
:local parsed [:deserialize from=json value=$body]
:foreach job in=($parsed->"jobs") do={
  :local uname ($job->"username"); :local pass ($job->"password")
  :local prof ($job->"profile"); :local lim ($job->"limitUptime"); :local jid ($job->"jobId")
  :local state "DONE"
  :do { :if ([:len [/ip hotspot user find where name=$uname]]=0) do={ /ip hotspot user add name=$uname password=$pass profile=$prof limit-uptime=$lim comment=("CoreLynk ".$jid) } } on-error={ :set state "ERROR" }
  :local data ("{\"jobId\":\"".$jid."\",\"status\":\"".$state."\"}")
  /tool fetch url=("$apiBase/api/router/ack") http-method=post http-header-field=("Authorization: Bearer ".$routerToken.",Content-Type: application/json") http-data=$data output=none
}
