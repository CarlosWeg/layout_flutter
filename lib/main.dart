import 'package:flutter/material.dart';

void main() => runApp(const MeuApp());

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String tituloApp = 'Demonstração de Layout Flutter';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: tituloApp,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: Scaffold(
        appBar: AppBar(title: const Text(tituloApp)),
        body: const SingleChildScrollView(
          child: Column(
            children: [
              // Seções do layout
              SecaoImagem(imagem: 'images/lake.jpg'),
              SecaoTitulo(
                nome: 'Oeschinen Lake Campground',
                local: 'Kandersteg, Switzerland',
              ),
              SecaoBotoes(),
              SecaoTexto(
                descricao:
                    'Lake Oeschinen está localizado ao pé do Blüemlisalp, nos Alpes Berneses. '
                    'Situado a 1.578 metros acima do nível do mar, é um dos maiores lagos alpinos. '
                    'Um passeio de gôndola saindo de Kandersteg, seguido por uma caminhada de meia hora '
                    'através de pastos e florestas de pinheiros, leva você até o lago, que no verão '
                    'atinge 20 graus Celsius. As atividades incluem remo e tobogã de verão.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ========================== SEÇÃO IMAGEM ==========================
class SecaoImagem extends StatelessWidget {
  const SecaoImagem({super.key, required this.imagem});

  final String imagem;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagem,
      width: 600,
      height: 240,
      fit: BoxFit.cover,
    );
  }
}

// ========================== SEÇÃO TÍTULO ==========================
class SecaoTitulo extends StatelessWidget {
  const SecaoTitulo({super.key, required this.nome, required this.local});

  final String nome;
  final String local;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    nome,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  local,
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
        ],
      ),
    );
  }
}

// ========================== SEÇÃO BOTÕES ==========================
class SecaoBotoes extends StatelessWidget {
  const SecaoBotoes({super.key});

  @override
  Widget build(BuildContext context) {
    final Color cor = Theme.of(context).primaryColor;

    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          BotaoComTexto(cor: cor, icone: Icons.call, rotulo: 'LIGAR'),
          BotaoComTexto(cor: cor, icone: Icons.near_me, rotulo: 'ROTA'),
          BotaoComTexto(cor: cor, icone: Icons.share, rotulo: 'COMPARTILHAR'),
        ],
      ),
    );
  }
}

class BotaoComTexto extends StatelessWidget {
  const BotaoComTexto({
    super.key,
    required this.cor,
    required this.icone,
    required this.rotulo,
  });

  final Color cor;
  final IconData icone;
  final String rotulo;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icone, color: cor),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            rotulo,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: cor,
            ),
          ),
        ),
      ],
    );
  }
}

// ========================== SEÇÃO TEXTO ==========================
class SecaoTexto extends StatelessWidget {
  const SecaoTexto({super.key, required this.descricao});

  final String descricao;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        descricao,
        softWrap: true,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
