# 3D Tri-Gate n-FinFET TCAD Simulation

A 3D tri-gate n-channel FinFET structure was developed and electrically simulated using Synopsys Sentaurus TCAD.

> **Project status:** The full-gate structure completed zero-bias initialization, a drain-bias ramp to 0.05 V, and a gate-voltage sweep from 0 V to 0.8 V at a fixed drain voltage of 0.05 V.

## Device geometry

| Parameter | Value |
|---|---:|
| Architecture | 3D tri-gate n-channel FinFET |
| Gate length | 40 nm |
| Fin width | 10 nm |
| Fin height | 40 nm |
| Gate oxide thickness | 2 nm |
| Gate material thickness | 20 nm |
| Channel doping | Boron, 1 × 10^16 cm^-3 |
| Source/drain doping | Arsenic, 1 × 10^20 cm^-3 |

## Tools

- Synopsys Sentaurus Structure Editor (SDE)
- Synopsys Sentaurus Mesh (SMesh)
- Synopsys Sentaurus Device (SDevice)
- Synopsys Sentaurus Visual (SVisual)

## Workflow

1. Create the 3D silicon source, channel, and drain regions.
2. Create the gate oxide and tri-gate electrode regions.
3. Define channel and source/drain doping.
4. Generate the 3D tetrahedral mesh.
5. Run zero-bias equilibrium initialization.
6. Ramp drain voltage to 0.05 V.
7. Sweep gate voltage from 0 V to 0.8 V at drain voltage 0.05 V.
8. Plot drain current against gate voltage in Sentaurus Visual.

## Electrical simulation conditions and observed endpoint

| Quantity | Value |
|---|---:|
| Source voltage | 0 V |
| Drain voltage | 0.05 V |
| Gate sweep | 0–0.8 V |
| Drain current at VGS = 0.8 V | 3.721 µA |
| SDevice status | Completed successfully |

The 3.721 µA value is the drain current at the final sweep point (VGS = 0.8 V, VDS = 0.05 V). It should not be treated as a fully extracted or standardized `ION` value until the transfer curve and extraction criterion are documented.

## Repository layout

```text
TriGate-FinFET-TCAD/
├── README.md
├── .gitignore
├── PROJECT_INFO.md
├── SDE/
│   └── (add your SDE .scm source file)
├── SMesh/
│   └── (add your SMesh .cmd source file)
├── SDevice/
│   └── (add your SDevice .cmd source files)
└── Results/
    ├── FinFET_results.txt
    └── FinFET_IdVg.png
```

## Results to add

- `Results/FinFET_IdVg.png`: export the actual Id–Vg curve from SVisual.
- `Results/FinFET_results.txt`: summary of measured simulation results.

## Reproducibility

Add the exact SDE, SMesh, and SDevice command files used to produce the results. Keep generated `.tdr`, `.plt`, and large log files out of Git unless they are small, permitted to share, and necessary for reproducibility.

Synopsys Sentaurus is proprietary software. Do not upload its installation files, license files, license server details, or other restricted material. Share input scripts only if your institution's and Synopsys' licensing terms permit it.

## Future work

- Verify and document the Id–Vg plot.
- Extract threshold voltage using a stated extraction method.
- Extract off-state current at a stated gate voltage.
- Calculate an on/off current ratio only after defining consistent extraction conditions.
- Inspect potential, carrier density, and electric-field distributions.
- Study the effect of fin dimensions and mesh refinement.

## Disclaimer

This is an educational TCAD study. Results depend on the device geometry, mesh, physical models, boundary conditions, and solver settings. The numerical results above are simulation outputs, not measured silicon-device data.
