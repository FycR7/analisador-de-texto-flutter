import 'package:flutter/material.dart';
import '../models/usuario.dart';
import 'tela_resultados.dart';

class TelaPrincipal extends StatefulWidget {
  final Usuario usuario; // Variável para armazenar o usuário logado

  // Construtor atualizado para exigir o usuário
  const TelaPrincipal({super.key, required this.usuario});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  final _textController = TextEditingController();

  // Navega para a Tela de Resultados passando o texto
  void _irParaAnalise() {
    final texto = _textController.text.trim();

    if (texto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, digite um texto para analisar.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Navegação empilhando a nova tela
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResultados(texto: texto),
      ),
    );
  }

  void _limparTexto() {
    _textController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Texto limpo com sucesso.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _mostrarDialogoDeConfirmacao() {
    if (_textController.text.isEmpty) return;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar Ação'),
          content: const Text('Você tem certeza que deseja apagar todo o texto?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text(
                'Apagar',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                _limparTexto();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Definimos a cor AQUI DENTRO do build.
    final roxoPersonalizado = const Color.fromARGB(255, 140, 67, 207);

    return Scaffold(
      appBar: AppBar(
        // --- ESTILIZAÇÃO DO NAVBAR (APPBAR) ---
        backgroundColor: roxoPersonalizado, // Fundo Roxo
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white), // Ícones brancos
        title: const Text(
          'Verificação de Texto',
          style: TextStyle(
            color: Colors.white, // Texto Branco
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // --- ALTERAÇÃO: Container com Gradiente de Fundo (IGUAL AO LOGIN) ---
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              // Roxo bem clarinho no topo
              roxoPersonalizado.withOpacity(0.15),
              // Branco no resto
              Colors.white,
              Colors.white,
            ],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Mensagem de Boas-vindas usando o nome do usuário
                      Text(
                        "Olá, ${widget.usuario.nome}!",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(221, 175, 18, 214),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "O que deseja analisar?",
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      
                      // Campo de Texto
                      SizedBox(
                        height: 250,
                        child: TextField(
                          controller: _textController,
                          maxLines: null,
                          expands: true,
                          textAlignVertical: TextAlignVertical.top,
                          decoration: InputDecoration(
                            hintText: 'Digite ou cole seu texto aqui...',
                            filled: true,
                            fillColor: Colors.white,
                            
                            // Borda padrão
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            
                            // Borda quando não está clicado
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),

                            // --- ESTILIZAÇÃO DA BORDA AO CLICAR (ROXA) ---
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // Botões
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // --- ESTILIZAÇÃO DO BOTÃO ANALISAR (ROXO) ---
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: roxoPersonalizado, // Fundo Roxo definido no build
                              foregroundColor: Colors.white,      // Texto e Ícone Brancos
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            icon: const Icon(Icons.query_stats_rounded),
                            label: const Text(
                              'Analisar',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            onPressed: _irParaAnalise,
                          ),

                          // Botão Limpar
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: Color.fromARGB(255, 185, 20, 20),
                              size: 32,
                            ),
                            tooltip: 'Limpar Texto',
                            onPressed: _mostrarDialogoDeConfirmacao,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Rodapé
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12.0),
              color: const Color.fromARGB(255, 12, 12, 12),
              child: const Text(
                'Feito Por Rafyc Maia',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}