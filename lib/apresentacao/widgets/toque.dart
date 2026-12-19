import 'package:flutter/widgets.dart';

import 'animacoes.dart';

/// Área de toque com rótulo para leitor de tela e leve feedback de pressão.
class Toque extends StatefulWidget {
  const Toque({super.key, required this.child, this.onTap, this.rotulo});

  final Widget child;
  final VoidCallback? onTap;
  final String? rotulo;

  @override
  State<Toque> createState() => _ToqueState();
}

class _ToqueState extends State<Toque> {
  bool _pressionado = false;

  void _definirPressao(bool valor) {
    if (!mounted || _pressionado == valor) return;
    setState(() => _pressionado = valor);
  }

  @override
  Widget build(BuildContext context) {
    final ativo = widget.onTap != null;
    final escala = _pressionado && !movimentoReduzido(context) ? 0.97 : 1.0;
    return Semantics(
      button: ativo,
      label: widget.rotulo,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: ativo ? (_) => _definirPressao(true) : null,
        onTapUp: ativo ? (_) => _definirPressao(false) : null,
        onTapCancel: ativo ? () => _definirPressao(false) : null,
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: escala,
          duration: Movimento.duracaoToque,
          curve: Movimento.saida,
          child: widget.child,
        ),
      ),
    );
  }
}
