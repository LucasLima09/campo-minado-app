import 'package:campo_minado/models/tabuleiro.dart';
import 'package:flutter_test/flutter_test.dart';

main() {
  group("Tabuleiro", () {
    test("criar tabuleiro com dimensões corretas", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 3, colunas: 3, qtdeBombas: 1);
      expect(tabuleiro.campos.length, 9);
    });

    test("criar campos com coordenadas corretas", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 2, colunas: 2, qtdeBombas: 1);

      expect(tabuleiro.campos[0].linha, 0);
      expect(tabuleiro.campos[0].coluna, 0);
      expect(tabuleiro.campos[1].linha, 0);
      expect(tabuleiro.campos[1].coluna, 1);
      expect(tabuleiro.campos[2].linha, 1);
      expect(tabuleiro.campos[2].coluna, 0);
      expect(tabuleiro.campos[3].linha, 1);
      expect(tabuleiro.campos[3].coluna, 1);
    });

    test("sortear quantidade de bombas correta", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 3, colunas: 3, qtdeBombas: 3);

      int qtdeMinas = tabuleiro.campos.where((c) => c.minado).length;
      expect(qtdeMinas, 3);
    });

    test("relacionar vizinhos corretamente", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 3, colunas: 3, qtdeBombas: 0);

      var campo = tabuleiro.campos.firstWhere(
        (c) => c.linha == 1 && c.coluna == 1,
      );
      expect(campo.vizinhos.length, 8);
    });

    test("verificar resolvido quando todos campos resolvidos", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 1, colunas: 1, qtdeBombas: 0);

      tabuleiro.campos[0].abrir();
      expect(tabuleiro.resolvido, isTrue);
    });

    test("reiniciar tabuleiro", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 3, colunas: 3, qtdeBombas: 3);
      tabuleiro.campos[0].abrir();

      tabuleiro.reiniciar();

      expect(tabuleiro.campos.every((c) => !c.aberto), isTrue);
    });

    test("revelar bombas", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 2, colunas: 2, qtdeBombas: 1);
      tabuleiro.revelarBombas();

      expect(tabuleiro.campos.where((c) => c.minado && c.aberto).length, 1);
    });

    test("não sortear minas quando limite excedido", () {
      Tabuleiro tabuleiro = Tabuleiro(linhas: 2, colunas: 2, qtdeBombas: 10);

      int qtdeMinas = tabuleiro.campos.where((c) => c.minado).length;
      expect(qtdeMinas, 0);
    });
  });
}
