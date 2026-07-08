import 'package:flutter/material.dart';
import '../widgets/card.dart';
import 'telafilmes.dart';
import 'telajogos.dart';
import 'telamusicas.dart';
import 'telaestudos.dart';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  void _abrirModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          height: 260,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Indicador visual do modal
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Icon(Icons.info_outline, size: 40, color: Color(0xFF6C63FF)),
              const SizedBox(height: 12),
              const Text(
                'Sobre o App',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Este app foi criado para praticar navegação e modais no Flutter',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Fechar'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ícones',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),

      // FloatingActionButton que abre o modal
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        tooltip: 'Sobre o App',
        onPressed: () => _abrirModal(context),
        child: const Icon(Icons.info_outline),
      ),

      body: ListView(
        padding: const EdgeInsets.only(top: 16, bottom: 32),
        children: [

          cardIcone(
            icone: Icons.movie,
            titulo: 'Filmes',
            descricao: 'Descubra os melhores filmes para assistir',
            textoBotao: 'Ver Filmes',
            cor: const Color(0xFF6C63FF),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaFilmes()),
              );
            },
          ),

          
          cardIcone(
            icone: Icons.sports_esports,
            titulo: 'Jogos',
            descricao: 'Explore os jogos mais populares do momento',
            textoBotao: 'Ver Jogos',
            cor: const Color.fromARGB(255, 212, 51, 10),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaJogos()),
              );
            },
          ),

          cardIcone(
            icone: Icons.music_note,
            titulo: 'Músicas',
            descricao: 'Ouça e descubra novas músicas',
            textoBotao: 'Ver Músicas',
            cor: const Color.fromARGB(255, 8, 150, 62),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaMusicas()),
              );
            },
          ),

 
          cardIcone(
            icone: Icons.school,
            titulo: 'Estudos',
            descricao: 'Organize sua rotina de estudos',
            textoBotao: 'Ver Estudos',
            cor: const Color(0xFF039BE5),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaEstudos()),
              );
            },
          ),


          cardIcone(
            icone: Icons.help_outline,
            titulo: 'Sobre o App',
            descricao: 'Saiba mais sobre este aplicativo',
            textoBotao: 'Saiba Mais',
            cor: const Color.fromARGB(255, 4, 233, 183),
            onPressed: () => _abrirModal(context),
          ),

          const SizedBox(height: 24),
          const Center(
            child: Text(
              'Eduardo Aquino',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}