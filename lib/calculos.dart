import 'package:math_expressions/math_expressions.dart';

class Calculos {
  String realizarCalculo(String expressaoDaTela) {
    try {
      String expressaoMatematica = expressaoDaTela
          .replaceAll('÷', '/')
          .replaceAll('×', '*')
          .replaceAll(',', '.')
          .replaceAll('0,', '0.');

      expressaoMatematica = expressaoMatematica.replaceAll('%', '(/100)*');

      final tradutor = ShuntingYardParser();
      Expression expressao = tradutor.parse(expressaoMatematica);
      RealEvaluator avaliador = RealEvaluator();

      // 5. Usa o avaliador para calcular o resultado (resolve o erro do evaluate)
      final resultado = avaliador.evaluate(expressao);

      // Limpeza do visual: converte para String e remove o ".0" se for um número inteiro
      String resultadoTexto = resultado.toString();
      if (resultadoTexto.endsWith('.0')) {
        resultadoTexto = resultadoTexto.substring(0, resultadoTexto.length - 2);
      }

      // Devolve o texto trocando o ponto americano pela vírgula brasileira
      return resultadoTexto.replaceAll('.', ',');
    } catch (e) {
      // Se a conta estiver incompleta (ex: "10+") o pacote dá erro. Capturamos isso aqui.
      return 'ERRO';
    }
  }
}
