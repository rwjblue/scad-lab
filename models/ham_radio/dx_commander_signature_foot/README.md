# DX Commander Signature 12.4 mast foot

![Two-flat foot aligned with the cap, seated in cutaway, and the 1-1/2 in PVC heel option](assembly.jpg)

Open [the model](dx_commander_signature_foot.scad) in OpenSCAD 2021.01 or later.
Choose `part` in the Customizer, render with F6 and export one STL at a time.
Dimensions are in millimeters. The stock screw cap stays on with its rubber bung removed.

| Part | Default geometry | Use |
| --- | --- | --- |
| `foot` | 78 × 40 mm base, 36 mm flat thickness, 8 mm transverse passage | Support-free one-piece prototype |
| `cap_fit` | 42 mm insertion, 72 mm flange | Check the cap lip and shoulder first |
| `taper_check` | 200 mm insertion, 72 mm flange | Check the full bore before reprinting |
| `pvc_heel` | 78 × 40 mm base, 48.76 mm socket, 36 mm center drain | Rounded heel for 1-1/2 in Sch 40 PVC |

## Fit sequence

1. Measure the outside OD of the bottom mast section just above the cap and
   200 mm higher to confirm the real taper before tuning `taper_drop` (the
   default 4 mm drop is intentionally conservative so an unmeasured test print
   still slides in).
2. Print `cap_fit` flange down at 100% scale if you want a quick mouth check
   first. With the bare mast supported horizontally, check that no nested
   section blocks the opening. Fit the radial plate and tighten the factory cap
   normally.
3. Slide the part in by hand. Check for even seating against the cap and easy
   removal. Stop at any resistance. If the shoulder hangs up, check the lip and
   root radius before changing shaft clearance.
4. For `foot`, orient the two flat sides left/right so the rounded 78 mm heel
   rolls on the ground and the tether exits clear of the sole. Thread a short
   bridle loop through both sides of the transverse bore to a single ground
   stake so tension pulls straight without twisting. Remove the foot before
   retracting the mast.
5. For `pvc_heel`, cut a ~250 mm (10 in) length of standard US 1-1/2 in Sch 40
   PVC (48.26 mm OD), seat it fully in the socket, and use the 8 mm transverse
   passage as a drill guide so the tether locks through both the heel and pipe.

## Adjustments

The measured tube mouth is 50.6 mm, the cap opening 54.8 mm and the cap OD
67.04 mm. The shaft starts at the smaller opening minus `clearance`
(diametral), giving 49 mm. The conservative 4 mm drop gives a 45 mm tip before
the chamfer. Both gauges stay full round and follow the same nominal taper. The
cap depth and plate thickness do not set the insertion length, which starts at
the outer cap face.

`foot` slices two parallel flats (`flat_thickness = 36 mm`) and defaults to 45
degrees on the bed with the tether bore vertical. It sits flat nose-to-tail
(`208.9 × 208.9 × 36 mm` on a P2S) with no supports needed, and the flats leave
open drain and air-escape channels along both sides of the bore. Set
`flat_thickness = 0` to restore a full cylinder, or use `upright` for inspecting
the interface. `cap_fit`, `taper_check`, and `pvc_heel` always print upright
with no supports.

Recommended slicer settings for `foot` and `pvc_heel`: PETG or ASA, 0.20 mm
layers, 5–6 walls, 20–25% gyroid infill, no supports.

```sh
for part in foot cap_fit taper_check pvc_heel; do
  openscad --hardwarnings -D "part=\"$part\"" -o "$part.stl" dx_commander_signature_foot.scad
done
```

**Bench use only.** The flange limits inward travel. There is no positive
retention against withdrawal on `foot`. The gauges, foot, and PVC heel have no
lift or restraint rating. Mechanical strength, cold performance, creep and
actual fit remain untested. The [manufacturer's
insert procedure, page 7](https://dxcommander.com/wp-content/uploads/2024-Unified-DX-COMMANDER-User-Guide131.pdf#page=7)
describes a loose rod and does not validate these printed parts.
