# DX Commander Signature 12.4 mast foot

![Printed foot aligned with the cap, seated in cutaway, and on its own](assembly.jpg)

Open [the model](dx_commander_signature_foot.scad) in OpenSCAD 2021.01 or later.
Choose `part` in the Customizer, render with F6 and export one STL at a time.
Dimensions are in millimeters. The stock screw cap stays on with its rubber bung removed.

| Part | Default geometry | Use |
| --- | --- | --- |
| `cap_fit` | 42 mm insertion, 72 mm flange | Check the cap lip and shoulder first |
| `taper_check` | 200 mm insertion, 72 mm flange | Check the full bore before printing a foot |
| `foot` | 78 × 40 mm base, 8 mm transverse passage | One-piece bench prototype |
| `core_socket` | Same base, 26 mm blind bore, 206 mm deep | Check a nominal 1-inch wood core |

## Fit sequence

1. Print the short gauge flange down at 100% scale. Measure the actual OD.
   With the bare mast supported horizontally, check that no nested section
   blocks the opening. Fit the radial plate and tighten the factory cap normally.
2. Slide the gauge in by hand. Check for even seating against the cap and easy
   removal. Stop at any resistance. If the shoulder hangs up, check the lip
   and root radius before changing shaft clearance.
3. Repeat with the long gauge. Record any gap at the shoulder and inspect
   for contact marks. Adjust the taper if the far end binds. Remove the gauge
   before retracting the mast.
4. Recheck the horizontal print for ovality and support scars. Roll the
   detached foot through 90 degrees with the actual tether and external
   stopper knot. Watch for pinching under the heel and check hardware clearance.

## Adjustments

The measured tube mouth is 50.6 mm, the cap opening 54.8 mm and the cap OD
67.04 mm. The shaft starts at the smaller opening minus `clearance`
(diametral), giving 49 mm. The assumed 4 mm drop gives a 45 mm tip before
the chamfer. Both gauges follow the same nominal taper. The cap depth and
plate thickness do not set the insertion length, which starts at the outer cap face.

Foot variants default to 45 degrees on the bed with the tether bore vertical.
Center the model in the slicer. Allow for supports under the raised shaft
and curved heel. The default geometry occupies about 209 × 209 × 78 mm
on a P2S before supports or brim. Use `upright` for inspecting the interface.

```sh
for part in cap_fit taper_check foot core_socket; do
  openscad --hardwarnings -D "part=\"$part\"" -o "$part.stl" dx_commander_signature_foot.scad
done
```

**Bench use only.** The flange limits inward travel. There is no positive
retention against withdrawal. A loose core has no verified load transfer.
The gauges and feet have no lift or restraint rating. Mechanical strength,
cold performance, creep and actual fit remain untested. The [manufacturer's
insert procedure, page 7](https://dxcommander.com/wp-content/uploads/2024-Unified-DX-COMMANDER-User-Guide131.pdf#page=7)
describes a loose rod and does not validate these printed parts.
