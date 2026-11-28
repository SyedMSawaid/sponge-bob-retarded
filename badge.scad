// "Professional Retard" desk nameplate, two colours
// part: "all" (preview), "base" (gray), "ink" (dark: rim + text)
part="all";
W=112; H=38; T=8;      // base plate
PIN_L=32; PIN_W=10; PIN_D=3;  // pin-back recess on the back (assumed size, adjust to your pin)
RIM=1.5; UP=1.6;         // rim width, raised height of rim and text

module base(){
  difference(){
    translate([-W/2,-H/2,0]) cube([W,H,T]);
    translate([-PIN_L/2,-PIN_W/2,-0.01]) cube([PIN_L,PIN_W,PIN_D+0.01]);
  }
}
module rim(){
  translate([0,0,T-0.01]) linear_extrude(UP+0.01) difference(){
    square([W,H],center=true);
    square([W-2*RIM,H-2*RIM],center=true);
  }
}
module label(){
  translate([0,0,T-0.01]) linear_extrude(UP+0.01)
    resize([86,0], auto=true) import("badge_text.svg", center=true);
}
module ink(){ rim(); label(); }

if(part=="all"||part=="base") color([0.62,0.63,0.60]) base();
if(part=="all"||part=="ink") color([0.12,0.12,0.12]) ink();

// Preview only (not for printing): a typical bar pin back sitting in the recess
module pin_preview(){
  color([0.85,0.7,0.2]) {
    translate([-PIN_L/2+1,-PIN_W/2+1,-0.5]) cube([PIN_L-2,PIN_W-2,1.2]);   // base plate
    translate([-PIN_L/2+3,0,-1.5]) rotate([0,90,0]) cylinder(d=1.4,h=PIN_L-8,$fn=16); // pin
  }
}
if(part=="preview"){ color([0.62,0.63,0.60]) base(); color([0.12,0.12,0.12]) ink(); pin_preview(); }
