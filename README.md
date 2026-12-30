# scad-lab

A grab bag of my OpenSCAD designs: brackets, spacers, ham radio widgets,
battery trays, and whatever else I need to print.

## Layout

- `lib/` – shared OpenSCAD modules (fillets, fasteners, helpers)
- `models/` – individual models, each in its own folder
- `scripts/` – helper scripts (batch rendering, etc.)

## Usage

Open any `.scad` file in `models/` with OpenSCAD, tweak the parameters at
the top, then:

1. Render (F6) in OpenSCAD  
2. Export as STL  
3. Slice in Bambu Studio (or your slicer of choice)  
4. Print

You can also use the `openscad` CLI and the scripts in `scripts/` to
batch-generate STLs if desired.

## Models in this repo

- `models/ham_radio/dipole_link/` - compact labeled linked-dipole insulators
  with zip-tie retention, custom pairs, and ready-to-print band sets
  ([print and assembly guide](models/ham_radio/dipole_link/README.md))
- `models/ham_radio/nesting_dipole/` - left/right winders joined at both spine posts,
  with separate coils and a compact crosswise center with inline rear-strap slots
  ([print and fit guide](models/ham_radio/nesting_dipole/README.md))
- `models/ham_radio/modular_dipole/` - BNC dipole center and two removable
  winders that clip together for packing; adjustable wing size and standoff
  ([print guide](models/ham_radio/modular_dipole/README.md),
  [one-page flyer](models/ham_radio/modular_dipole/marketing/README.md))
- `models/ham_radio/dipole_winder/` - mirrored K6ARK winder with a compact
  BNC shelf, direct-solder dipole connections, and printable STL
  ([Printables](https://www.printables.com/model/1838087-bnc-dipole-center-on-winder))
- `models/ham_radio/toroid_dipole_winder/` - open-mount variant with a
  heatshrunk mix 31 bifilar 1:1 current balun, printable carrier and
  [winding/build notes](models/ham_radio/toroid_dipole_winder/README.md)
- `models/ham_radio/balun_dipole_center/` - preset and build guide for the shared dipole center with a
  zip-tied mix 31 bifilar 1:1 current balun, retained BNC/ring-terminal hardware,
  and [prototype print and qualification guide](models/ham_radio/balun_dipole_center/README.md)
- `models/ham_radio/dipole_center/` - shared coax-fed dipole center with independent
  balun-mount and packing-strap flags, a downward
  BNC shelf, M3 wire terminals, and internal root reinforcement
  ([Printables](https://www.printables.com/model/1838086-bnc-dipole-center))
- `models/ham_radio/dx_commander_element_label/` - element label tags
- `models/ham_radio/dx_commander_signature_foot/` - Signature 12.4 mast fit gauges and two
  parametric foot prototypes ([fit guide](models/ham_radio/dx_commander_signature_foot/README.md))
- `models/ham_radio/dx_commander_hitch_base_puck/` - soft bottom puck for
  protecting a DX Commander Expedition mast base in a hitch-mounted holder
- `models/ham_radio/dx_commander_hitch_sleeve/` - sleeve adapter for a
  DX Commander Expedition mast in a hitch-mounted flag pole holder
- `models/ham_radio/ft140_current_balun_holder/` - lightweight radio-end
  FT-140 toroid enclosure with dual right-angle BNCs and opposing M5 terminals
- `models/ham_radio/lightweight_balanced_feedline/` - parameterized snap-on
  feedline spacers plus continuous-wire and terminalized doublet centers
  ([centers on Printables](https://www.printables.com/model/1838095-doublet-center),
  [spacers on Printables](https://www.printables.com/model/1838096-doublet-feedline-spacers))
- `models/ham_radio/n0sa_rlp_v3_guard/` - one-piece magnetic nose guard for the N0SA RLP V3 CW paddle, with a ready-to-print STL and adjustable OpenSCAD source
  ([print and fit guide](models/ham_radio/n0sa_rlp_v3_guard/README.md))
- `models/ham_radio/spooltenna_bnc_cap/` - BNC connector protector for
  the KO4HUI Spooltenna (Ultra v1.5/v1.6 + V1.3)
- `models/ham_radio/vertical_dipole_spacer/` - 6 m vertical dipole center
- `models/luggage_tag/` - customizable QR luggage tag
- `models/mechanical/spacer_m3/` - configurable M3 spacer
