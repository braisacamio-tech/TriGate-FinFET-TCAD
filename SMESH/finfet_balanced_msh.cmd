
Title "3D FinFET Balanced Mesh"

IOControls {
    EnableSections
    InputFile = "finfet_structure_bnd.tdr"
}

Definitions {

    Constant "Dop.Channel" {
        Species = "BoronActiveConcentration"
        Value = 1e16
    }

    Constant "Dop.Source" {
        Species = "ArsenicActiveConcentration"
        Value = 1e20
    }

    Constant "Dop.Drain" {
        Species = "ArsenicActiveConcentration"
        Value = 1e20
    }

    Refinement "Global" {
        MaxElementSize = (0.010 0.010 0.010)
        MinElementSize = (0.002 0.002 0.002)
    }

    Refinement "Channel" {
        MaxElementSize = (0.005 0.004 0.004)
        MinElementSize = (0.002 0.002 0.002)
    }

    Refinement "GateRegion" {
        MaxElementSize = (0.004 0.003 0.003)
        MinElementSize = (0.0015 0.0015 0.0015)
    }

    Refinement "SiOxInterface" {
        RefineFunction = MaxLenInt(
            Interface("Silicon","SiO2"),
            Value=0.003,
            factor=2
        )
    }
}

Placements {

    Constant "Place.Channel" {
        Reference = "Dop.Channel"
        EvaluateWindow {
            Element = region ["R.Channel"]
        }
    }

    Constant "Place.Source" {
        Reference = "Dop.Source"
        EvaluateWindow {
            Element = region ["R.Source"]
        }
    }

    Constant "Place.Drain" {
        Reference = "Dop.Drain"
        EvaluateWindow {
            Element = region ["R.Drain"]
        }
    }

    Refinement "GlobalPlacement" {
        Reference = "Global"
    }

    Refinement "ChannelPlacement" {
        Reference = "Channel"
        RefineWindow = cuboid [
            (0.030 -0.005 0.000),
            (0.070  0.005 0.040)
        ]
    }

    Refinement "GatePlacement" {
        Reference = "GateRegion"
        RefineWindow = cuboid [
            (0.030 -0.007 -0.002),
            (0.070  0.007  0.042)
        ]
    }

    Refinement "InterfacePlacement" {
        Reference = "SiOxInterface"
        RefineWindow = material ["Silicon"]
    }
}
