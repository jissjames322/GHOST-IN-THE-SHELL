# Phase 6 — Red-Team Operations

**Status:** Planned. Kali Linux currently runs on the Windows host using VirtualBox; a safe route into the lab has not been established.

## Objectives
- Validate lab network boundaries before testing.
- Establish a controlled Kali-to-lab connection.
- Perform scoped discovery and authentication-security tests against designated lab systems only.
- Record commands, target scope, timestamps, results, and defensive telemetry.
- Avoid destructive actions and production network exposure.

## Network prerequisite
Do not bridge Kali directly to a campus or production network. Before connecting Kali, inspect pfSense VM 104 interface assignments, VLAN handling, routing, NAT, and firewall rules. Confirm that only intended lab destinations are reachable.

Add each attack scenario only after its scope, prerequisites, expected telemetry, and cleanup steps are documented.
