import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  double degre=0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
           backgroundColor: Colors.green, //la fond de appBar sera vert 
          title:Center(child:Text("StatefulWidget",
        style: TextStyle(
                color:Colors.blue,//couleur de texte jaune 
                fontSize: 20,// taille des police de notre texte est 20
                fontWeight: FontWeight.bold ),
        ),)),
        body: Center(
          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Text("Atelier Flutter 4 - StatefulWidget"),
              Text("La valeur du compteur est : $compteur",
              style: TextStyle(
                color:Colors.brown,//couleur marron 
                fontSize: 20,// taille des police de notre texte est 20
                fontWeight: FontWeight.bold )
              ),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    IconButton(onPressed:() {setState((){compteur--;});},
    icon:Icon(Icons.remove)),
  
    SizedBox(width: 10),
    IconButton(onPressed:() {setState((){compteur=0;});},
    icon:Icon(Icons.refresh)),
    

    SizedBox(width: 10),

     IconButton(onPressed:(){setState((){compteur ++; });},
        icon:Icon(Icons.add)),
            ],
),
Text("Merci de choisir le degre de rotation"),
Slider(
  value:degre,
  min:0,
  max:360,
  onChanged: (value){
    setState((){
      degre=value;});
  },
),
Text("Le degre choisi est: ${degre.toStringAsFixed(0)}°"),
],
)
 ),
    ),
    );
  }
}