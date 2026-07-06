import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';
import 'tela_filmes.dart';
import 'tela_jogos.dart';
import 'tela_musicas.dart';

class TelaHome extends StatefulWidget {
  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  String mensagem = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meu App de Ícones'),
      ),
      body: ListView(
        children: [
          Text(
            mensagem,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.blue),
          ),

          // Card 1 - Filmes: abre nova página
          CardIcone(
            icone: Icons.movie,
            titulo: 'Filmes',
            descricao: 'Veja seus filmes favoritos.',
            textoBotao: 'Abrir',
            cor: Colors.red,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TelaFilmes()),
              );
            },
          ),

          // Card 2 - Jogos: abre nova página
          CardIcone(
            icone: Icons.sports_esports,
            titulo: 'Jogos',
            descricao: 'Acompanhe seus jogos.',
            textoBotao: 'Abrir',
            cor: Colors.purple,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TelaJogos()),
              );
            },
          ),

          // Card 3 - Músicas: abre nova página
          CardIcone(
            icone: Icons.music_note,
            titulo: 'Músicas',
            descricao: 'Ouça suas músicas favoritas.',
            textoBotao: 'Abrir',
            cor: Colors.green,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TelaMusicas()),
              );
            },
          ),

          // Card 4 - Ajuda: abre modal
          CardIcone(
            icone: Icons.help_outline,
            titulo: 'Ajuda',
            descricao: 'Veja informações de suporte.',
            textoBotao: 'Ver',
            cor: Colors.orange,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Container(
                    padding: EdgeInsets.all(20),
                    height: 220,
                    child: Column(
                      children: [
                        Text(
                          'Central de Ajuda',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                            'Em caso de dúvidas, entre em contato com o suporte pelo e-mail: suporte@app.com'),
                        SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('Fechar'),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
