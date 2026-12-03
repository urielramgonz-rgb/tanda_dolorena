import 'package:flutter/material.dart';

import '../logica/resultado_aportacion.dart';
import '../logica/resultado_cierre.dart';
import '../logica/servicio_tanda.dart';
import '../modelos/participante.dart';
import '../modelos/tanda.dart';

class TandaScreen extends StatefulWidget {
  const TandaScreen({super.key});

  @override
  State<TandaScreen> createState() => _TandaScreenState();
}

class _TandaScreenState extends State<TandaScreen> {
  late final Tanda _tanda;
  late final ServicioTanda _servicio;

  @override
  void initState() {
    super.initState();
    _tanda = Tanda(
      participantes: [
        Participante(id: 'p1', nombre: 'Ana'),
        Participante(id: 'p2', nombre: 'Beto'),
        Participante(id: 'p3', nombre: 'Carla'),
        Participante(id: 'p4', nombre: 'Diego'),
      ],
      ordenTurnos: ['p1', 'p2', 'p3', 'p4'],
      montoAportacion: 200,
    );
    _servicio = ServicioTanda(_tanda);
  }

  void _aportar(String idParticipante) {
    final resultado = _servicio.registrarAportacion(idParticipante);
    if (resultado == ResultadoAportacion.registrada) {
      setState(() {});
    }
  }

  void _cerrarRonda() {
    final cierre = _servicio.cerrarRondaYAvanzar();
    if (cierre.resultado == ResultadoCierre.faltanAportaciones) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Todavía faltan vecinos por aportar.')),
      );
      return;
    }
    if (cierre.resultado != ResultadoCierre.rondaCerrada ||
        cierre.beneficiario == null) {
      return;
    }

    setState(() {});
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'beneficiario',
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (context, animation, secondaryAnimation) =>
          const SizedBox.shrink(),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.elasticOut),
          child: FadeTransition(
            opacity: animation,
            child: AlertDialog(
              title: const Text('Turno entregado'),
              content: Text(
                'Le tocó a ${cierre.beneficiario!.nombre} esta ronda.',
              ),
              actions: [
                TextButton(
                  key: const ValueKey('cerrar-dialogo'),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cerrar'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalAportado = _tanda.aportacionesRondaActual.length;
    final totalParticipantes = _tanda.participantes.length;
    final totalTurnos = _tanda.ordenTurnos.length;
    final tandaTerminada = _servicio.haTerminado();
    final progreso = tandaTerminada
        ? 1.0
        : totalParticipantes == 0
        ? 0.0
        : totalAportado / totalParticipantes;

    return Scaffold(
      appBar: AppBar(title: const Text('Tanda Doloreña')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            tandaTerminada
                ? 'Tanda completada'
                : 'Ronda actual: ${_tanda.turnoActual + 1} de $totalTurnos',
            key: const ValueKey('ronda-actual'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            key: const ValueKey('progreso-aportaciones'),
            tween: Tween<double>(begin: 0, end: progreso),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            builder: (context, valor, _) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: valor, minHeight: 10),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            tandaTerminada
                ? '$totalTurnos de $totalTurnos vecinos ya recibieron su turno'
                : '$totalAportado de $totalParticipantes vecinos ya aportaron',
          ),
          const SizedBox(height: 20),
          ..._tanda.participantes.map(_construirParticipante),
          if (!tandaTerminada) ...[
            const SizedBox(height: 20),
            ElevatedButton.icon(
              key: const ValueKey('cerrar-ronda'),
              onPressed: _cerrarRonda,
              icon: const Icon(Icons.emoji_events),
              label: const Text('Cerrar ronda y entregar turno'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _construirParticipante(Participante participante) {
    final tandaTerminada = _servicio.haTerminado();
    final esTurnoActual =
        !tandaTerminada &&
        _tanda.ordenTurnos[_tanda.turnoActual] == participante.id;
    final yaAporto = _tanda.aportacionesRondaActual.contains(participante.id);
    final yaRecibioTurno = participante.yaRecibioTurno;

    return AnimatedContainer(
      key: ValueKey('participante-${participante.id}'),
      duration: const Duration(milliseconds: 400),
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: esTurnoActual ? Colors.amber.shade100 : Colors.grey.shade100,
        border: Border.all(
          color: esTurnoActual ? Colors.amber : Colors.grey.shade300,
          width: esTurnoActual ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            yaRecibioTurno ? Icons.check_circle : Icons.person,
            color: yaRecibioTurno ? Colors.green : Colors.indigo,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              participante.nombre,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          if (esTurnoActual)
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Text(
                'Turno actual',
                style: TextStyle(color: Colors.deepOrange, fontSize: 12),
              ),
            ),
          OutlinedButton(
            key: ValueKey('aportar-${participante.id}'),
            onPressed: yaAporto || tandaTerminada
                ? null
                : () => _aportar(participante.id),
            child: Text(yaAporto ? 'Aportó' : 'Aportar'),
          ),
        ],
      ),
    );
  }
}
