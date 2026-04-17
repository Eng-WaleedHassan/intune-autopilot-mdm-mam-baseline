# Windows Autopilot Enterprise Rollout Plan

## Phase 1: Infrastructure Prep (Week 1)
- Verify Entra ID Automatic MDM Enrollment scope (set to targeted Pilot group first, then All).
- Configure Company Branding in Entra ID so users see the corporate logo during OOBE.
- Package core Win32 apps (`.intunewin`): Microsoft 365 Apps, VPN client, Adobe Reader, Chrome/Edge policies.

## Phase 2: Pilot Group (Weeks 2–3)
- Enroll 10 IT and power-user laptops across different hardware models (Dell Latitude, HP EliteBook, Lenovo ThinkPad).
- Measure average ESP completion time (target under 25 minutes on 50 Mbps link).
- Validate BitLocker silent encryption + Entra ID key escrow + Defender onboarding.

## Phase 3: Production Cutover (Week 4+)
- Require hardware vendors to upload 4K hardware hashes directly to the tenant via Partner Center before delivery.
- Retire legacy WDS/MDT image deployment for new purchases.
