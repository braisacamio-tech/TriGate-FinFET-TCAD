File {
    Grid    = "../finfet_balanced3_msh.tdr"
    Plot    = "finfet_fullgate_des.tdr"
    Current = "finfet_fullgate_des.plt"
    Output  = "finfet_fullgate_des.log"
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
}


