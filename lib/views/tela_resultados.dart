import 'package:flutter/material.dart';

class TelaResultados extends StatelessWidget {
  final String texto;

  const TelaResultados({super.key, required this.texto});

  // Função que realiza todos os cálculos de análise do texto.
  Map<String, dynamic> _calcularMetricas(String texto) {
    // 1. Contagem de Caracteres
    final charCountComEspacos = texto.length;
    // Remove qualquer espaço em branco para contar apenas caracteres visíveis
    final charCountSemEspacos = texto.replaceAll(RegExp(r'\s'), '').length;

    // 2. Contagem de Palavras
    final palavrasLista = texto.trim().split(RegExp(r'\s+'));
    final wordCount = (texto.trim().isEmpty) ? 0 : palavrasLista.length;

    // 3. Contagem de Frases (baseado em pontuação final)
    final frases = texto.split(RegExp(r'[.!?]+')).where((s) => s.trim().isNotEmpty).toList();
    final sentenceCount = frases.length;

    // 4. Tempo de Leitura (250 palavras/minuto)
    final tempoDeLeituraMinutos = wordCount / 250;

    // 5. Palavras Mais Frequentes
    final stopWords = {
      'a', 'as', 'o', 'os', 'que', 'de', 'do', 'da', 'dos', 'das',
      'para', 'com', 'sem', 'mas', 'e', 'ou', 'em', 'no', 'na', 'nos', 'nas',
      'por', 'um', 'uma', 'uns', 'umas', 'é', 'são', 'foi', 'ser', 'se', 'eu',
      'você', 'ele', 'ela', 'meu', 'seu', 'isso', 'aquilo', 'entre', 'até'
    };

    final frequencyMap = <String, int>{};
    
    // Limpa o texto para análise de frequência
    final textoLimpo = texto.toLowerCase().replaceAll(RegExp(r'[^\p{L}\s]', unicode: true), '');
    
    for (var palavra in textoLimpo.split(RegExp(r'\s+'))) {
      if (palavra.isNotEmpty && !stopWords.contains(palavra)) {
        frequencyMap[palavra] = (frequencyMap[palavra] ?? 0) + 1;
      }
    }

    final sortedWords = frequencyMap.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    final topWords = sortedWords.take(5).toList();

    return {
      'charCountComEspacos': charCountComEspacos,
      'charCountSemEspacos': charCountSemEspacos,
      'wordCount': wordCount,
      'sentenceCount': sentenceCount,
      'tempoDeLeitura': tempoDeLeituraMinutos,
      'topWords': topWords,
    };
  }

  String _formatarTempo(double minutos) {
    if (minutos == 0) return "~0 seg";
    if (minutos < 1) {
      final segundos = (minutos * 60).ceil(); 
      return "~$segundos seg";
    }
    return "~${minutos.ceil()} min";
  }

  Widget _buildResultRow(String label, String value, Color highlightColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0), // Aumentei um pouco o espaçamento
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label, 
            style: TextStyle(
              fontSize: 15, 
              color: Colors.grey[800],
              fontWeight: FontWeight.w500,
            )
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18, // Destaque maior no número
              fontWeight: FontWeight.bold,
              color: highlightColor, // Cor roxa passada por parâmetro
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final resultados = _calcularMetricas(texto);
    
    // --- COR ROXA PERSONALIZADA (Padrão do App) ---
    final roxoPersonalizado = const Color.fromARGB(255, 140, 67, 207);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: roxoPersonalizado, // Fundo Roxo
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white), // Seta Voltar Branca
        title: const Text(
          'Resultados',
          style: TextStyle(
            color: Colors.white, // Título Branco
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // --- CONTAINER COM GRADIENTE DE FUNDO ---
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              roxoPersonalizado.withOpacity(0.15), // Roxo claro no topo
              Colors.white,
              Colors.white,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05), // Sombra suave
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.analytics_rounded, color: roxoPersonalizado),
                    const SizedBox(width: 10),
                    Text(
                      'Análise Completa',
                      style: TextStyle(
                        fontSize: 20, 
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800]
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Divider(color: Colors.grey[200], thickness: 1.5),
                const SizedBox(height: 16),
                
                _buildResultRow(
                  'Caracteres (com espaços):',
                  '${resultados['charCountComEspacos']}',
                  roxoPersonalizado,
                ),
                _buildResultRow(
                  'Caracteres (sem espaços):',
                  '${resultados['charCountSemEspacos']}',
                  roxoPersonalizado,
                ),
                _buildResultRow(
                  'Total de Palavras:',
                  '${resultados['wordCount']}',
                  roxoPersonalizado,
                ),
                _buildResultRow(
                  'Total de Frases:',
                  '${resultados['sentenceCount']}',
                  roxoPersonalizado,
                ),
                _buildResultRow(
                  'Tempo de Leitura:',
                  _formatarTempo(resultados['tempoDeLeitura'] as double),
                  roxoPersonalizado,
                ),
                
                const SizedBox(height: 32),
                
                if ((resultados['topWords'] as List).isNotEmpty) ...[
                  Text(
                    'Palavras Mais Frequentes:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: (resultados['topWords'] as List).map<Widget>(
                        (entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              Icon(Icons.label_important_outline, size: 18, color: roxoPersonalizado),
                              const SizedBox(width: 10),
                              Text(
                                '"${entry.key}"',
                                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800]),
                              ),
                              const Spacer(),
                              Text(
                                '${entry.value} vezes',
                                style: TextStyle(color: roxoPersonalizado, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ).toList(),
                    ),
                  )
                ] else ...[
                   const Text(
                    'Nenhuma palavra relevante encontrada.',
                    style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
                  ),
                ],

                const SizedBox(height: 32),
                
                // --- Botão Voltar Estilizado ---
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: roxoPersonalizado, // Fundo Roxo
                      foregroundColor: Colors.white,      // Texto Branco
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text('VOLTAR', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}