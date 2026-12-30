/*
  DX Commander Signature 12.4 slip-in foot. All dimensions in mm.
  Fit gauges and bench prototypes only. No load or retention rating.
  OpenSCAD 2021.01+. Keep the stock cap and remove its rubber bung.
*/

/* [Output] */
part = "foot"; // [foot:One-piece foot,cap_fit:Short gauge,taper_check:Full gauge,pvc_heel:1.5-in Sch 40 PVC heel]
// Gauges and the PVC heel always print upright.
orientation = "diagonal"; // [diagonal:Horizontal at 45 degrees,horizontal:Horizontal along X,upright:Installed orientation]

/* [Measured interface] */
tube_id = 50.6;
cap_id = 54.8;
cap_od = 67.04;
// Total diameter allowance at the tighter opening.
clearance = 1.6;
insertion = 200;
// Conservative provisional diameter reduction over the full insertion.
taper_drop = 4;
root_radius = 1.25;

/* [Gauges] */
short_length = 42;
gauge_wall = 2.4;
flange_d = 72;
flange_h = 4;

/* [Foot] */
foot_d = 78;
foot_h = 40;
heel_radius = 8;
// Thickness between the two parallel print/drain flats (0 keeps a full cylinder).
flat_thickness = 36;
tether_d = 8;
// Bore center above the sole.
tether_height = 20;
lead_in = 2;

/* [PVC heel] */
// Standard US 1-1/2 in Sch 40 PVC is 48.26 mm OD, ~40.9 mm ID.
pvc_od = 48.26;
pvc_clearance = 0.5;
pvc_floor = 8;
pvc_drain_d = 36;

/* [Hidden] */
$fn = $preview ? 64 : 128;
eps = 0.02;
gauge = part == "cap_fit" || part == "taper_check";
pvc = part == "pvc_heel";
use_flats = part == "foot" && flat_thickness > 0;
len = part == "cap_fit" ? short_length : insertion;
h = gauge ? flange_h : foot_h;
r = (gauge ? flange_d : foot_d) / 2;
heel = gauge ? 1 : heel_radius;
shaft = (min(tube_id, cap_id) - clearance) / 2;
tip = shaft - taper_drop * len / (2 * insertion);
face = use_flats ? flat_thickness / 2 : r;
pvc_socket_r = (pvc_od + pvc_clearance) / 2;

assert(gauge || pvc || part == "foot", "Unknown part");
assert(orientation == "diagonal" || orientation == "horizontal" || orientation == "upright");
assert(cap_od > cap_id && cap_od <= 2*r, "Check cap and flange diameters");
assert(clearance > 0 && taper_drop >= 0 && insertion >= len && len > root_radius + 2);
assert(root_radius > 0 && shaft + root_radius < cap_id/2, "Root interferes with cap lip");
assert(heel > 0 && heel < min(h, r) && tip > 1.4);
assert(!gauge || (gauge_wall >= 2.2 && gauge_wall < tip), "Gauge wall leaves too thin a tip rim");
assert(!use_flats || (flat_thickness > 2 * lead_in + 4 && flat_thickness / 2 < min(tip - 1.4, r - heel)),
    "Flat thickness must fit inside the tip chamfer and sole");
assert(gauge || (tether_d > 0 && lead_in >= 0 && lead_in < face &&
    tether_d/2 + lead_in < min(tether_height - heel, h - tether_height, r)),
    "Tether opening crosses shoulder, heel, or center");
assert(!pvc || (pvc_floor >= heel && pvc_floor < tether_height - tether_d/2 &&
    pvc_drain_d > 0 && pvc_drain_d / 2 < pvc_socket_r - 2 &&
    pvc_socket_r + 1.5 < cap_id / 2 && pvc_socket_r + 3 < r),
    "Check PVC socket, floor, and drain dimensions");

function arc(x,z,rad,start,end) = [
    for(i=[0:16]) let(a=start+(end-start)*i/16)
        [x+rad*cos(a),z+rad*sin(a)]
];

module foot_base() {
    rotate_extrude(convexity=4)
        polygon(concat(
            [[0,0]],
            arc(r-heel,heel,heel,-90,0),
            [[r,h],[0,h]]
        ));
}

module blank() {
    rotate_extrude(convexity=6)
        polygon(concat(
            [[0,0]],
            arc(r-heel,heel,heel,-90,0),
            [[r,h]],
            arc(shaft+root_radius,h+root_radius,root_radius,-90,-180),
            [[tip,h+len-2],[tip-1.4,h+len],[0,h+len]]
        ));
}

module passage() {
    // Flare both ends on the exit faces to ease threading and spare rope.
    translate([0,0,tether_height]) rotate([90,0,0]) {
        cylinder(h=2*(face+1),d=tether_d,center=true);
        if (lead_in > 0)
            for (side=[0,180]) rotate([side,0,0])
                translate([0,0,face-lead_in])
                    cylinder(h=lead_in+1,d1=tether_d,d2=tether_d+2*(lead_in+1));
    }
}

module insert() {
    if (pvc) {
        difference() {
            foot_base();
            translate([0,0,-eps]) cylinder(h=h+2*eps,d=pvc_drain_d);
            translate([0,0,pvc_floor]) cylinder(h=h-pvc_floor+eps,r=pvc_socket_r);
            translate([0,0,h-1.5]) cylinder(h=1.5+eps,r1=pvc_socket_r,r2=pvc_socket_r+1.5);
            passage();
        }
    } else {
        difference() {
            intersection() {
                blank();
                if (use_flats)
                    translate([-r-1,-face,-1])
                        cube([2*(r+1),2*face,h+len+2]);
            }
            if (gauge)
                translate([0,0,-eps])
                    cylinder(h=h+len+2*eps,r1=shaft-gauge_wall,r2=tip-gauge_wall);
            else
                passage();
        }
    }
}

if (gauge || pvc || orientation == "upright")
    insert();
else
    // Place the shaft parallel to the bed, resting on one flat side, cord bore along Z.
    rotate([0,0,orientation == "diagonal" ? 45 : 0])
        translate([-(len+h)/2,0,face]) rotate([0,90,0]) rotate([0,0,90])
            insert();
