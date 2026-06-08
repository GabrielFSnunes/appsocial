import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'login_screen.dart';
import 'register_complete_screen.dart'; // <-- IMPORTE A TELA DE CONCLUSÃO

// ─────────────────────────────────────────
//  ENTRY POINT (para testar isolado)
// ─────────────────────────────────────────
void main() => runApp(const _App());

class _App extends StatelessWidget {
  const _App();
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark(),
    home: const RegisterWizardScreen(),
  );
}

// ─────────────────────────────────────────
//  CONSTANTES DE COR / ESTILO
// ─────────────────────────────────────────
const _bg = Color(0xFF050814);
const _card = Color(0xFF0E1018);
const _border = Color(0xFF1E2030);
const _purple = Color(0xFF9B5CF7);
const _purpleDim = Color(0xFF3D2466);
const _white = Colors.white;
const _white54 = Colors.white54;
const _white38 = Colors.white38;

// ─────────────────────────────────────────
//  TELA PRINCIPAL – WIZARD
// ─────────────────────────────────────────
class RegisterWizardScreen extends StatefulWidget {
  const RegisterWizardScreen({super.key});
  @override
  State<RegisterWizardScreen> createState() => _RegisterWizardScreenState();
}

class _RegisterWizardScreenState extends State<RegisterWizardScreen> {
  int _currentStep = 0;

  // ── Step 1 – Dados básicos ──
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  double _passStrength = 0;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;

  // ── Step 2 – Perfil artístico ──
  String _accountType = 'artist';
  final _phoneCtrl = TextEditingController();
  String? _city;
  String? _state;

  // Categorias selecionadas
  Set<String> _selectedSpecialties = {};

  // Para os chips de biografia
  String _bioTextFieldType = 'estilo';
  final _estiloCtrl = TextEditingController();
  final _tecnicasCtrl = TextEditingController();

  // ── Step 3 – Portfólio ──
  String _specialty = 'Ilustrador';
  final _otherSpecialtyCtrl = TextEditingController();
  final _portfolioCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  // ── Step 4 – Preferências ──
  final _priceCtrl = TextEditingController();
  String _workFormat = 'Remoto';
  String _availability = 'Freelancer';

  final List<String> _availableSpecialties = [
    'Ilustrador',
    'Fotógrafo',
    'Designer',
    'Concept Art',
    'Outros',
  ];

  int get _totalSteps => _accountType == 'artist' ? 4 : 2;

  List<String> get _stepLabels => _accountType == 'artist'
      ? ['Dados básicos', 'Perfil artístico', 'Portfólio', 'Preferências']
      : ['Dados básicos', 'Perfil artístico'];

