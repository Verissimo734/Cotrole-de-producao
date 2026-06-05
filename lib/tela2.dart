import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(
    const MaterialApp(
      title: 'Lista',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('pt', 'BR')],
      debugShowCheckedModeBanner: false,
      home: tela2(),
    ),
  );
}

class tela2 extends StatefulWidget {
  const tela2({super.key});

  @override
  State<tela2> createState() => _telaState();
}

class _telaState extends State<tela2> {
  int? _selectedHour;

  void _openHourPicker() {
    int tempHour = _selectedHour ?? DateTime.now().hour;

    showModalBottomSheet(
      context: context,
      backgroundColor: Color(AppColors.primary.value),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: 320,
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Selecionar hora',
                    style: TextStyle(
                      color: Color(0xFF333338),
                      fontSize: 16,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          height: 52,
                          margin: const EdgeInsets.symmetric(horizontal: 80),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Color(0xFF333338),
                              width: 1.5,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          child: ListWheelScrollView.useDelegate(
                            itemExtent: 52,
                            perspective: 0.003,
                            diameterRatio: 1.6,
                            physics: const FixedExtentScrollPhysics(),
                            controller: FixedExtentScrollController(
                              initialItem: tempHour,
                            ),
                            onSelectedItemChanged: (index) {
                              setModalState(() => tempHour = index);
                            },
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: 24,
                              builder: (context, index) {
                                final isSelected = index == tempHour;
                                return Center(
                                  child: AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color: isSelected
                                          ? Color(0xFF333338)
                                          : Color(0xFF333338),
                                      fontSize: isSelected ? 36 : 22,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w300,
                                    ),
                                    child: Text(
                                      '${index.toString().padLeft(2, '0')}h',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() => _selectedHour = tempHour);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(AppColors.primary.value),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'CONFIRMAR',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Area Umida', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(AppColors.primary.value),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SizedBox(height: 20),
          Text(
            DateFormat('dd/MM/yyyy').format(DateTime.now()),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 40),

          // ── Campo HORAS com picker ──
          GestureDetector(
            onTap: _openHourPicker,
            child: AbsorbPointer(
              child: InputDecorator(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'HORAS',
                  suffixIcon: const Icon(Icons.access_time_rounded),
                ),
                child: Text(
                  _selectedHour != null
                      ? '${_selectedHour.toString().padLeft(2, '0')}:00'
                      : '',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: 'DOBRA MANUAL',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            obscureText: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: 'NUMEROS DE MESA',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            obscureText: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: 'FOLTEX 1',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            obscureText: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: 'FOLTEX 2',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            obscureText: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: 'FOLTEX 3',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            obscureText: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: 'FOLTEX 4',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(AppColors.primary.value),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              'TELA INICIAL',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
