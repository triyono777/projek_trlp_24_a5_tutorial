// File: lib/stateful_widget_demo.dart
import 'package:flutter/material.dart';

class StatefulWidgetDemo extends StatefulWidget {
  const StatefulWidgetDemo({super.key});

  @override
  State<StatefulWidgetDemo> createState() => _StatefulWidgetDemoState();
}

class _StatefulWidgetDemoState extends State<StatefulWidgetDemo> {
  int _counter = 0;
  bool _isFavorite = false;
  bool _isReminderActive = true;
  double _fontSize = 18;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: _isFavorite ? Colors.red : Colors.grey,
                        size: 36,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Jumlah klik: $_counter',
                          style: TextStyle(
                            fontSize: _fontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _incrementCounter,
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _decrementCounter,
                          icon: const Icon(Icons.remove),
                          label: const Text('Kurang'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Aktifkan pengingat belajar'),
            subtitle: const Text('Contoh perubahan nilai boolean'),
            value: _isReminderActive,
            onChanged: (value) {
              setState(() {
                _isReminderActive = value;
              });
            },
          ),
          CheckboxListTile(
            title: const Text('Tandai materi sebagai favorit'),
            value: _isFavorite,
            onChanged: (value) {
              setState(() {
                _isFavorite = value ?? false;
              });
            },
          ),
          const SizedBox(height: 8),
          Text(
            'Ukuran teks preview: ${_fontSize.toStringAsFixed(0)}',
          ),
          Slider(
            value: _fontSize,
            min: 14,
            max: 32,
            divisions: 9,
            label: _fontSize.toStringAsFixed(0),
            onChanged: (value) {
              setState(() {
                _fontSize = value;
              });
            },
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Favorit: ${_isFavorite ? "Ya" : "Tidak"}\n'
              'Pengingat: ${_isReminderActive ? "Aktif" : "Nonaktif"}\n'
              'Counter saat ini: $_counter',
            ),
          ),
        ],
      ),
    );
  }
}