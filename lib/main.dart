import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String operador = '',
      valor = '0',
      valor1 = '',
      conta = '0',
      resultadoPrevio = '';

  bool foiCalculado = false;

  Widget criarBotao(String texto, Color corTexto) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black12,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
        onPressed: () {
          botao(texto);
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

  void botao(String texto) {
    setState(() {
      switch (texto) {
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
          if (foiCalculado) {
            valor = texto;
            conta = texto;
            resultadoPrevio = '';
            foiCalculado = false;
          } else {
            if (valor == '0') {
              valor = texto;
              conta = conta.substring(0, conta.length - 1) + operador + texto;
            } else {
              valor += texto;
              conta += texto;
            }
          }

          if (operador.isNotEmpty) {
            resultadoPrevio = calcular(valor1, operador, valor);
          } else {
            resultadoPrevio = valor;
          }
          break;
        case '÷':
        case '×':
        case '+':
        case '-':
          if (foiCalculado) {
            valor1 = resultadoPrevio;
            operador = texto;
            conta = valor1 + operador;
            valor = '0';
            foiCalculado = false;
          } else if (valor == '0' && operador.isNotEmpty) {
            operador = texto;
            conta = valor1 + operador;
          } else if (operador.isNotEmpty) {
            String resultadoSimples = calcular(valor1, operador, valor);
            valor1 = resultadoSimples;
            operador = texto;
            conta = valor1 + operador;
            valor = '0';
          } else {
            valor1 = valor;
            operador = texto;
            conta = valor1 + operador;
            valor = '0';
          }
          break;
        case '=':
          if (operador.isNotEmpty) {
            resultadoPrevio = calcular(valor1, operador, valor);
            foiCalculado = true;
            valor = resultadoPrevio;
          }
          break;
        case ',':
          if (!valor.contains(',')) {
            if (valor == '0' || valor == '') {
              valor = '0,';
              if (operador.isNotEmpty) {
                conta = valor1 + operador + valor;
              } else {
                conta = valor;
              }
            } else {
              valor += ',';
              conta += ',';
            }
          }
          break;
        case 'C':
          valor = '0';
          conta = '0';
          operador = '';
          resultadoPrevio = '';
          foiCalculado = false;
          break;

        case 'DEL':
          if (valor.length > 1) {
            valor = valor.substring(0, valor.length - 1);
            conta = conta.substring(0, conta.length - 1);
          } else if (valor != '0') {
            valor = '0';
            conta = conta.substring(0, conta.length - 1);
          } else if (operador.isNotEmpty) {
            conta = conta.substring(0, conta.length - 1);
            operador = '';
            valor = valor1;
          }

          if (operador.isNotEmpty) {
            resultadoPrevio = calcular(valor1, operador, valor);
          } else {
            resultadoPrevio = (valor == '0' && conta == '0') ? '' : valor;
          }

          if (conta.isEmpty) conta = '0';
          if (valor.isEmpty) valor = '0';

          break;
        case '%':
          double valorAtual =
              double.tryParse(valor.replaceAll(',', '.')) ?? 0.0;
          double resultadoPorcentagem = valorAtual / 100;

          valor = resultadoPorcentagem.toString().replaceAll('.', ',');
          if (operador.isNotEmpty) {
            conta = valor1 + operador + valor;
            resultadoPrevio = calcular(valor1, operador, valor);
          } else {
            conta = valor;
            resultadoPrevio = valor;
          }
          break;
        default:
          valor = 'ERRO';
          break;
      }
    });
  }

  String calcular(String valor1, String operador, String valor2) {
    String n1 = valor1.replaceAll(',', '.');
    String n2 = valor2.replaceAll(',', '.');

    double num1 = double.tryParse(n1) ?? 0.0;
    double num2 = double.tryParse(n2) ?? 0.0;

    double resul = 0.0;
    switch (operador) {
      case '+':
        resul = num1 + num2;
        break;
      case '-':
        resul = num1 - num2;
        break;
      case '÷':
        if (num1 == 0.0 || num2 == 0.0) {
          return 'ERRO';
        } else {
          resul = num1 / num2;
        }
        break;
      case '×':
        resul = num1 * num2;
        break;
      case '%':
        resul = (num1 * num2) / 100;
        break;
    }

    String resultadoFinal = resul.toString();
    if (resultadoFinal.endsWith('.0')) {
      resultadoFinal = resultadoFinal.substring(0, resultadoFinal.length - 2);
    }
    return resultadoFinal.replaceAll('.', ',');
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
                  conta,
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
                  valor == '0' ? '0' : '= $resultadoPrevio',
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
