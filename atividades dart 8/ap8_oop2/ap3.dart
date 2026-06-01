void main() {
  
  final pato = Pato();

  
  pato.comer();
  pato.voar();
}


abstract class Animal {
  void comer();
}


abstract class Voador {
  void voar();
}


class Pato implements Animal, Voador {
  void comer() {
    print('O pato esta comendo.');
  }

  void voar() {
    print('O pato esta voando.');
  }
}
