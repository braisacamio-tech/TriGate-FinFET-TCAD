# PROJECT INFORMATION

## Project Title
**Design and Electrical Characterization of a 3D Tri-Gate FinFET Using Synopsys Sentaurus TCAD**

## 1. Project Overview
This project focuses on the design, simulation, and electrical characterization of a three-dimensional (3D) N-channel Tri-Gate Fin Field-Effect Transistor (FinFET) using Synopsys Sentaurus TCAD.

FinFET technology is an advanced transistor architecture developed to overcome the short-channel effects and leakage problems associated with conventional planar MOSFETs. In a Tri-Gate FinFET, the gate surrounds three sides of the silicon channel, providing improved electrostatic control.

The project involves creating the device structure, generating a 3D mesh, performing electrical simulations, and analysing the device characteristics.

## 2. Project Objectives
- Design a 3D Tri-Gate FinFET structure.
- Define semiconductor regions, gate, and oxide regions.
- Generate a suitable 3D computational mesh.
- Perform electrical device simulations.
- Analyse drain current versus gate voltage (Id–Vg) characteristics.
- Study the electrical behaviour of the device under different bias conditions.

## 3. Software and Tools
- **TCAD Platform:** Synopsys Sentaurus TCAD
- **Structure Editor:** Sentaurus Structure Editor (SDE)
- **Mesh Generator:** Sentaurus Mesh (SMesh)
- **Device Simulator:** Sentaurus Device (SDevice)
- **Visualisation:** Sentaurus Visual (SVisual)
- **Operating System:** Red Hat Enterprise Linux 8

## 4. Device Specifications

| Parameter | Value |
|---|---:|
| Device type | N-channel Tri-Gate FinFET |
| Gate length | 40 nm |
| Fin width | 10 nm |
| Fin height | 40 nm |
| Gate oxide thickness | 2 nm |
| Gate material thickness | 20 nm |
| Channel doping | Boron, 1 × 10¹⁶ cm⁻³ |
| Source/Drain doping | Arsenic, 1 × 10²⁰ cm⁻³ |

## 5. Simulation Methodology

### Step 1: Structure Creation
The 3D FinFET structure is created using Sentaurus Structure Editor. The device includes source, channel, drain, gate, and oxide regions.

### Step 2: Mesh Generation
A 3D computational mesh is generated using Sentaurus Mesh to enable numerical device simulation.

### Step 3: Device Simulation
Electrical simulations are performed using Sentaurus Device under different terminal bias conditions.

### Step 4: Electrical Characterization
The simulated current-voltage data is analysed using Sentaurus Visual. The Id–Vg characteristic is used to study the relationship between gate voltage and drain current.

## 6. Simulation Results

An Id–Vg simulation was performed with:
- Drain voltage (VDS): 0.05 V
- Gate voltage (VGS): 0 to 0.8 V
- Source voltage (VS): 0 V

**Recorded final operating point:**

| Parameter | Value |
|---|---:|
| VGS | 0.8 V |
| VDS | 0.05 V |
| Drain current (ID) | 3.721 µA |

This is the simulated drain current at the final bias point. It is not yet an extracted or independently verified ON-state current.

## 7. Project Directory Structure

```text
TriGate-FinFET-TCAD/
│
├── README.md
├── PROJECT_INFO.md
├── .gitignore
│
├── SDE/
│   └── finfet_structure_restored.scm
│
├── SMesh/
│   └── finfet_balanced3_msh.cmd
│
├── SDevice/
│   ├── finfet_fullgate_des.cmd
│   ├── finfet_lowdrain_des.cmd
│   └── finfet_idvg_des.cmd
│
└── Results/
    └── FinFET_results.txt
```

## 8. Expected Outcomes
- Successful creation of a 3D Tri-Gate FinFET structure.
- Generation of a suitable 3D mesh.
- Electrical simulation under different bias conditions.
- Id–Vg curve generation and analysis.
- Understanding of FinFET device operation and TCAD-based semiconductor device characterization.

## 9. Conclusion
This project demonstrates the design and electrical characterization of a 3D Tri-Gate FinFET using Synopsys Sentaurus TCAD. It provides practical exposure to semiconductor device modelling, 3D meshing, numerical device simulation, and current-voltage characterization.

## Disclaimer

This project is intended for educational and academic purposes only. Simulation results are based on the defined device structure, doping profiles, physical models, and bias conditions used in Sentaurus TCAD. The reported values are simulation-specific and may differ from experimental or fabricated device characteristics.

**Project Category:** Semiconductor Device Modelling and TCAD Simulation  
**Technology:** FinFET  
**Simulation Type:** 3D Device-Level Simulation
