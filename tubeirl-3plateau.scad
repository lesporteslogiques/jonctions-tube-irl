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

//Cube base
intersection(){
cube([dtube,dtube,dtube], center = true);
sphere(r = 3*dtube/4);
}

//Position des Croix
//Croix Z+
translate([0, 0, (dtube/2)+8.5]) croix();
//Croix Y-
rotate([90, 0, 0]) translate([0, 0, (dtube/2)+8.5]) croix();
//Croix X+
rotate([0, 90, 0]) translate([0, 0, (dtube/2)+8.5]) croix();

//Plateau troué bleu clair
difference(){
    intersection(){ 
translate([-0.5*dtube, -dtube,-dtube]) cube([1.5*dtube, 1.5*dtube, dtube]);//cube limitation
translate([dtube/3.5, -dtube/3.5, -(dtube/2+5)]) color([0,1,1])cylinder(h=5,r=0.95*dtube); }//cylindre
    translate([0.75*dtube, -0.75*dtube, -dtube]) cylinder(h=dtube,d=4);//trou
}

//Module Croix
    module croix() { // hauteur totale 19.5, dont 1 à inclure dans l'autre partie
    intersection() {//Cone
        color([1, 0, 0]) cylinder($fn=36,h=18.5+1,r1=dtube/2-(eptube-0.1),r2=dtube/2-(eptube), center=true);
        union() {//Croix
            cube(size=[0.89*dtube, 3, 0.99*dtube], center=true);
            rotate([0, 0, 90]) cube(size=[0.89*dtube, 3, 0.99*dtube], center=true);
        }
    }
}