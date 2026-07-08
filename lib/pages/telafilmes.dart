import 'package:flutter/material.dart';

class TelaFilmes extends StatelessWidget {
  const TelaFilmes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Filmes',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 90, 3, 172),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.movie, size: 80, color: Color.fromARGB(255, 90, 3, 172)),
            const SizedBox(height: 20),
            const Text(
              'Filmes em Destaque',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 90, 3, 172),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Confira nossa seleção de filmes imperdíveis:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            _itemFilme(Icons.star, 'Madagascar', 'Familia e Comedia'),
            _itemFilme(Icons.star, 'O Poderoso Chefão', 'Drama clássico'),
            _itemFilme(Icons.star, 'The Batman', 'Ação e Cirme'),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context); 
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Voltar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 90, 3, 172),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemFilme(IconData icone, String titulo, String genero) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 90, 3, 172).withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icone, color: const Color.fromARGB(255, 90, 3, 172)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15)),
              Text(genero,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}