import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../services/database_service.dart';

class CadastroViewModel extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();

  // Controladores de Texto
  final nomeController = TextEditingController();
  final cpfController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmaSenhaController = TextEditingController();

  // Estado da Data de Nascimento
  DateTime? _dataNascimento;
  DateTime? get dataNascimento => _dataNascimento;

  // Estado de Visibilidade da Senha
  bool _senhaVisivel = false;
  bool get senhaVisivel => _senhaVisivel;

  // Estados de Validação da Senha (Visual)
  bool temMaiuscula = false;
  bool temMinuscula = false;
  bool temNumero = false;
  bool temEspecial = false;

  // Estado de Carregamento e Erro
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _msgErro;
  String? get msgErro => _msgErro;

  // ---------------------------------------------------------------------------
  // LÓGICA DE VALIDAÇÃO
  // ---------------------------------------------------------------------------

  // Verifica se o formulário está inteiramente válido para habilitar o botão
  bool get isFormValid =>
      nomeController.text.trim().split(' ').length >= 2 && // Nome + Sobrenome
      cpfController.text.isNotEmpty &&
      _dataNascimento != null &&
      emailController.text.contains('@') &&
      // Regras de Senha
      temMaiuscula &&
      temMinuscula &&
      temNumero &&
      temEspecial &&
      // Confirmação
      senhaController.text == confirmaSenhaController.text;

  // Alterna o ícone de olho na senha
  void toggleSenhaVisibilidade() {
    _senhaVisivel = !_senhaVisivel;
    notifyListeners();
  }

  // Define a data escolhida no DatePicker
  void setDataNascimento(DateTime data) {
    _dataNascimento = data;
    notifyListeners();
  }

  // Validação em tempo real da senha (RegEx)
  void validarSenha(String value) {
    temMaiuscula = value.contains(RegExp(r'[A-Z]'));
    temMinuscula = value.contains(RegExp(r'[a-z]'));
    temNumero = value.contains(RegExp(r'[0-9]'));
    temEspecial = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    
    notifyListeners(); // Atualiza a UI (Checkboxes/Ícones)
  }

  // Chamado no onChanged dos campos para atualizar o estado do botão "Cadastrar"
  void atualizarEstado() {
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // LÓGICA DE CADASTRO (Integração com Hive)
  // ---------------------------------------------------------------------------

  Future<bool> cadastrar() async {
    // Dupla verificação de segurança
    if (!isFormValid) return false;

    _isLoading = true;
    _msgErro = null; // Limpa erros anteriores
    notifyListeners();

    try {
      final novoUsuario = Usuario(
        nome: nomeController.text.trim(),
        cpf: cpfController.text.trim(),
        dataNascimento: _dataNascimento!.toIso8601String(),
        email: emailController.text.trim(),
        senha: senhaController.text,
      );

      // Chama o serviço (Hive)
      // Se o email já existir, o serviço lançará uma Exception
      await _dbService.cadastrarUsuario(novoUsuario);

      _isLoading = false;
      notifyListeners();
      return true; // Sucesso

    } catch (e) {
      // Captura erros do Hive (ex: Email duplicado)
      // Removemos o prefixo "Exception: " para ficar bonito na UI
      _msgErro = e.toString().replaceAll("Exception: ", "");
      
      _isLoading = false;
      notifyListeners();
      return false; // Falha
    }
  }
}