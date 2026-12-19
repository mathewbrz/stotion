import 'package:flutter/widgets.dart';

/// Curvas e durações de movimento do app (skill `animate` do repo de skills).
abstract final class Movimento {
  /// Ease-out forte para entradas e saídas: cubic-bezier(0.23, 1, 0.32, 1).
  static const Curve saida = Cubic(0.23, 1.0, 0.32, 1.0);

  /// Ease-in-out forte para movimento em tela: cubic-bezier(0.77, 0, 0.175, 1).
  static const Curve entradaSaida = Cubic(0.77, 0.0, 0.175, 1.0);

  /// Feedback de toque (100–160 ms).
  static const Duration duracaoToque = Duration(milliseconds: 120);

  /// Transições de estado: cor, ícone, acordeão (abaixo de 300 ms).
  static const Duration duracaoEstado = Duration(milliseconds: 180);

  /// Entrada de cada seção na montagem da tela.
  static const Duration duracaoEntrada = Duration(milliseconds: 260);

  /// Cabeçalho letra por letra.
  static const Duration passoLetra = Duration(milliseconds: 20);
  static const Duration duracaoLetra = Duration(milliseconds: 180);
}

/// Movimento reduzido pedido pelo sistema.
bool movimentoReduzido(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// Progresso de uma etapa que começa em [atraso] e dura [duracao].
double _progresso(int micros, int atraso, int duracao) {
  if (duracao <= 0) return 1;
  return ((micros - atraso) / duracao).clamp(0.0, 1.0);
}

/// Entrada de seção: fade + subida curta. Com movimento reduzido, mantém o
/// mesmo tempo, mas só faz o fade (sem deslocamento).
class EntradaSuave extends StatefulWidget {
  const EntradaSuave({
    super.key,
    required this.child,
    this.atraso = Duration.zero,
    this.duracao = Movimento.duracaoEntrada,
    this.deslocamento = 8,
  });

  final Widget child;
  final Duration atraso;
  final Duration duracao;
  final double deslocamento;

  @override
  State<EntradaSuave> createState() => _EntradaSuaveState();
}

class _EntradaSuaveState extends State<EntradaSuave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controlador;
  late final int _totalMicros;

  @override
  void initState() {
    super.initState();
    final total = widget.atraso + widget.duracao;
    _totalMicros = total.inMicroseconds;
    _controlador = AnimationController(
      vsync: this,
      duration: total == Duration.zero ? const Duration(milliseconds: 1) : total,
    )..forward();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_totalMicros == 0) return widget.child;
    final reduzido = movimentoReduzido(context);
    return AnimatedBuilder(
      animation: _controlador,
      child: widget.child,
      builder: (context, child) {
        final micros = (_controlador.value * _totalMicros).round();
        final t = _progresso(
          micros,
          widget.atraso.inMicroseconds,
          widget.duracao.inMicroseconds,
        );
        final eased = Movimento.saida.transform(t);
        return Opacity(
          opacity: eased,
          child: reduzido
              ? child!
              : Transform.translate(
                  offset: Offset(0, widget.deslocamento * (1 - eased)),
                  child: child,
                ),
        );
      },
    );
  }
}

/// Fade curto ao montar (conteúdo de acordeão, troca de período).
class Aparecer extends StatefulWidget {
  const Aparecer({super.key, required this.child, this.deslocamento = 4});

  final Widget child;
  final double deslocamento;

  @override
  State<Aparecer> createState() => _AparecerState();
}

class _AparecerState extends State<Aparecer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = AnimationController(
      vsync: this,
      duration: Movimento.duracaoEstado,
    )..forward();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduzido = movimentoReduzido(context);
    return AnimatedBuilder(
      animation: _controlador,
      child: widget.child,
      builder: (context, child) {
        final eased = Movimento.saida.transform(_controlador.value);
        return Opacity(
          opacity: eased,
          child: reduzido
              ? child!
              : Transform.translate(
                  offset: Offset(0, widget.deslocamento * (1 - eased)),
                  child: child,
                ),
        );
      },
    );
  }
}

/// Trecho de texto com estilo próprio para [TextoLetraPorLetra].
class TrechoTexto {
  const TrechoTexto(this.texto, this.estilo);

  final String texto;
  final TextStyle estilo;
}

class _Letra {
  const _Letra(this.caractere, this.estilo);

  final String caractere;
  final TextStyle estilo;
}

/// Revela o texto letra por letra (fade por caractere, sem mover o layout).
/// O texto completo já existe para leitores de tela e para a largura da linha.
class TextoLetraPorLetra extends StatefulWidget {
  const TextoLetraPorLetra(
    this.trechos, {
    super.key,
    this.atraso = Duration.zero,
    this.passo = Movimento.passoLetra,
    this.duracaoLetra = Movimento.duracaoLetra,
    this.maxLines,
    this.overflow,
  });

  final List<TrechoTexto> trechos;
  final Duration atraso;
  final Duration passo;
  final Duration duracaoLetra;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  State<TextoLetraPorLetra> createState() => _TextoLetraPorLetraState();
}

class _TextoLetraPorLetraState extends State<TextoLetraPorLetra>
    with SingleTickerProviderStateMixin {
  late final List<_Letra> _letras;
  late final AnimationController _controlador;
  late final int _totalMicros;

  @override
  void initState() {
    super.initState();
    _letras = [
      for (final trecho in widget.trechos)
        for (final rune in trecho.texto.runes)
          _Letra(String.fromCharCode(rune), trecho.estilo),
    ];
    final passos = _letras.isEmpty
        ? 0
        : widget.passo.inMicroseconds * (_letras.length - 1);
    final total = widget.atraso +
        Duration(microseconds: passos) +
        widget.duracaoLetra;
    _totalMicros = total.inMicroseconds;
    _controlador = AnimationController(
      vsync: this,
      duration: total == Duration.zero ? const Duration(milliseconds: 1) : total,
    )..forward();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_letras.isEmpty) return const SizedBox.shrink();
    final reduzido = movimentoReduzido(context);
    return AnimatedBuilder(
      animation: _controlador,
      builder: (context, _) {
        final micros = (_controlador.value * _totalMicros).round();
        final spans = <InlineSpan>[];
        for (var i = 0; i < _letras.length; i++) {
          final letra = _letras[i];
          final inicio = reduzido
              ? widget.atraso.inMicroseconds
              : widget.atraso.inMicroseconds +
                  widget.passo.inMicroseconds * i;
          final duracao = reduzido
              ? _totalMicros - widget.atraso.inMicroseconds
              : widget.duracaoLetra.inMicroseconds;
          final eased = Movimento.saida.transform(
            _progresso(micros, inicio, duracao),
          );
          final cor = letra.estilo.color ?? const Color(0xFFFFFFFF);
          spans.add(
            TextSpan(
              text: letra.caractere,
              style: letra.estilo.copyWith(
                color: cor.withValues(alpha: cor.a * eased),
              ),
            ),
          );
        }
        return Text.rich(
          TextSpan(children: spans),
          maxLines: widget.maxLines,
          overflow: widget.overflow,
        );
      },
    );
  }
}
