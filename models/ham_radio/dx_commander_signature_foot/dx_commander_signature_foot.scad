/*
  DX Commander Signature 12.4 slip-in foot. All dimensions in mm.
  Fit gauges and bench prototypes only. No load or retention rating.
  OpenSCAD 2021.01+. Keep the stock cap and remove its rubber bung.
*/

/* [Output] */
part = "cap_fit"; // [cap_fit:Short gauge,taper_check:Full gauge,foot:Plain foot,core_socket:Foot with blind socket]
// Gauges always print flange down.
orientation = "diagonal"; // [diagonal:Horizontal at 45 degrees,horizontal:Horizontal along X,upright:Installed orientation]

/* [Measured interface] */
tube_id = 50.6;
cap_id = 54.8;
cap_od = 67.04;
// Total diameter allowance at the tighter opening.
clearance = 1.6;
insertion = 200;
// Assumed diameter reduction over the full insertion.
taper_drop = 4;
root_radius = 1.25;

/* [Gauges] */
short_length = 42;
gauge_wall = 2;
flange_d = 72;
flange_h = 4;

/* [Foot] */
foot_d = 78;
foot_h = 40;
heel_radius = 8;
tether_d = 8;
// Bore center above the sole.
tether_height = 20;
lead_in = 1.5;
socket_d = 26;
// Solid material between socket floor and top of tether passage.
socket_web = 10;

/* [Hidden] */
$fn = $preview ? 64 : 128;
eps = 0.02;
gauge = part == "cap_fit" || part == "taper_check";
socket = part == "core_socket";
len = part == "cap_fit" ? short_length : insertion;
h = gauge ? flange_h : foot_h;
r = (gauge ? flange_d : foot_d) / 2;
heel = gauge ? 1 : heel_radius;
shaft = (min(tube_id, cap_id) - clearance) / 2;
tip = shaft - taper_drop * len / (2 * insertion);
floor_z = tether_height + tether_d / 2 + socket_web;

assert(gauge || socket || part == "foot", "Unknown part");
assert(orientation == "diagonal" || orientation == "horizontal" || orientation == "upright");
assert(cap_od > cap_id && cap_od <= 2*r, "Check cap and flange diameters");
assert(clearance > 0 && taper_drop >= 0 && insertion >= len && len > root_radius + 2);
assert(root_radius > 0 && shaft + root_radius < cap_id/2, "Root interferes with cap lip");
assert(heel > 0 && heel < min(h,r) && tip > 1.4);
assert(!gauge || (gauge_wall > 1.4 && gauge_wall < tip));
assert(gauge || (tether_d > 0 && lead_in >= 0 &&
    tether_d/2 + lead_in < min(tether_height - heel, h - tether_height, r)),
    "Tether opening crosses shoulder or heel");
assert(!socket || (socket_web > 0 && floor_z < h && socket_d > 0 &&
    socket_d/2 < tip - 1.4), "Check core wall and socket depth");

function arc(x,z,rad,start,end) = [
    for(i=[0:16]) let(a=start+(end-start)*i/16)
        [x+rad*cos(a),z+rad*sin(a)]
];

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
    // Flare both ends to ease threading. Leave the knot outside.
    translate([0,0,tether_height]) rotate([90,0,0]) {
        cylinder(h=2*(r+1),d=tether_d,center=true);
        if (lead_in > 0)
            for (side=[0,180]) rotate([side,0,0])
                translate([0,0,r-lead_in])
                    cylinder(h=lead_in+1,d1=tether_d,d2=tether_d+2*(lead_in+1));
    }
}

module insert() {
    difference() {
        blank();
        if (gauge)
            translate([0,0,-eps])
                cylinder(h=h+len+2*eps,r1=shaft-gauge_wall,r2=tip-gauge_wall);
        else {
            passage();
            if (socket)
                translate([0,0,floor_z]) cylinder(h=h+len-floor_z+eps,d=socket_d);
        }
    }
}

if (gauge || orientation == "upright")
    insert();
else
    // Place the shaft parallel to the bed and the cord bore along Z.
    rotate([0,0,orientation == "diagonal" ? 45 : 0])
        translate([-(len+h)/2,0,r]) rotate([0,90,0]) rotate([0,0,90])
            insert();
