import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: App()));

class App extends StatefulWidget {
  const App({super.key});
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int tab = 0;

  // Ventas
  final prod = TextEditingController();
  final inv = TextEditingController(text: '10');
  final cant = TextEditingController();
  final precio = TextEditingController(); // Vacío para escribir cualquier precio
  String tipoCli = 'N';
  String total = '0';

  // Notas
  final n1 = TextEditingController();
  final n2 = TextEditingController();
  final n3 = TextEditingController();
  final notaMin = TextEditingController(text: '7');
  String prom = '0', cond = '';

  void calcVenta() {
    int i = int.tryParse(inv.text) ?? 0;
    int c = int.tryParse(cant.text) ?? 0;
    double p = double.tryParse(precio.text.replaceAll(',', '.')) ?? 0;

    if (c <= 0 || p <= 0) {
      return setState(() => total = '0');
    }
    if (c > i) {
      return setState(() => total = 'Sin inv');
    }

    double res = c * p;
    if (tipoCli == 'F') {
      res = res * 0.5;
    }

    setState(() {
      inv.text = '${i - c}';
      total = res == res.roundToDouble() ? '${res.toInt()}' : res.toStringAsFixed(2);
    });
  }

  void calcNotas() {
    double a = double.tryParse(n1.text.replaceAll(',', '.')) ?? 0;
    double b = double.tryParse(n2.text.replaceAll(',', '.')) ?? 0;
    double c = double.tryParse(n3.text.replaceAll(',', '.')) ?? 0;
    double m = double.tryParse(notaMin.text.replaceAll(',', '.')) ?? 7;
    double p = (a + b + c) / 3;

    setState(() {
      prom = p == p.roundToDouble() ? '${p.toInt()}' : p.toStringAsFixed(2);
      cond = p < m ? 'reprobado' : 'aprobado';
    });
  }

  Widget fila(String label, TextEditingController ctrl, {bool num = true}) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(children: [
          SizedBox(width: 95, child: Text(label, style: const TextStyle(fontSize: 16))),
          Expanded(
            child: TextField(
              controller: ctrl,
              keyboardType: num
                  ? const TextInputType.numberWithOptions(decimal: true)
                  : TextInputType.text,
              decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
            ),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tab == 0 ? 'Ventas' : 'Notas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: tab == 0
            ? ListView(children: [
                fila('Producto', prod, num: false),
                fila('Inv', inv),
                fila('Cant', cant),
                fila('Precio', precio),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(children: [
                    const SizedBox(width: 95, child: Text('Tipo cli', style: TextStyle(fontSize: 16))),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: tipoCli,
                        decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
                        items: const [
                          DropdownMenuItem(value: 'N', child: Text('N')),
                          DropdownMenuItem(value: 'F', child: Text('F (50%)')),
                        ],
                        onChanged: (v) => setState(() => tipoCli = v!),
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: 10),
                Center(child: ElevatedButton(onPressed: calcVenta, child: const Text('Calcular'))),
                const SizedBox(height: 20),
                Row(children: [
                  const SizedBox(width: 95, child: Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                    child: Text(total, style: const TextStyle(fontSize: 16)),
                  ),
                ]),
              ])
            : ListView(children: [
                fila('N1', n1),
                fila('N2', n2),
                fila('N3', n3),
                fila('Nota Min', notaMin),
                const SizedBox(height: 10),
                Center(child: ElevatedButton(onPressed: calcNotas, child: const Text('Calcular'))),
                const SizedBox(height: 20),
                Row(children: [
                  const SizedBox(width: 95, child: Text('Promedio', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                    child: Text(prom, style: const TextStyle(fontSize: 16)),
                  ),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  const SizedBox(width: 95, child: Text('Condición', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                    child: Text(cond, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ]),
              ]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        onTap: (i) => setState(() => tab = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Venta'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Notas'),
        ],
      ),
    );
  }
}