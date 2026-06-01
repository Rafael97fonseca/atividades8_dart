void main() {
 
  final gato = Gato();
  gato.comer();
  gato.beber();
  gato.miar();
}


abstract class Animal {
  void comer() {
    print('O animal esta comendo.');
  }

  void beber() {
    print('O animal esta bebendo.');
  }
}


class Gato extends Animal {
  void miar() {
    print('O gato esta miando.');
  }
}