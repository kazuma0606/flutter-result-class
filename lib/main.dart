import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 処理結果を保持する状態変数
  Result _result = Success("「実行」ボタンを押してデータを取得します");

  // データ取得処理（疑似）
  Future<void> _fetchData() async {
    // 1. Loading状態にして、UIを更新
    setState(() {
      _result = Loading();
    });

    // 2. 2秒待って、成功か失敗かをランダムに決める
    await Future.delayed(const Duration(seconds: 2));

    final isSuccess = Random().nextBool();

    // 3. 結果に応じて状態を更新
    if (isSuccess) {
      setState(() {
        _result = Success("データの取得に成功しました！");
      });
    } else {
      setState(() {
        _result = Error("データの取得に失敗しました…");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          // 状態に応じて表示を切り替える
          child: switch (_result) {
            Loading() => const CircularProgressIndicator(),
            Success(data: final d) => Text(
                d,
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            Error(message: final m) => Text(
                m,
                style: textTheme.headlineSmall?.copyWith(color: Colors.red),
                textAlign: TextAlign.center,
              ),
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _fetchData, // ボタンが押されたらデータ取得処理を実行
        tooltip: 'Increment',
        icon: const Icon(Icons.play_arrow),
        label: const Text("実行"),
      ),
    );
  }
}

sealed class Result {}

class Success extends Result {
  final String data;
  Success(this.data);
}

class Error extends Result {
  final String message;
  Error(this.message);
}

class Loading extends Result {}
