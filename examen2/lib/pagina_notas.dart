import 'package:flutter/material.dart';

class PaginaNotas extends StatefulWidget {
  const PaginaNotas({super.key});

  @override
  State<PaginaNotas> createState() => _PaginaNotasState();
}

class _PaginaNotasState extends State<PaginaNotas> {
  final TextEditingController _n1Ctrl = TextEditingController();
  final TextEditingController _n2Ctrl = TextEditingController();
  final TextEditingController _n3Ctrl = TextEditingController();
  final TextEditingController _notaMinimaCtrl = TextEditingController(text: '7');

  String _promedio = '0.00';
  String _condicion = '';

  void _calcularNotas() {
    double n1 = double.tryParse(_n1Ctrl.text) ?? 0;
    double n2 = double.tryParse(_n2Ctrl.text) ?? 0;
    double n3 = double.tryParse(_n3Ctrl.text) ?? 0;
    double minima = double.tryParse(_notaMinimaCtrl.text) ?? 7;

    double prom = (n1 + n2 + n3) / 3;

    setState(() {
      _promedio = prom.toStringAsFixed(2);
      _condicion = prom < minima ? 'reprobado' : 'aprobado';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          _filaNota('N1:', _n1Ctrl),
          const SizedBox(height: 15),
          _filaNota('N2:', _n2Ctrl),
          const SizedBox(height: 15),
          _filaNota('N3:', _n3Ctrl),
          const SizedBox(height: 15),
          _filaNota('Nota Mínima:', _notaMinimaCtrl),
          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: _calcularNotas,
            child: const Text('Calcular'),
          ),
          const SizedBox(height: 25),

          Row(
            children: [
              const SizedBox(
                width: 110,
                child: Text(
                  'Promedio:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                child: Text(_promedio, style: const TextStyle(fontSize: 18)),
              ),
            ],
          ),
          const SizedBox(height: 15),

          Row(
            children: [
              const SizedBox(
                width: 110,
                child: Text(
                  'Condición:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                child: Text(
                  _condicion,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _filaNota(String etiqueta, TextEditingController controlador) {
    return Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(etiqueta, style: const TextStyle(fontSize: 16)),
        ),
        Expanded(
          child: TextField(
            controller: controlador,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }
}