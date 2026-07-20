import 'package:flutter/material.dart';
import 'calculos.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Calculos meusCalculos = Calculos();

  String mensagemVisor = '0';
  String resultadoPrevio = '';
  bool foiCalculado = false;

  void resetar() {
    setState(() {
      mensagemVisor = '0';
      resultadoPrevio = '';
      foiCalculado = false;
    });
  }

  void realizarCalculo() {
    setState(() {
      resultadoPrevio = mensagemVisor;
      mensagemVisor = meusCalculos.realizarCalculo(mensagemVisor);
      foiCalculado = true;
    });
  }

  bool operadorDeConta(String textoTecla) {
    return textoTecla == '+' ||
        textoTecla == '-' ||
        textoTecla == '×' ||
        textoTecla == '÷' ||
        textoTecla == '%';
  }

  void setarValor(String textoTecla) {
    setState(() {
      if (foiCalculado) {
        if (operadorDeConta(textoTecla)) {
          resultadoPrevio = mensagemVisor;
          mensagemVisor += textoTecla;
        } else {
          mensagemVisor = textoTecla;
        }
        foiCalculado = false;
      } else {
        if (mensagemVisor == '0' && textoTecla == ',') {
          mensagemVisor += textoTecla;
        } else if (mensagemVisor == '0') {
          mensagemVisor = textoTecla;
        } else {
          mensagemVisor += textoTecla;
        }
      }

      String tentativaDeCalculo = meusCalculos.realizarCalculo(mensagemVisor);

      if (tentativaDeCalculo != 'ERRO') {
        resultadoPrevio = tentativaDeCalculo;
      }
    });
  }

  Widget criarBotao(String textoTecla, Color corTexto) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black12,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
        onPressed: () {
          if (textoTecla == '=') {
            realizarCalculo();
          } else if (textoTecla == 'C') {
            resetar();
          } else if (textoTecla == 'DEL') {
            setState(() {
              foiCalculado = false; 
              if (mensagemVisor.length > 1) {
                mensagemVisor = mensagemVisor.substring(
                  0,
                  mensagemVisor.length - 1,
                );
              } else {
                mensagemVisor = '0';
              }
              String tentativaDeCalculo = meusCalculos.realizarCalculo(mensagemVisor);
              if (tentativaDeCalculo != 'ERRO') {
                resultadoPrevio = tentativaDeCalculo;
              }
              if (mensagemVisor == '0') {
                resultadoPrevio = '';
              }
            });
          } else {
            setarValor(textoTecla);
          }
        },
        child: Text(
          textoTecla,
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
                // Conta principal
                alignment: Alignment.bottomRight,
                color: Colors.black12,
                width: 400,
                height: foiCalculado == false ? 200 : 50,
                margin: EdgeInsets.all(15),
                child: Text(
                  foiCalculado == false ? mensagemVisor : resultadoPrevio,
                  style:
                      foiCalculado == false
                          ? TextStyle(fontSize: 50, color: Colors.white)
                          : TextStyle(fontSize: 25, color: Colors.white70),
                  textAlign: TextAlign.end,
                ),
              ),

              Container(
                // resultado prévio
                alignment: Alignment.bottomRight,
                color: Colors.black12,
                width: 400,
                height: foiCalculado == false ? 50 : 200,
                margin: EdgeInsets.all(15),
                child: Text(
                  foiCalculado == false ? resultadoPrevio : mensagemVisor,
                  style:
                      foiCalculado == false
                          ? TextStyle(fontSize: 25, color: Colors.white70)
                          : TextStyle(fontSize: 50, color: Colors.white),
                  textAlign: TextAlign.end,
                ),
              ),

              Expanded(
                child: Row(
                  children: [
                    criarBotao('C', Colors.deepOrangeAccent),
                    criarBotao('DEL', Colors.deepOrangeAccent),
                    criarBotao('%', Colors.deepOrangeAccent),
                    criarBotao('÷', Colors.deepOrangeAccent),
                  ],
                ),
              ),

              Expanded(
                child: Row(
                  children: [
                    criarBotao('7', Colors.white),
                    criarBotao('8', Colors.white),
                    criarBotao('9', Colors.white),
                    criarBotao('×', Colors.deepOrangeAccent),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    criarBotao('4', Colors.white),
                    criarBotao('5', Colors.white),
                    criarBotao('6', Colors.white),
                    criarBotao('+', Colors.deepOrangeAccent),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    criarBotao('1', Colors.white),
                    criarBotao('2', Colors.white),
                    criarBotao('3', Colors.white),
                    criarBotao('-', Colors.deepOrangeAccent),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    criarBotao('0', Colors.white),
                    criarBotao(',', Colors.white),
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
