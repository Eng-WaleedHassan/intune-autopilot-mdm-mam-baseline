# Defender for Endpoint ASR Rollout Guide

1. Deploy `intune/policies/defender-asr-baseline.json` with all rules in **Audit** mode (`2`) first.
2. Query Microsoft Defender XDR Advanced Hunting after 14 days:

```kql
DeviceEvents
| where ActionType startswith "Asr"
| summarize HitCount = count(), Devices = dcount(DeviceName) by ActionType, InitiatingProcessFileName, FolderPath
| order by HitCount desc
```

3. Add path-scoped exclusions only for signed, verified line-of-business ERP/accounting plugins.
4. Promote clean rules to **Block** (`1`) ring by ring.
