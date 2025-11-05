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

//Bloque complet
difference(){
    //Ajouts de matière
    intersection(){
        translate([0, 0, -(1.25*dtube)]) cube([2.5*dtube, 2.5*dtube, 1.5*dtube]);
        translate([1.25*dtube, 1.25*dtube, -1.2*dtube]) cylinder (h=1.5*dtube, d=3.4*dtube); 
        translate([1.25*dtube, 2.5*dtube, -0.5*dtube]) rotate ([90, 0, 0]) cylinder (h=2.6*dtube, d=2.85*dtube);
        translate([0, 1.25*dtube, -0.5*dtube]) rotate ([0, 90, 0]) cylinder (h=2.6*dtube, d=2.8*dtube);
    }
    //Enlèvements de matière
    union(){
        /*translate([-dtube/10, dtube/4, -1.1*dtube]) cube([3*dtube+2, dtube+2, dtube+5]);
        translate([dtube/4, -dtube/10, -1.1*dtube]) cube([dtube+2, 3*dtube+2, dtube+5]);
        translate([1.6*dtube, 1.6*dtube, -1.25*dtube]) cube ([dtube+1, dtube+1, dtube]);*/
        translate([dtube/4, dtube/4, -1.5*dtube]) cube([dtube+0.5, dtube+0.5, 3*dtube+5]);
        translate([2.1875*dtube, 2.1875*dtube, -dtube/1.5]) cylinder(h=dtube, d=5);
        translate([-0.1*dtube, -0.1*dtube, -1.25*dtube]) cube([2.7*dtube, 2.7*dtube, 1.25*dtube]);
    }
}