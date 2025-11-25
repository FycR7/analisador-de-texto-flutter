import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:intl/intl.dart';
import '../viewmodels/cadastro_viewmodel.dart';

class TelaCadastro extends StatelessWidget {
  // A chave do formulário fica na View para validar campos visuais (vazio/nulo)
  final _formKey = GlobalKey<FormState>();
  
  // Máscara de CPF
  final maskCpf = MaskTextInputFormatter(
      mask: '###.###.###-##', 
      filter: {"#": RegExp(r'[0-9]')}
  );

  @override
  Widget build(BuildContext context) {
    // Conecta a Tela ao ViewModel
    final viewModel = Provider.of<CadastroViewModel>(context);

    // --- COR ROXA PERSONALIZADA (Para manter consistência com Login/Home) ---
    final roxoPersonalizado = const Color.fromARGB(255, 140, 67, 207);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: roxoPersonalizado, // Fundo Roxo
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white), // Seta de voltar Branca
        title: const Text(
          "Cadastro de Usuário",
          style: TextStyle(
            color: Colors.white, // Texto Branco
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // --- ALTERAÇÃO: Container com Gradiente de Fundo ---
      body: Container(
        height: MediaQuery.of(context).size.height, // Garante que o fundo ocupe a tela toda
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            // Atualiza o estado do botão "Cadastrar" a cada letra digitada
            onChanged: () => viewModel.atualizarEstado(), 
            child: Column(
              children: [
                const SizedBox(height: 10),
                // --- Nome Completo ---
                TextFormField(
                  controller: viewModel.nomeController,
                  decoration: InputDecoration(
                    labelText: "Nome Completo",
                    filled: true, // Fundo branco para destacar
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.person_outline, color: roxoPersonalizado),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Nome obrigatório";
                    if (value.trim().split(' ').length < 2) return "Digite nome e sobrenome";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // --- CPF ---
                TextFormField(
                  controller: viewModel.cpfController,
                  inputFormatters: [maskCpf],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "CPF",
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.badge_outlined, color: roxoPersonalizado),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? "CPF obrigatório" : null,
                ),
                const SizedBox(height: 16),

                // --- Data de Nascimento ---
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white, // Fundo branco
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    leading: Icon(Icons.calendar_today, color: roxoPersonalizado),
                    title: Text(
                      viewModel.dataNascimento == null
                          ? "Selecione Data de Nascimento"
                          : "Data: ${DateFormat('dd/MM/yyyy').format(viewModel.dataNascimento!)}",
                      style: const TextStyle(color: Colors.black87),
                    ),
                    onTap: () async {
                      final now = DateTime.now();
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: now.subtract(const Duration(days: 365 * 18)), 
                        firstDate: DateTime(1900),
                        lastDate: now,
                        builder: (context, child) {
                          return Theme(
                            data: Theme.of(context).copyWith(
                              colorScheme: ColorScheme.light(primary: roxoPersonalizado),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (picked != null) {
                        viewModel.setDataNascimento(picked);
                      }
                    },
                  ),
                ),
                if (viewModel.dataNascimento == null)
                  Padding(
                    padding: const EdgeInsets.only(left: 12, top: 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Data obrigatória", style: TextStyle(color: Colors.red[700], fontSize: 12)),
                    ),
                  ),
                const SizedBox(height: 16),

                // --- E-mail ---
                TextFormField(
                  controller: viewModel.emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: "E-mail",
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.email_outlined, color: roxoPersonalizado),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || !value.contains('@')) return "E-mail inválido";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // --- Senha ---
                TextFormField(
                  controller: viewModel.senhaController,
                  obscureText: !viewModel.senhaVisivel, 
                  onChanged: (value) => viewModel.validarSenha(value), 
                  decoration: InputDecoration(
                    labelText: "Senha",
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.lock_outline, color: roxoPersonalizado),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(viewModel.senhaVisivel ? Icons.visibility : Icons.visibility_off),
                      onPressed: viewModel.toggleSenhaVisibilidade,
                    ),
                  ),
                ),
                
                const SizedBox(height: 12),
                // Validador Visual (Checklist)
                _buildPasswordRequirement("Letra Maiúscula (A-Z)", viewModel.temMaiuscula),
                _buildPasswordRequirement("Letra Minúscula (a-z)", viewModel.temMinuscula),
                _buildPasswordRequirement("Número (0-9)", viewModel.temNumero),
                _buildPasswordRequirement("Caractere Especial (!@#...)", viewModel.temEspecial),
                
                const SizedBox(height: 16),

                // --- Confirmação de Senha ---
                TextFormField(
                  controller: viewModel.confirmaSenhaController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Confirmar Senha",
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.lock_reset, color: roxoPersonalizado),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: roxoPersonalizado, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value != viewModel.senhaController.text) return "As senhas não coincidem";
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // --- Botão Cadastrar ---
                viewModel.isLoading
                    ? Center(child: CircularProgressIndicator(color: roxoPersonalizado))
                    : SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: roxoPersonalizado,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                          ),
                          // O botão só habilita se isFormValid for true
                          onPressed: viewModel.isFormValid
                              ? () async {
                                  bool sucesso = await viewModel.cadastrar();
                                  if (sucesso) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Cadastro realizado com sucesso!"),
                                          backgroundColor: Colors.green,
                                        ));
                                    Navigator.pop(context); // Volta para Login
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(viewModel.msgErro ?? "Erro ao cadastrar"),
                                        backgroundColor: Colors.red,
                                      )
                                    );
                                  }
                                }
                              : null, 
                          child: const Text("CADASTRAR", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ),
                      ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para os itens da senha
  Widget _buildPasswordRequirement(String text, bool met) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(
            met ? Icons.check_circle : Icons.circle_outlined, 
            color: met ? Colors.green : Colors.grey, 
            size: 18
          ),
          const SizedBox(width: 8),
          Text(
            text, 
            style: TextStyle(
              color: met ? Colors.green[700] : Colors.grey[600],
              fontWeight: met ? FontWeight.bold : FontWeight.normal,
              fontSize: 12
            )
          ),
        ],
      ),
    );
  }
}