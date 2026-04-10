import 'dart:math';

void main() {
  final Map<String, Function> operations = {
    'soma': (double a, double b) => a + b,
    'subtracao': (double a, double b) => a - b,
    'multiplicacao': (double a, double b) => a * b,
    'divisao': (double a, double b) => b != 0 ? a / b : 'Erro: Divisão por zero',
  };

  runCalculation(operations, 'soma', [15.0, 5.0]);
  runCalculation(operations, 'multiplicacao', [10.0, 3.0]);

  print('---');

  solveRoots(a: 1, b: -5, c: 6);
  solveRoots(b: 2, c: -10);
}

void runCalculation(Map<String, Function> dictionary, String key, List<double> params) {
  if (dictionary.containsKey(key)) {
    var result = Function.apply(dictionary[key]!, params);
    print('Função: $key | Resultado: $result');
  } else {
    print('Função não encontrada no dicionário.');
  }
}

void solveRoots({double? a, required double b, required double c}) {
  if (a == null || a == 0) {
    print('Equação de 1º Grau');
    double x = -c / b;
    print('Raiz: $x');
    return;
  }

  print('Equação de 2º Grau');
  double delta = pow(b, 2) - (4 * a * c);

  if (delta < 0) {
    print('Não existem raízes reais.');
  } else if (delta == 0) {
    double x = -b / (2 * a);
    print('Raiz única: $x');
  } else {
    double x1 = (-b + sqrt(delta)) / (2 * a);
    double x2 = (-b - sqrt(delta)) / (2 * a);
    print('Raiz x1: $x1');
    print('Raiz x2: $x2');
  }
}