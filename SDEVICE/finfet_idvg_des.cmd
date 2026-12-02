
File {
    Grid    = "../finfet_balanced3_msh.tdr"
    Plot    = "finfet_idvg_des.tdr"
    Current = "finfet_idvg_des.plt"
    Output  = "finfet_idvg_des.log"
}

Electrode {
    { Name="source" Voltage=0.0 }
    { Name="drain"  Voltage=0.0 }
    { Name="gate"   Voltage=0.0 }
}

Physics {
    Fermi
    Mobility(
        DopingDep
        HighFieldSaturation
        Enormal
    )
    EffectiveIntrinsicDensity(OldSlotboom)
}

Plot {
    eDensity
    hDensity
    Potential
    ElectricField
    eCurrent
    hCurrent
    Doping
    DonorConcentration
    AcceptorConcentration
}

Math {
    Extrapolate
    RelErrControl
    Digits=5
    Iterations=20
}

Solve {
    Coupled {
        Poisson
    }

    Coupled {
        Poisson Electron Hole
    }

    Quasistationary(
        InitialStep=0.01
        Increment=1.4
        MinStep=1e-5
        MaxStep=0.01
        Goal { Name="drain" Voltage=0.05 }
    ) {
        Coupled {
            Poisson Electron Hole
        }
    }

    Quasistationary(
        InitialStep=0.01
        Increment=1.4
        MinStep=1e-5
        MaxStep=0.02
        Goal { Name="gate" Voltage=0.8 }
    ) {
        Coupled {
            Poisson Electron Hole
        }
    }
}
