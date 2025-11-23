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
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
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
    ElevatedButton(onPressed:() {setState((){compteur--;});},
    child: Text("-")),
    SizedBox(width: 10),
    ElevatedButton(onPressed:() {setState((){compteur=0;});},
    child: Text("Reinitialiser")),
    SizedBox(width: 10),

     ElevatedButton(onPressed:(){setState((){compteur ++; });},
                  child: Text("+"),
                  
              ),
               ],
)
],
)
 ),
    ),
    );
  }
}