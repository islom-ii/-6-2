import 'package:material_ui/material_ui.dart';

const _ink = Color(0xff102e49);
const _blue = Color(0xff0964df);

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.title, required this.isDev});

  final String title;
  final bool isDev;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: title,
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: _blue),
      scaffoldBackgroundColor: const Color(0xfff1f6fc),
      appBarTheme: AppBarTheme(
        backgroundColor: isDev ? Colors.orange : _ink,
        foregroundColor: isDev ? Colors.black : Colors.white,
        centerTitle: false,
      ),
    ),
    home: WaterPage(title: title),
  );
}

class WaterPage extends StatefulWidget {
  const WaterPage({super.key, required this.title});
  final String title;

  @override
  State<WaterPage> createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  static const goal = 2000;
  int total = 0;

  void add(int amount) {
    setState(() => total += amount);
  }

  void reset() {
    setState(() => total = 0);
  }

  @override
  Widget build(BuildContext context) {
    final progress = (total / goal).clamp(0.0, 1.0);
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Водный баланс',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Card(
                    margin: EdgeInsets.zero,
                    color: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: 16,
                      ),
                      child: Column(
                        children: [
                          SizedBox.square(
                            dimension: 206,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned.fill(
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween(end: progress),
                                    duration: const Duration(milliseconds: 450),
                                    curve: Curves.easeOut,
                                    builder: (_, value, _) =>
                                        CircularProgressIndicator(
                                          value: value,
                                          strokeWidth: 14,
                                          strokeCap: StrokeCap.round,
                                          color: _blue,
                                          backgroundColor: const Color(
                                            0xffe3f1ff,
                                          ),
                                        ),
                                  ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      total >= goal
                                          ? Icons.check_circle
                                          : Icons.water_drop_rounded,
                                      color: _blue,
                                      size: 38,
                                    ),
                                    Text(
                                      '$total',
                                      style: const TextStyle(
                                        color: _ink,
                                        fontSize: 42,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      'из $goal мл',
                                      style: TextStyle(
                                        color: Color(0xff526b80),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 26),
                          Text(
                            total >= goal
                                ? 'Цель достигнута!'
                                : 'Осталось ${goal - total} мл',
                            style: const TextStyle(
                              color: _ink,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      for (final amount in [250, 500]) ...[
                        if (amount == 500) const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: amount == 250 ? _blue : _ink,
                              padding: const EdgeInsets.symmetric(vertical: 17),
                            ),
                            onPressed: () => add(amount),
                            child: Text('+ $amount мл'),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    children: [
                      TextButton.icon(
                        onPressed: reset,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Сбросить'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
