# 2D Mesh Network-on-Chip (NoC) Router Physical Design (SkyWater 130nm)

[![Process](https://img.shields.io/badge/Process-SkyWater%20130nm%20(sky130)-blue)](https://github.com/google/skywater-pdk)
[![Layout Signoff](https://img.shields.io/badge/Geometric%20DRC-0%20Violations-brightgreen)](reports/drc_report.txt)
[![Frequency](https://img.shields.io/badge/Target%20Clock-100%20MHz%20Budget-emerald)](reports/)
[![License](https://img.shields.io/badge/License-MIT-lightgrey)](LICENSE)

A procedural ASIC Physical Design implementation of a 5-port 2D Mesh Network-on-Chip (NoC) Router targeted for the SkyWater 130nm (`sky130_fd_sc_hd`) layer stack, verified with an automated Python O(N log N) sweep-line geometric DRC engine.

Designed and implemented by **Ly Tuan Nghi ([@lytuannghi](https://github.com/lytuannghi))**.

---

## Technical Specifications

- **Silicon Area:** 380.00 um x 380.00 um (Total Die Area: 0.1444 mm²).
- **Extracted GDSII Structures:** 6 functional macro regions (`L64`), 5,152 active diffusion and polysilicon gate shapes (`L65`/`L66`), 424 Metal 2 tracks (`L70`), 34 VIA3 crossbar bridges (`L73`), and 10 external port regions (`L108`).
- **Switch Architecture:** Central 5-port crossbar core surrounded by symmetrical North, South, East, West, and Local PE buffer regions.
- **Routing Strategy:** Non-overlapping Metal 1/2 local and inter-buffer tracks, Metal 3 horizontal buses, Metal 4 vertical trunks + split H-tree clock arms (routed cleanly around crossbar switches), and Metal 5 power rails.

---

## Physical Verification Summary

| Verification Stage | Method / Tool | Result |
| :--- | :--- | :---: |
| **Geometric DRC** | `scripts/verify_gds_drc.py` (Sweep-line width, spacing, overlap, OOB) | **PASSED (0 Violations)** |
| **Structural Extraction** | Extracted GDSII macro/gate/pin audit (`reports/lvs_report.txt`) | **5,152 gates / 6 macros matched** |
| **Congestion Analysis** | Channel pitch & track allocation check (`reports/congestion_report.txt`) | **Reference Clean (0 Short Tracks)** |

---

## File Structure

```
layout-noc-router/
├── gds/
│   └── noc_router.gds             # Physical GDSII layout stream (1.06 MB, 0 DRC violations)
├── reports/
│   ├── drc_report.txt             # Verified Python sweep-line geometric DRC report
│   ├── lvs_report.txt             # Structural GDSII macro & device inventory report
│   └── congestion_report.txt      # Reference track density analysis report
├── scripts/
│   ├── build_layout_noc_router.py # Procedural layout generator + automatic DRC check
│   └── verify_gds_drc.py          # Standalone binary GDSII sweep-line DRC engine
└── README.md
```

---

---

<!-- ASIC-COLLATERAL-START -->
## Schematics, Physical Layout & Full-Flow Collateral

[![ASIC CI](https://github.com/lytuannghi/layout-noc-router/actions/workflows/asic_ci.yml/badge.svg)](https://github.com/lytuannghi/layout-noc-router/actions/workflows/asic_ci.yml)

### Full-Flow Engineering Scorecard

| Domain | Verified Artifact | Measured Metric / Verdict |
| :--- | :--- | :--- |
| **Verilog-2005 RTL & Lint** | `rtl/` & [`syn/analyze_rtl.py`](syn/analyze_rtl.py) | **1 modules / 69 LOC** (0 `-Wall` warnings) |
| **Hierarchical Schematic & SPICE** | [`schematic/noc_router_top_schematic.svg`](schematic/noc_router_top_schematic.svg) & [`schematic/spice/noc_router_top.spice`](schematic/spice/noc_router_top.spice) | **SVG + Draw.io + `.SUBCKT` Netlist** (`22` I/O pins) |
| **Physical GDSII & LEF/DEF** | [`gds/noc_router.gds`](gds/noc_router.gds) & [`lef/noc_router_top.lef`](lef/noc_router_top.lef) | **`380.00 um x 380.00 um`** (16,562 polygons, 28 `TEXT` labels) |
| **Geometric DRC Signoff** | `verify_gds_drc.py` | **PASSED (0 Violations)** across Sky130 layers |
| **Schematic-vs-Layout LVS Audit** | `verify_lvs.py` | **PASSED (`22 / 22 (100.0%)` pin match)** |
| **One-Command Regression** | [`scripts/run_full_flow.py`](scripts/run_full_flow.py) | Automated CI via [`.github/workflows/asic_ci.yml`](.github/workflows/asic_ci.yml) |

### Architecture Schematic (Auto-Extracted from RTL)

![noc_router_top Architecture Schematic](schematic/noc_router_top_schematic.svg)

### Circuit / Cell Schematic Detail

![CMOS Cell Schematic](schematic/noc_crossbar_cmos.svg)

### SkyWater 130nm Physical Layout Preview (Rendered from GDSII)

![noc_router_top Sky130 GDSII Layout](preview/noc_router_layout.png)

### Full-Flow Local Reproduction

```bash
python scripts/run_full_flow.py
```
<!-- ASIC-COLLATERAL-END -->

---

## Layout Regeneration & Verification

```bash
python scripts/build_layout_noc_router.py
python scripts/verify_gds_drc.py gds/noc_router.gds --top noc_router_top
klayout gds/noc_router.gds
```