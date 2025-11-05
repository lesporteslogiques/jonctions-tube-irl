//Pour rappel, les différentes dimensions des tubes :
//diametre exterieur tube 16 => épaisseur 1.4
//diametre exterieur tube 20 => épaisseur 1.45
//diametre exterieur tube 25 => épaisseur 1.7
//diametre exterieur tube 32 => épaisseur 2
//diametre exterieur tube 40 => épaisseur 2.2
//diametre exterieur tube 50 => épaisseur 2.75
//diametre exterieur tube 63 => épaisseur 3.9
//source : GEWISS (fournisseur Leroy Merlin)

//ouvrir la custumize box : Menu "Windows", puis "custumizer".
//Si les paramètres n'apparaîssent pas, dérouler le menu "Parameters" de la custumize box.

//Parametres custumise box
//diametre exterieur tube
dtube=16; //[16,20,25,32,40,50,63]
//épaisseur tube
eptube=1.45; //[1.4,1.45,1.7,2,2.2,2.75,3.9] 

echo(eptube);

intersection(){
    difference(){
        union(){ //Ajouts de matière
            intersection(){
                translate([0,0,dtube/2+1]) rotate([0, 45, 90]) cube([dtube, dtube+2, dtube], center=true);
                translate([0,0,dtube/2+1]) rotate([0, 90, 0]) cylinder(h= dtube+5, d= 1.25*dtube);
            }
            translate([0, 0, -1]) cube(dtube+2,center=true);
            translate([0,0,(dtube+2)/2]) rotate([45,0,0]) translate([0, 0, (dtube/2)+7]) croix();
  }
        union(){//Enlèvement des passages de croix
            translate([0, 0, (dtube/2)+8.5]) passage();
            rotate([90,0,0]) translate([0, 0, (dtube/2)+8.5]) passage();
            rotate([180,0,0]) translate([0, 0, (dtube/2)+8.5]) passage();
            rotate([270,0,0]) translate([0, 0, (dtube/2)+8.5]) passage();
            rotate([0,90,0]) translate([0, 0, (dtube/2)+8.5]) passage();
            rotate([0,270,0]) translate([0, 0, (dtube/2)+8.5]) passage();
            translate([0, 0, 0]) cube([dtube,2*dtube,dtube+1.5], center=true);
        //dégagement central
            translate([0, 0, -0.75*dtube]) cube ([dtube/2, 1.5*dtube, dtube], center=true);
            cube ([4, dtube, 4*dtube], center=true);
            // Dégagement supérieur
            translate([0, 0, 1.46*dtube]) cube([dtube+10, 0.6*dtube, dtube], center = true); 
        }
    }
        translate([dtube/2, 0, 0]) cube ([dtube, 4*dtube, 4*dtube], center=true);
}

    module croix() { // hauteur totale 19.5, dont 1 à inclure dans l'autre partie
    intersection() {//Cone
        color([1, 0, 0]) cylinder($fn=36,h=18.5+1,r1=dtube/2-(eptube-0.1),r2=dtube/2-eptube, center=true);
        union() {//Croix
            cube(size=[0.89*dtube, 3, 0.99*dtube], center=true);
            rotate([0, 0, 90]) cube(size=[0.89*dtube, 3, 0.99*dtube], center=true);
        }
    }
}
  module passage() { // hauteur totale 19.5, dont 1 à inclure dans l'autre partie
            union() {//Croix
            cube(size=[dtube-eptube, 4, dtube], center=true);
            rotate([0, 0, 90]) cube(size=[dtube-eptube, 4, dtube], center=true);   
    }
}