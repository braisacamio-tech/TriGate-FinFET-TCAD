
; ============================================================
; 3D N-CHANNEL FINFET
; Sentaurus Structure Editor T-2022.03-SP2
; Units: micrometres
; ============================================================

(sde:clear)
(sdegeo:set-auto-region-naming OFF)

; 1. DEVICE PARAMETERS

(define Ls 0.030)
(define Lg 0.040)
(define Ld 0.030)

(define Wfin 0.010)
(define Hfin 0.040)
(define Tox 0.002)
(define Tgate 0.020)

(define x0 0.000)
(define x1 Ls)
(define x2 (+ Ls Lg))
(define x3 (+ Ls Lg Ld))

(define y0 (/ Wfin -2.0))
(define y1 (/ Wfin 2.0))

(define yox0 (- y0 Tox))
(define yox1 (+ y1 Tox))

(define ygate0 (- yox0 Tgate))
(define ygate1 (+ yox1 Tgate))

(define ztop Hfin)
(define zox (+ Hfin Tox))
(define zgate (+ zox Tgate))

; 2. BOOLEAN SETTINGS

(sdegeo:set-default-boolean "ABA")

; 3. SILICON REGIONS

(sdegeo:create-cuboid
  (position x0 y0 0.0)
  (position x1 y1 Hfin)
  "Silicon" "R.Source")

(sdegeo:create-cuboid
  (position x1 y0 0.0)
  (position x2 y1 Hfin)
  "Silicon" "R.Channel")

(sdegeo:create-cuboid
  (position x2 y0 0.0)
  (position x3 y1 Hfin)
  "Silicon" "R.Drain")

; 4. GATE OXIDE

(sdegeo:create-cuboid
  (position x1 yox0 0.0)
  (position x2 y0 Hfin)
  "SiO2" "R.OxideLeft")

(sdegeo:create-cuboid
  (position x1 y1 0.0)
  (position x2 yox1 Hfin)
  "SiO2" "R.OxideRight")

(sdegeo:create-cuboid
  (position x1 y0 Hfin)
  (position x2 y1 zox)
  "SiO2" "R.OxideTop")

; 5. POLYSILICON GATE

(sdegeo:create-cuboid
  (position x1 ygate0 0.0)
  (position x2 yox0 zox)
  "PolySilicon" "R.GateLeft")

(sdegeo:create-cuboid
  (position x1 yox1 0.0)
  (position x2 ygate1 zox)
  "PolySilicon" "R.GateRight")

(sdegeo:create-cuboid
  (position x1 ygate0 zox)
  (position x2 ygate1 zgate)
  "PolySilicon" "R.GateTop")

; 6. DOPING
; Channel doping definition confirmed

(sdedr:define-constant-profile
  "Dop.Channel"
  "BoronActiveConcentration"
  1e16)

; Reconstructed source and drain doping definitions

(sdedr:define-constant-profile
  "Dop.Source"
  "ArsenicActiveConcentration"
  1e20)

(sdedr:define-constant-profile
  "Dop.Drain"
  "ArsenicActiveConcentration"
  1e20)

; Reconstructed doping placements

(sdedr:define-constant-profile-region
  "Place.Channel"
  "Dop.Channel"
  "R.Channel")

(sdedr:define-constant-profile-region
  "Place.Source"
  "Dop.Source"
  "R.Source")

(sdedr:define-constant-profile-region
  "Place.Drain"
  "Dop.Drain"
  "R.Drain")

; 7. CONTACTS
; Reconstructed section: original contact syntax not recovered

; Contact definitions must be added and verified
; against the original SDE contact configuration.
