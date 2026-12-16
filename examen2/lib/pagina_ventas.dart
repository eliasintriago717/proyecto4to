import 'package:flutter/material.dart';

class PaginaVentas extends StatefulWidget {
  const PaginaVentas({super.key});

  @override
  State<PaginaVentas> createState() => _PaginaVentasState();
}

class _PaginaVentasState extends State<PaginaVentas> {
  final TextEditingController _productoCtrl = TextEditingController();
  final TextEditingController _inventarioCtrl = TextEditingController(text: '20');
  final TextEditingController _cantidadCtrl = TextEditingController();
  final TextEditingController _precioCtrl = TextEditingController(text: '10.00');

  String _tipoCliente = 'Normal'; // Normal o Frecuente (50%)
  String _precioMostrado = '10.00';
  String _total = '0.00';

  void _calcularVenta() {
    int inventario = int.tryParse(_inventarioCtrl.text) ?? 0;
    int cantidad = int.tryParse(_cantidadCtrl.text) ?? 0;
    double precioUnidad = double.tryParse(_precioCtrl.text) ?? 10.0;

    if (cantidad <= 0) {
      setState(() {
        _precioMostrado = precioUnidad.toStringAsFixed(2);
        _total = '0.00';
      });
      return;
    }

    if (cantidad > inventario) {
      setState(() {
        _precioMostrado = precioUnidad.toStringAsFixed(2);
        _total = 'Sin stock';
      });
      return;
    }

    double totalVenta = cantidad * precioUnidad;

    if (_tipoCliente == 'Frecuente') {
      totalVenta = totalVenta * 0.50; // 50% de descuento
    }

    setState(() {
      _inventarioCtrl.text = (inventario - cantidad).toString();
      _precioMostrado = precioUnidad.toStringAsFixed(2);
      _total = totalVenta.toStringAsFixed(2);
    });
  }

  @override
  void dispose() {
    _productoCtrl.dispose();
    _inventarioCtrl.dispose();
    _cantidadCtrl.dispose();
    _precioCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          _filaCampo('Producto:', _productoCtrl, esNumero: false),
          const SizedBox(height: 15),
          _filaCampo('Inventario:', _inventarioCtrl, esNumero: true),
          const SizedBox(height: 15),
          _filaCampo('Cantidad:', _cantidadCtrl, esNumero: true),
          const SizedBox(height: 15),
          _filaCampo('Precio c/u:', _precioCtrl, esNumero: true),
          const SizedBox(height: 15),

          // Tipo de cliente
          Row(
            children: [
              const SizedBox(
                width: 110,
                child: Text('Tipo cliente:', style: TextStyle(fontSize: 16)),
              ),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _tipoCliente,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                    DropdownMenuItem(value: 'Frecuente', child: Text('Frecuente')),
                  ],
                  onChanged: (valor) {
                    if (valor != null) {
                      setState(() {
                        _tipoCliente = valor;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: _calcularVenta,
            child: const Text('Calcular'),
          ),
          const SizedBox(height: 25),

          // Precio unitario visible
          Row(
            children: [
              const SizedBox(
                width: 110,
                child: Text(
                  'Precio c/u:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                child: Text(
                  '\$ $_precioMostrado',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // Total a pagar
          Row(
            children: [
              const SizedBox(
                width: 110,
                child: Text(
                  'Total:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                child: Text(
                  _total == 'Sin stock' ? _total : '\$ $_total',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _filaCampo(
    String etiqueta,
    TextEditingController controlador, {
    required bool esNumero,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(etiqueta, style: const TextStyle(fontSize: 16)),
        ),
        Expanded(
          child: TextField(
            controller: controlador,
            keyboardType: esNumero
                ? const TextInputType.numberWithOptions(decimal: true)
                : TextInputType.text,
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