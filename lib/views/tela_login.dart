import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import 'tela_cadastro.dart';
import 'tela_principal.dart';

class TelaLogin extends StatelessWidget {
  const TelaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    // Acesso ao ViewModel
    final viewModel = Provider.of<LoginViewModel>(context);

    // Cor roxa personalizada (mesma do botão)
    final roxoPersonalizado = const Color.fromARGB(255, 140, 67, 207);

    return Scaffold(
      // --- ALTERAÇÃO 1: Container com Gradiente de Fundo ---
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              // Começa com um roxo bem clarinho no topo
              roxoPersonalizado.withOpacity(0.15),
              // Vai ficando branco no meio
              Colors.white,
              // Termina branco em baixo
              Colors.white,
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                
                // --- ALTERAÇÃO 2: Logo com Efeito Flutuante (Sombra e Fundo Branco) ---
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20), // Espaço entre ícone e borda do círculo
                    decoration: BoxDecoration(
                      color: Colors.white, // Fundo branco do círculo
                      shape: BoxShape.circle, // Formato circular
                      boxShadow: [
                        BoxShadow(
                          color: roxoPersonalizado.withOpacity(0.3), // Sombra roxa suave
                          blurRadius: 25, // O quão "espalhada" é a sombra (efeito glow)
                          offset: const Offset(0, 10), // A sombra fica um pouco para baixo
                        )
                      ],
                    ),
                    child: Icon(
                      Icons.query_stats_rounded,
                      size: 70, // Ajustei levemente o tamanho para caber no círculo
                      color: roxoPersonalizado, // Ícone roxo
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                
                Text(
                  "Verificação de Texto",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Faça login para continuar",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: const Color.fromARGB(255, 129, 125, 125),
                      fontSize: 16),
                ),
                const SizedBox(height: 40),

                // --- Campo de E-mail ---
                TextField(
                  controller: viewModel.emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: "E-mail",
                    // Adicionei preenchimento branco para destacar do fundo gradiente
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.email_outlined, color: roxoPersonalizado),
                    
                    // Borda quando o campo NÃO está focado (Borda fina roxa)
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado.withOpacity(0.5), width: 1),
                    ),
                    
                    // Borda quando o campo ESTÁ focado/clicado (Borda mais grossa roxa)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),

                    // Borda padrão
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // --- Campo de Senha ---
                TextField(
                  controller: viewModel.senhaController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Senha",
                    // Adicionei preenchimento branco para destacar do fundo gradiente
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.lock_outline, color: roxoPersonalizado),
                    
                    // Borda quando o campo NÃO está focado
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado.withOpacity(0.5), width: 1),
                    ),
                    
                    // Borda quando o campo ESTÁ focado/clicado
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),

                    // Borda padrão
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                // --- Exibição de Erros ---
                if (viewModel.mensagemErro != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 247, 245, 245),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: const Color.fromARGB(255, 245, 48, 48)
                                .withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              viewModel.mensagemErro!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 24),

                // --- Botão Entrar ---
                viewModel.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                        height: 55, // Altura um pouco maior para toque fácil
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: roxoPersonalizado, 
                            foregroundColor: Colors.white,
                            elevation: 8, // Sombra para combinar com a logo
                            shadowColor: roxoPersonalizado.withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () async {
                            final usuario = await viewModel.login();

                            if (context.mounted && usuario != null) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (ctx) => TelaPrincipal(usuario: usuario),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            "ENTRAR",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),

                const SizedBox(height: 32),

                // --- Link para Cadastro ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Não tem uma conta? ", style: TextStyle(color: Colors.grey[600])),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (ctx) => TelaCadastro()),
                        );
                      },
                      child: Text(
                        "Crie uma agora",
                        style: TextStyle(
                          color: roxoPersonalizado,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}