import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget criarBotao(String texto, Color corTexto) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black12,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
        onPressed: (){

        },
      child: Text(
          texto,
          style: TextStyle(
            color: corTexto, 
            fontSize: 25, 
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Calculadora', style: TextStyle(color: Colors.white70)),
          backgroundColor: Colors.black12,
        ),
        backgroundColor: Colors.black12,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                color: Colors.white,
                width: 400,
                height: 200,
                margin: EdgeInsets.all(15),
                child: Text(
                  'Visor',
                  style: TextStyle(fontSize: 50),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    criarBotao('C', Colors.deepOrangeAccent),
                    criarBotao('DEL', Colors.deepOrangeAccent),
                    criarBotao('%', Colors.deepOrangeAccent),
                    criarBotao('/', Colors.deepOrangeAccent),
                  ],
                ),
                ),

                Expanded(
                child: Row(
                  children: [
                    criarBotao('7', Colors.deepOrangeAccent),
                    criarBotao('8', Colors.deepOrangeAccent),
                    criarBotao('9', Colors.deepOrangeAccent),
                    criarBotao('*', Colors.deepOrangeAccent),
                  ],
                ),
                ),
                Expanded(
                child: Row(
                  children: [
                    criarBotao('4', Colors.deepOrangeAccent),
                    criarBotao('5', Colors.deepOrangeAccent),
                    criarBotao('6', Colors.deepOrangeAccent),
                    criarBotao('+', Colors.deepOrangeAccent),
                  ],
                ),
                ),
                Expanded(
                child: Row(
                  children: [
                    criarBotao('1', Colors.deepOrangeAccent),
                    criarBotao('2', Colors.deepOrangeAccent),
                    criarBotao('3', Colors.deepOrangeAccent),
                    criarBotao('-', Colors.deepOrangeAccent),
                  ],
                ),
                ),
                Expanded(
                child: Row(
                  children: [
                    criarBotao('0', Colors.deepOrangeAccent),
                    criarBotao(',', Colors.deepOrangeAccent),
                    criarBotao('=', Colors.deepOrangeAccent),
                  ],
                ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
