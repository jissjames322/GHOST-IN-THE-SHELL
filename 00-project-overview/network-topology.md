# Network Topology

## Lab address plan

| VLAN | Label | Subnet | Intended use |
|---:|---|---|---|
| 10 | ECORP | 10.0.1.0/24 | Active Directory and Windows client |
| 20 | ALLSAFE | 10.0.2.0/24 | SOC network |
| 30 | ATTACKLAN | 10.0.3.0/24 | Reserved controlled red-team network |

## Known lab addresses

| System | Address | Notes |
|---|---|---|
| FW-JISS | 10.0.1.1 | Intended ECORP gateway |
| DC-JISS | 10.0.1.5/24 | No default gateway during initial AD setup |
| CLIENT-JISS | 10.0.1.10/24 | DNS points to DC-JISS; no gateway during initial setup |
| SOC-JISS | TBD | Planned on VLAN 20 |
| Kali | TBD | Host VirtualBox VM; not connected to lab yet |

## Proxmox networking
- vmbr0 is the existing physical-facing bridge. Upstream details are intentionally omitted.
- ov1 is the existing internal Open vSwitch bridge for lab VLANs.
- VM 102 and VM 103 use ov1 with VLAN tag 10.
- Existing pfSense VM 104 has WAN and lab VLAN interfaces.

## Security caveat
This is the intended logical design, not proof of isolation. Before connecting Kali or enabling routing, inspect pfSense interface assignments, VLAN handling, firewall rules, NAT, and routes. Validate reachability with controlled tests. A VLAN tag alone does not guarantee security isolation.
