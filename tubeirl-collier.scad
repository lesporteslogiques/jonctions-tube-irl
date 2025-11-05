//ouvrir la custumize box : Menu "Windows", puis "custumizer".
//Si les paramètres n'apparaîssent pas, dérouler le menu "Parameters" de la custumize box.

//Parametres custumise box
//diametre exterieur tube
dtube=16; //[16,20,25,32,40,50,63]

difference(){
    union(){     //Ajout de matière
        // Volume pièce
        cylinder(h = 15, d=dtube+10, center = true);
        translate([dtube/8, 0, 0]) cube([0.75*dtube, dtube+30, 15], center = true);
    }
     union () {  //Enlèvement de matière
      // Volume passage tube
         cylinder(h = 20, d=dtube+0.2, center = true);
         translate([dtube/8, 0, 0]) cube([dtube/4, dtube+40, 20], center = true);
      //Passages de vis M3
         translate([0, dtube/2+10, 0]) rotate([0, 90, 0]) cylinder(h=70, r=2, center = true);
         translate([0, -(dtube/2+10), 0]) rotate([0, 90, 0]) cylinder(h=70, r=2, center = true);
     }
}