import 'package:flutter/material.dart';
import 'dart:io';
import 'package:window_manager/window_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(400, 500),
    minimumSize: Size(400, 500),
    maximumSize: Size(400, 500),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.normal,
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool _isKeyboardEnabled = true; // 初始状态启用

  Future<void> _toggleKeyboard() async {
    try {
      // 运行脚本 toggle
      final result = await Process.run('bash', [
        'lib/script/keyboard.sh',
        'toggle',
      ]);
      // 更新状态，假设成功
      setState(() {
        _isKeyboardEnabled = !_isKeyboardEnabled;
      });
    } catch (e) {
      // 处理错误
      print('Error toggling keyboard: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('键盘控制'), centerTitle: true),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _isKeyboardEnabled
                          ? Icons.keyboard
                          : Icons.keyboard_alt_outlined,
                      size: 80,
                      color: _isKeyboardEnabled ? Colors.green : Colors.red,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _isKeyboardEnabled ? '键盘已启用' : '键盘已禁用',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: 200,
                      height: 60,
                      child: ElevatedButton.icon(
                        onPressed: _toggleKeyboard,
                        icon: Icon(
                          _isKeyboardEnabled ? Icons.block : Icons.check,
                        ),
                        label: Text(
                          _isKeyboardEnabled ? '禁用键盘' : '启用键盘',
                          style: const TextStyle(fontSize: 18),
                        ),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
