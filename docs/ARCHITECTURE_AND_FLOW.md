# Architecture & Physical Design Collateral: `layout-noc-router`

- **Top Module:** `noc_router_top`
- **Process Target:** SkyWater 130nm (`sky130_fd_sc_hd` / `sky130_fd_pr`, 1P5M)
- **RTL Scope:** 1 modules, 69 non-comment Verilog-2005 lines, 22 top-level ports
- **Die Dimensions:** `380.00 um x 380.00 um` (16,562 polygons, 28 GDSII labels)
- **Verification Status:** `iverilog -Wall -g2005` (0 warnings, self-checking TB PASS)
- **Physical Verification:** `0` geometric DRC violations | Structural LVS Pin Match: `22 / 22 (100.0%)`

## Generated Artifacts

| Layer | Artifact Path | Purpose |
| :--- | :--- | :--- |
| Top RTL Schematic | [`schematic/noc_router_top_schematic.svg`](../schematic/noc_router_top_schematic.svg) | Vector block & bus schematic parsed from Verilog RTL |
| Editable Diagram | [`schematic/noc_router_top_schematic.drawio`](../schematic/noc_router_top_schematic.drawio) | Diagrams.net / Draw.io editable architecture XML |
| SPICE / CDL Netlist | [`schematic/spice/noc_router_top.spice`](../schematic/spice/noc_router_top.spice) | Structural Sky130 `.SUBCKT` hierarchy netlist |
| Physical GDSII Stream | [`gds/noc_router.gds`](../gds/noc_router.gds) | SkyWater 130nm layer stack + `TEXT` pin & macro labels |
| Layout Preview PNG | [`preview/noc_router_layout.png`](../preview/noc_router_layout.png) | Multi-layer GDSII silicon floorplan render |
| LEF / DEF Abstracts | [`lef/noc_router_top.lef`](../lef/noc_router_top.lef), [`def/noc_router_top.def`](../def/noc_router_top.def) | LEF 5.8 macro abstract & DEF 5.8 floorplan |

## RTL Module Breakdown

| Module | Source File | LOC | Submodules Instantiated |
| :--- | :--- | ---: | :--- |
| `noc_router_top` | `rtl/noc_router_top.v` | 41 | Leaf module |

## Sign-Off Boundaries
- RTL compilation uses `iverilog -Wall -g2005` with self-checking verification testbenches.
- Geometric DRC and Structural LVS validate polygon rules, pin label alignment, macro partitions, and PDN ring separation.
- Foundry sign-off STA (post-route SPEF) and transistor-level extraction require external OpenSTA / Magic / Netgen with Sky130 PDK decks.
