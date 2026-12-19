import 'package:flutter/widgets.dart';

/// Área de toque com rótulo para leitor de tela.
class Toque extends StatelessWidget {
  const Toque({super.key, required this.child, this.onTap, this.rotulo});

  final Widget child;
  final VoidCallback? onTap;
  final String? rotulo;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      label: rotulo,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: child,
      ),
    );
  }
}