  void _next() {
    if (_currentStep == 0 && !_validateStep1()) {
      return;
    }
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
    } else {
      _submit();
    }
  }

  void _back() {
    if (_currentStep > 0) setState(() => _currentStep--);
  }

  void _submit() {
    // Navegar para a tela de conclusão de cadastro
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const RegisterCompleteScreen(),
      ),
    );
  }

  bool _validateStep1() {
    bool isValid = true;
    if (!_emailCtrl.text.toLowerCase().endsWith('@gmail.com')) {
      setState(() => _emailError = 'O e-mail deve ser @gmail.com');
      isValid = false;
    } else {
      setState(() => _emailError = null);
    }
    if (_passCtrl.text.length < 8) {
      setState(() => _passwordError = 'A senha deve ter pelo menos 8 caracteres');
      isValid = false;
    } else {
      setState(() => _passwordError = null);
    }
    if (_confirmCtrl.text != _passCtrl.text) {
      setState(() => _confirmError = 'As senhas não coincidem');
      isValid = false;
    } else {
      setState(() => _confirmError = null);
    }
    return isValid;
  }

  void _updatePassStrength(String v) {
    double s = 0;
    if (v.length >= 8) s += 0.2;
    if (v.length >= 12) s += 0.2;
    if (RegExp(r'[A-Z]').hasMatch(v)) s += 0.2;
    if (RegExp(r'[0-9]').hasMatch(v)) s += 0.2;
    if (RegExp(r'[!@#\$%^&*]').hasMatch(v)) s += 0.2;
    setState(() => _passStrength = s);
  }

  void _toggleSpecialty(String specialty) {
    setState(() {
      if (_selectedSpecialties.contains(specialty)) {
        _selectedSpecialties.remove(specialty);
      } else {
        _selectedSpecialties.add(specialty);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 8),
                    _buildTitle(),
                    const SizedBox(height: 20),
                    _buildStepper(),
                    const SizedBox(height: 28),
                    _buildCurrentStep(),
                    const SizedBox(height: 24),
                    _buildContinueButton(),
                    const SizedBox(height: 12),
                    _buildBackOrLogin(),
                    const SizedBox(height: 20),
                    _buildArtIcons(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_back_ios_new, color: _white),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'LOGO HERE',
                style: TextStyle(
                  color: _white,
                  fontSize: 16,
                  letterSpacing: 2,
                  decoration: TextDecoration.underline,
                  decorationColor: _white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: 'Criar sua ', style: TextStyle(color: _white)),
              TextSpan(text: 'conta', style: TextStyle(color: _purple)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Junte-se à comunidade de artistas',
          textAlign: TextAlign.center,
          style: TextStyle(color: _white54, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStepper() {
    final labels = _stepLabels;
    final total = _totalSteps;
    return Row(
      children: List.generate(total * 2 - 1, (i) {
        if (i.isOdd) {
          final stepIdx = i ~/ 2;
          final done = _currentStep > stepIdx;
          return Expanded(
            child: Container(height: 2, color: done ? _purple : _border),
          );
        }
        final stepIdx = i ~/ 2;
        final done = _currentStep > stepIdx;
        final active = _currentStep == stepIdx;
        return _StepCircle(
          index: stepIdx + 1,
          label: labels[stepIdx],
          done: done,
          active: active,
        );
      }),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildStep1();
      case 1:
        return _buildStep2();
      case 2:
        return _buildStep3();
      case 3:
        return _buildStep4();
      default:
        return const SizedBox();
    }
  }

  // ══════════ STEP 1 – Dados básicos ══════════
  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('1. Nome completo'),
        _field(controller: _nameCtrl, hint: 'Digite seu nome completo', icon: Icons.person_outline),
        const SizedBox(height: 20),
        _sectionTitle('2. E-mail'),
        _field(
          controller: _emailCtrl,
          hint: 'seuemail@gmail.com',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          errorText: _emailError,
          onChanged: (value) {
            setState(() {
              if (value.toLowerCase().endsWith('@gmail.com')) {
                _emailError = null;
              } else {
                _emailError = 'O e-mail deve terminar com @gmail.com';
              }
            });
          },
        ),
        const SizedBox(height: 20),
        _sectionTitle('3. Senha'),
        _field(
          controller: _passCtrl,
          hint: 'Crie uma senha segura',
          icon: Icons.lock_outline,
          obscure: true,
          onChanged: _updatePassStrength,
          errorText: _passwordError,
        ),
        const SizedBox(height: 8),
        _buildPasswordStrength(),
        const SizedBox(height: 4),
        _infoRow(Icons.shield_outlined, 'Use pelo menos 8 caracteres com letras, números e símbolos.'),
        const SizedBox(height: 20),
        _sectionTitle('4. Confirmar senha'),
        _field(
          controller: _confirmCtrl,
          hint: 'Confirme sua senha',
          icon: Icons.lock_outline,
          obscure: true,
          errorText: _confirmError,
        ),
      ],
    );
  }

  Widget _buildPasswordStrength() {
    String label;
    Color color;
    if (_passStrength <= 0.2) {
      label = 'Fraca';
      color = Colors.red;
    } else if (_passStrength <= 0.4) {
      label = 'Razoável';
      color = Colors.orange;
    } else if (_passStrength <= 0.6) {
      label = 'Boa';
      color = Colors.yellow;
    } else if (_passStrength <= 0.8) {
      label = 'Forte';
      color = Colors.lightGreen;
    } else {
      label = 'Muito forte';
      color = Colors.green;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: 'Força da senha: ',
            style: const TextStyle(color: _white54, fontSize: 13),
            children: [TextSpan(text: label, style: TextStyle(color: color, fontWeight: FontWeight.bold))],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: List.generate(5, (i) {
            final filled = _passStrength > i * 0.2;
            return Expanded(
              child: Container(
                margin: const EdgeInsets.only(right: 4),
                height: 4,
                decoration: BoxDecoration(
                  color: filled ? color : _border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  // ══════════ STEP 2 – Perfil artístico (COMPLETO E FUNCIONANDO) ══════════
  Widget _buildStep2() {
    final List<String> cidades = [
      'São Paulo', 'Rio de Janeiro', 'Belo Horizonte', 'Brasília', 'Salvador',
      'Fortaleza', 'Recife', 'Porto Alegre', 'Curitiba', 'Manaus', 'Goiânia',
      'Belém', 'Vitória', 'Natal', 'João Pessoa'
    ];
    final List<String> estados = [
      'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'DF', 'ES', 'GO', 'MA',
      'MT', 'MS', 'MG', 'PA', 'PB', 'PR', 'PE', 'PI', 'RJ', 'RN',
      'RS', 'RO', 'RR', 'SC', 'SP', 'SE', 'TO'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('1. Tipo de conta'),
        const Text('Como você vai usar o app?', style: TextStyle(color: _white54, fontSize: 13)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _accountTypeCard(
                value: 'artist',
                icon: Icons.brush_outlined,
                title: 'Sou Artista',
                subtitle: 'Quero mostrar meu trabalho\ne me conectar com oportunidades',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _accountTypeCard(
                value: 'client',
                icon: Icons.work_outline,
                title: 'Quero Contratar',
                subtitle: 'Quero encontrar artistas\ne contratar para projetos',
              ),
            ),
          ],
        ),
        if (_accountType == 'artist') ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(12)),
            child: const Row(
              children: [
                Icon(Icons.palette_outlined, color: _purple, size: 20),
                SizedBox(width: 8),
                Expanded(child: Text('Com a conta de artista, você poderá:', style: TextStyle(color: _white, fontSize: 13))),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _BenefitItem(icon: Icons.image_outlined, label: 'Publicar suas artes'),
              _BenefitItem(icon: Icons.mail_outline, label: 'Receber propostas'),
              _BenefitItem(icon: Icons.work_outline, label: 'Encontrar vagas'),
            ],
          ),
        ],
        const SizedBox(height: 20),
        _sectionTitle('2. Telefone / WhatsApp'),
        _phoneField(),
        const SizedBox(height: 4),
        const Text('Usaremos para contato e notificações importantes.', style: TextStyle(color: _white38, fontSize: 12)),
        const SizedBox(height: 20),
        _sectionTitle('3. Cidade / Estado'),
        Row(
          children: [
            Expanded(
              child: _dropdown('Sua cidade', Icons.location_on_outlined, (v) => setState(() => _city = v), cidades, selectedValue: _city),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _dropdown('Seu estado', Icons.map_outlined, (v) => setState(() => _state = v), estados, selectedValue: _state),
            ),
          ],
        ),
      ],
    );
  }

  Widget _accountTypeCard({
    required String value,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final selected = _accountType == value;
    return GestureDetector(
      onTap: () => setState(() {
        _accountType = value;
        if (value == 'client' && _currentStep > 1) _currentStep = 1;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? _purpleDim.withOpacity(0.3) : _card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? _purple : _border, width: selected ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              Icon(selected ? Icons.check_circle : Icons.radio_button_unchecked, color: selected ? _purple : _white38, size: 18),
            ]),
            const SizedBox(height: 8),
            Icon(icon, color: _white54, size: 28),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: _white, fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: _white38, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _phoneField() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(18), border: Border.all(color: _border)),
      child: TextField(
        controller: _phoneCtrl,
        keyboardType: TextInputType.phone,
        style: const TextStyle(color: _white, fontSize: 14),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, _PhoneNumberFormatter()],
        decoration: const InputDecoration(
          hintText: '(00) 00000-0000',
          hintStyle: TextStyle(color: _white38, fontSize: 13),
          prefixIcon: Icon(Icons.phone_outlined, color: _white54, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _dropdown(String hint, IconData icon, ValueChanged<String?> onChanged, List<String> items, {String? selectedValue}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(18), border: Border.all(color: _border)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          isExpanded: true,
          dropdownColor: _card,
          hint: Row(
            children: [
              Icon(icon, color: _white54, size: 16),
              const SizedBox(width: 6),
              Flexible(child: Text(hint, style: const TextStyle(color: _white38, fontSize: 12), overflow: TextOverflow.ellipsis)),
            ],
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: _white54, size: 20),
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item, style: const TextStyle(color: _white, fontSize: 13)));
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ══════════ STEP 3 – Portfólio ══════════
  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('1. Especialidade / Categoria'),
        const Text(
          'Selecione suas especialidades (pode escolher mais de uma)',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _availableSpecialties.map((specialty) {
            final isSelected = _selectedSpecialties.contains(specialty);
            return FilterChip(
              label: Text(specialty),
              selected: isSelected,
              onSelected: (_) => _toggleSpecialty(specialty),
              backgroundColor: _card,
              selectedColor: _purpleDim,
              checkmarkColor: _purple,
              labelStyle: TextStyle(color: isSelected ? _white : _white54),
              side: BorderSide(color: isSelected ? _purple : _border),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        _field(
          controller: _otherSpecialtyCtrl,
          hint: 'Outras especialidades (opcional)',
          icon: Icons.label_outline,
        ),
        const SizedBox(height: 20),
        _sectionTitle('2. Link do Portfólio Externo'),
        const Text(
          'Compartilhe seu trabalho com o mundo!',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 10),
        _field(
          controller: _portfolioCtrl,
          hint: 'https://seuportfolio.com/seuperfil ou @instagram',
          icon: Icons.link,
        ),
        const SizedBox(height: 4),
        const Text(
          'Ex.: linkportfolio ou instagram.com/@seuperfil',
          style: TextStyle(color: _white38, fontSize: 12),
        ),
        const SizedBox(height: 8),
        _tipBox(
          'Adicionar um link ajuda outros artistas e clientes a conhecerem melhor o seu trabalho.',
        ),
        const SizedBox(height: 20),
        _sectionTitle('3. Mini biografia'),
        const Text(
          'Conte um pouco sobre você e sua jornada artística.',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _border),
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.edit, color: _white54, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _bioCtrl,
                      maxLines: 4,
                      maxLength: 300,
                      style: const TextStyle(color: _white, fontSize: 14),
                      decoration: const InputDecoration(
                        hintText: 'Fale sobre sua trajetória, inspirações, técnicas que você usa, projetos que já trabalhou...',
                        hintStyle: TextStyle(color: _white38, fontSize: 13),
                        border: InputBorder.none,
                        counterText: '',
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              Text(
                '${_bioCtrl.text.length}/300',
                style: const TextStyle(color: _white38, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _sectionTitle('Estilo e Técnicas'),
        const Text(
          'Clique nos botões abaixo para adicionar informações',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _bioTypeButton('Estilo', _bioTextFieldType == 'estilo'),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _bioTypeButton('Técnicas', _bioTextFieldType == 'tecnicas'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (_bioTextFieldType == 'estilo')
          _field(
            controller: _estiloCtrl,
            hint: 'Ex: Realista, Abstrato, Minimalista...',
            icon: Icons.style,
          )
        else
          _field(
            controller: _tecnicasCtrl,
            hint: 'Ex: Aquarela, Digital, Óleo sobre tela...',
            icon: Icons.brush,
          ),
      ],
    );
  }

  Widget _bioTypeButton(String label, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() {
        _bioTextFieldType = label == 'Estilo' ? 'estilo' : 'tecnicas';
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? _purpleDim.withOpacity(0.3) : _card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? _purple : _border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? _white : _white54,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  // ══════════ STEP 4 – Preferências ══════════
  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('1. Pretensão de valor por hora ou projeto'),
        const Text(
          'Isso nos ajuda a te conectar com oportunidades compatíveis.',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 10),
        _field(
          controller: _priceCtrl,
          hint: 'Ex.: R\$ 80/h ou R\$ 2.000 por projeto',
          icon: Icons.label_outline,
        ),
        const SizedBox(height: 6),
        const Text(
          'Você pode alterar isso depois.',
          style: TextStyle(color: _white38, fontSize: 12),
        ),
        const SizedBox(height: 8),
        _tipBox(
          'Dica: seja realista! Isso melhora suas chances de ser encontrado.',
        ),
        const SizedBox(height: 24),
        _sectionTitle('2. Formato de trabalho'),
        const Text(
          'Como você costuma trabalhar?',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _optionCard(
                icon: Icons.brush_outlined,
                title: 'Remoto',
                subtitle: 'Trabalho 100% online',
                group: 'format',
                value: 'Remoto',
                selected: _workFormat,
                onTap: (v) => setState(() => _workFormat = v),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _optionCard(
                icon: Icons.apartment_outlined,
                title: 'Presencial',
                subtitle: 'Trabalho no local',
                group: 'format',
                value: 'Presencial',
                selected: _workFormat,
                onTap: (v) => setState(() => _workFormat = v),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _optionCard(
                icon: Icons.devices_outlined,
                title: 'Híbrido',
                subtitle: 'Parte online, parte presencial',
                group: 'format',
                value: 'Híbrido',
                selected: _workFormat,
                onTap: (v) => setState(() => _workFormat = v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _infoRow(
          Icons.shield_outlined,
          'Essas informações são visíveis apenas para clientes e oportunidades.',
        ),
        const SizedBox(height: 24),
        _sectionTitle('3. Disponibilidade'),
        const Text(
          'Qual o seu tipo de disponibilidade atual?',
          style: TextStyle(color: _white54, fontSize: 13),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _optionCard(
                icon: Icons.person_outline,
                title: 'Freelancer',
                subtitle: 'Projetos sob demanda',
                group: 'avail',
                value: 'Freelancer',
                selected: _availability,
                onTap: (v) => setState(() => _availability = v),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _optionCard(
                icon: Icons.access_time_outlined,
                title: 'Tempo integral',
                subtitle: 'Disponibilidade em período integral',
                group: 'avail',
                value: 'Tempo integral',
                selected: _availability,
                onTap: (v) => setState(() => _availability = v),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _optionCard(
                icon: Icons.brightness_medium_outlined,
                title: 'Meio período',
                subtitle: 'Disponibilidade parcial',
                group: 'avail',
                value: 'Meio período',
                selected: _availability,
                onTap: (v) => setState(() => _availability = v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (_availability == 'Tempo integral')
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _purpleDim.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '💼 Disponível para oportunidades de tempo integral',
                style: TextStyle(color: _white54, fontSize: 12),
              ),
            ),
          ),
      ],
    );
  }

  Widget _optionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String group,
    required String value,
    required String selected,
    required ValueChanged<String> onTap,
  }) {
    final isSelected = selected == value;
    return GestureDetector(
      onTap: () => onTap(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? _purpleDim.withOpacity(0.3) : _card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? _purple : _border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: _white54, size: 22),
                Icon(
                  isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                  color: isSelected ? _purple : _white38,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: _white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(color: _white38, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    final isLast = _currentStep == _totalSteps - 1;
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _next,
        style: ElevatedButton.styleFrom(
          backgroundColor: _purple,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(isLast ? 'Criar conta' : 'Continuar', style: const TextStyle(fontSize: 16, color: _white, fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, color: _white),
          ],
        ),
      ),
    );
  }

Widget _buildBackOrLogin() {
  if (_currentStep == 0) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Já tem uma conta? ', style: TextStyle(color: _white54)),
        GestureDetector(
          onTap: () {
            // Navegar para a tela de login
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginScreen(), // sua tela de login
              ),
            );
          },
          child: const Text(
            'Entrar',
            style: TextStyle(color: _purple, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
  return Center(
    child: TextButton(
      onPressed: _back,
      child: const Text(
        'Voltar',
        style: TextStyle(color: _purple, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget _buildArtIcons() {
  return Container(
    width: double.infinity,
    height: 120,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      image: const DecorationImage(
        image: AssetImage('assets/images/cadastro.png'), // coloque o nome do seu arquivo
        fit: BoxFit.cover,
      ),
    ),
  );
}

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(color: _white, fontSize: 17, fontWeight: FontWeight.bold)),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    TextInputType? keyboardType,
    ValueChanged<String>? onChanged,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          style: const TextStyle(color: _white),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: _white38, fontSize: 13),
            prefixIcon: Icon(icon, color: _white54, size: 20),
            filled: true,
            fillColor: _card,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: _border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: _border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: _purple)),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: Colors.red)),
            errorText: errorText,
            errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _tipBox(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: _purpleDim.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _purple.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.star_border, color: _purple, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: _white54, fontSize: 12))),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: _white38, size: 14),
        const SizedBox(width: 6),
        Expanded(child: Text(text, style: const TextStyle(color: _white38, fontSize: 12))),
      ],
    );
  }
}

// Formatador de telefone
class _PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (text.length > 11) text = text.substring(0, 11);
    String formatted = '';
    if (text.isEmpty) {
      formatted = '';
    } else if (text.length <= 2) {
      formatted = text;
    } else if (text.length <= 6) {
      formatted = '(${text.substring(0, 2)}) ${text.substring(2)}';
    } else if (text.length <= 10) {
      formatted = '(${text.substring(0, 2)}) ${text.substring(2, 6)}-${text.substring(6)}';
    } else {
      formatted = '(${text.substring(0, 2)}) ${text.substring(2, 7)}-${text.substring(7, 11)}';
    }
    return TextEditingValue(text: formatted, selection: TextSelection.collapsed(offset: formatted.length));
  }
}

// Step Circle
class _StepCircle extends StatelessWidget {
  final int index;
  final String label;
  final bool done;
  final bool active;
  const _StepCircle({required this.index, required this.label, required this.done, required this.active});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: (done || active) ? _purple : Colors.transparent,
            border: Border.all(color: (done || active) ? _purple : _border, width: 2),
          ),
          child: Center(
            child: done
                ? const Icon(Icons.check, color: _white, size: 16)
                : Text('$index', style: TextStyle(color: active ? _white : _white38, fontSize: 13, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: active ? _purple : _white38, fontSize: 10)),
      ],
    );
  }
}

// Benefit Item
class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _BenefitItem({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: _purple, size: 24),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: _white54, fontSize: 11)),
      ],
    );
  }
}