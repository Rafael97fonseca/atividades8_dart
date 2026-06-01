# Herança, Interfaces, Classes Abstratas e Métodos em Dart

## 1. O que significa sobrescrever um método em Dart e por que eu faria isso?

Sobrescrever (override) um método significa **redefinir um método herdado de uma classe pai dentro da classe filha**.

Isso permite que uma classe derivada possua um comportamento próprio para um método já existente.

Em Dart, utilizamos `@override` para indicar que estamos sobrescrevendo um método.

### Exemplo

```dart
class Animal {
  void emitirSom() {
    print("Som genérico");
  }
}

class Cachorro extends Animal {

  @override
  void emitirSom() {
    print("Au Au!");
  }

}

void main() {
  Cachorro dog = Cachorro();
  dog.emitirSom();
}
Saída
Au Au!
Por que usar?

Você usa sobrescrita quando deseja:

Especializar comportamento.
Adaptar funcionalidades herdadas.
Criar polimorfismo.
Personalizar ações de subclasses.
2. Como posso chamar o método original de uma classe pai em um método sobrescrito?

Em Dart utilizamos a palavra-chave super.

Ela permite acessar métodos, construtores ou atributos da classe pai.

Exemplo
class Animal {

  void emitirSom() {
    print("Som genérico");
  }

}

class Gato extends Animal {

  @override
  void emitirSom() {

    super.emitirSom();

    print("Miau!");

  }

}

void main() {
  Gato gato = Gato();
  gato.emitirSom();
}
Saída
Som genérico
Miau!
Quando usar?

Muito útil quando:

deseja complementar comportamento;
reutilizar lógica existente;
evitar duplicação de código.
3. Como posso criar um getter para acessar um atributo privado?

Em Dart, atributos privados começam com _.

Getters permitem leitura controlada desses dados.

Exemplo
class Pessoa {

  String _nome = "Rafael";

  String get nome {
    return _nome;
  }

}

void main() {

  Pessoa p = Pessoa();

  print(p.nome);

}
Saída
Rafael
Vantagens
encapsulamento;
segurança;
controle de acesso;
possibilidade de cálculo interno.
4. Em quais situações é melhor usar getters e setters?

Getters e setters são recomendados quando você precisa controlar acesso aos atributos.

Situações comuns
validação de dados;
impedir valores inválidos;
esconder implementação interna;
calcular valores dinamicamente.
Exemplo
class Produto {

  double _preco = 0;

  double get preco => _preco;

  set preco(double valor) {

    if(valor >= 0){
      _preco = valor;
    }

  }

}

Sem setters, qualquer valor poderia ser atribuído.

5. O que é uma classe abstrata e como ela difere de uma classe normal?

Classe abstrata é uma classe que não pode ser instanciada diretamente.

Serve como modelo/base para outras classes.

Exemplo
abstract class Animal {

  void emitirSom();

}

Isto NÃO funciona:

Animal a = Animal();
Classe concreta
class Cachorro extends Animal {

  @override
  void emitirSom() {
    print("Au Au!");
  }

}
Diferença principal

Classe normal:

pode criar objetos.

Classe abstrata:

não cria objetos;
serve de modelo.
6. Quando devo usar classes abstratas?

Use quando existir:

comportamento obrigatório;
modelo comum;
compartilhamento de estrutura.
Exemplo prático

Sistema de pagamentos.

abstract class Pagamento {

  void processar();

}

Implementações:

class Pix extends Pagamento {

  @override
  void processar() {
    print("Pagamento via PIX");
  }

}
class Cartao extends Pagamento {

  @override
  void processar() {
    print("Pagamento via Cartão");
  }

}
7. O que é herança em Dart e como funciona?

Herança permite que uma classe reutilize características de outra.

Palavra-chave:

extends
Exemplo
class Veiculo {

  void acelerar() {
    print("Acelerando...");
  }

}
class Carro extends Veiculo {

}
void main() {

  Carro c = Carro();

  c.acelerar();

}
Benefícios
reutilização;
menos código repetido;
hierarquia lógica.
8. Qual a diferença entre herança e composição?
Herança → "É UM"

Exemplo:

Cachorro É UM Animal.

class Animal {}
class Cachorro extends Animal {}
Composição → "TEM UM"

Carro TEM UM motor.

class Motor {

  void ligar(){
    print("Motor ligado");
  }

}
class Carro {

  Motor motor = Motor();

}
Comparação

Herança:

relação forte;
reutilização direta.

Composição:

mais flexível;
menor acoplamento.
9. O que é interface em Dart?

Em Dart, qualquer classe pode funcionar como interface.

Interface define um contrato de comportamento.

Exemplo
class Animal {

  void mover(){}

}
class Passaro implements Animal {

  @override
  void mover() {
    print("Voando");
  }

}

Quem implementa precisa implementar tudo.

10. Como uma classe pode implementar uma interface?

Usando:

implements
Exemplo
class Impressora {

  void imprimir(){}
}
class Epson implements Impressora {

  @override
  void imprimir() {

    print("Imprimindo documento");

  }

}
11. Diferença entre herança e implementação de interfaces?
Herança (extends)
herda código;
reutiliza implementação.
Interface (implements)
não herda implementação;
obriga implementação manual.

Exemplo:

extends

usa código pronto.

implements

reescreve tudo.

12. Quando usar métodos estáticos?

Métodos estáticos são usados quando a operação não depende do estado do objeto.

Exemplos
cálculos matemáticos;
utilidades;
validações.
class Calculadora {

  static int soma(int a,int b){

    return a+b;

  }

}
13. Como acessar método estático sem criar objeto?

Acesse pelo nome da classe.

class Util {

  static void ola(){

    print("Olá");

  }

}
void main(){

  Util.ola();

}

Não precisa:

Util u = Util();
14. O que são enumeradores (enum)?

Enumeradores representam conjunto fixo de valores.

Exemplo
enum Status {

  pendente,
  aprovado,
  reprovado

}

Uso:

Status situacao = Status.aprovado;
Benefícios
legibilidade;
segurança de tipos;
menos erros.
15. Quando usar enum em vez de constantes?

Prefira enum quando existir lista fechada de estados.

Exemplo:

status;
cores;
níveis;
dias.

Evite:

const String APROVADO="aprovado";

Prefira:

enum Status {

  aprovado,
  pendente

}
16. Como criar setter com validação?
Exemplo
class Conta {

  double _saldo = 0;

  double get saldo => _saldo;

  set saldo(double valor){

    if(valor >= 0){

      _saldo = valor;

    }else{

      print("Valor inválido");

    }

  }

}
17. Como sobrescrever método da classe pai?

Usamos @override.

Exemplo
class Pessoa {

  void apresentar(){

    print("Olá");

  }

}
class Aluno extends Pessoa {

  @override
  void apresentar(){

    print("Sou aluno");

  }

}
18. O que são métodos estáticos e como diferem dos métodos de instância?
Método estático

Pertence à classe.

class Util {

  static void teste(){

    print("Estático");

  }

}
Método de instância

Pertence ao objeto.

class Pessoa {

  void falar(){

    print("Olá");

  }

}
Comparação

Estático:

sem objeto;
utilidades gerais.

Instância:

depende do estado interno;
acessa atributos do objeto.