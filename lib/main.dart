import 'package:flutter/material.dart';

void main() {
  runApp(const HoverDemoApp());
}

class HoverDemoApp extends StatelessWidget {
  const HoverDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HoverDemoPage(),
    );
  }
}

class HoverDemoPage extends StatefulWidget {
  const HoverDemoPage({super.key});

  @override
  State<HoverDemoPage> createState() => _HoverDemoPageState();
}

class _HoverDemoPageState extends State<HoverDemoPage> {
  bool isHover = false;
  bool isActive = false;

  void _showSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Activated🥳'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mouse & Touch Workshop'), centerTitle: true,),
      body: Center(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => isHover = true),
          onExit: (_) => setState(() => isHover = false),
          child: GestureDetector(
            onTapDown: (_) => setState(() => isActive = true),
            onTapUp: (_) => setState(() => isActive = false),
            onTapCancel: () => setState(() => isActive = false),
            onTap: _showSnackBar, 
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 220,
              height: 120,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isHover ? const Color.fromARGB(255, 255, 69, 184) : Colors.grey,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  if (isHover)
                    const BoxShadow(
                      blurRadius: 12,
                      offset: Offset(0, 6),
                      color: Colors.black26,
                    ),
                ],
              ),
              child: const Text(
                'Hover or Tap Me\n(Mouse / Touch)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
