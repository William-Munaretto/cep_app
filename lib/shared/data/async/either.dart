sealed class Either<L, R> {
  

}

final class Left<L, R> extends Either<L, R> {
  final L _left;
  Left(this._left);
  L get leftvalue => _left;
}

final class Right<L, R> extends Either<L, R> {
  final R _right;
  Right(this._right);
  R get rightvalue => _right;
}

void main() {
  final classe = Classe();
  final resultado = classe.pegarNumeroMaiorQue10(154);
  if (resultado is Left) {
    print((resultado as Left).leftvalue);
  } else {
    print((resultado as Right).rightvalue);
  }
}

class Classe {
  Either<Exception, int> pegarNumeroMaiorQue10(int numero) {
    if (numero >= 11) {
      print('=================================================');
      return Left(Exception('Número deve é maior que 10'));
    }
    return Right(numero);
  }
}
