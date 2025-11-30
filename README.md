# Flutter Resultパターン サンプル

非同期処理の結果をハンドリングするための `sealed class` の使い方を示す、Flutterのサンプルアプリケーションです。

このパターンは、`Loading`・`Success`・`Error` といった処理のさまざまな状態を、型安全に明確に表現するために役立ちます。

## 実行方法

1. このリポジトリをクローンします。
2. Flutter SDKがインストールされていることを確認してください。
3. `flutter pub get` を実行して、依存関係をインストールします。
4. `flutter run` を実行して、接続されているデバイスまたはエミュレータでアプリケーションを起動します。

## このサンプルのポイント

このサンプルは、以下のコンセプトを提示します。

### `Result` sealed class

`Result` sealed class は `lib/main.dart` で定義されており、3つの可能なサブタイプを持ちます。

- `Loading`: データが取得中である状態を表します。
- `Success`: データが正常に取得された状態を表します。取得したデータを保持します。
- `Error`: データ取得中にエラーが発生した状態を表します。エラーメッセージを保持します。

```dart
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
```

### 状態にもとづくUI

UIは現在の `Result` の状態に応じて動的に変化します。

- 状態が `Loading` の場合、`CircularProgressIndicator` が表示されます。
- 状態が `Success` の場合、成功メッセージが表示されます。
- 状態が `Error` の場合、エラーメッセージが赤色で表示されます。

これは `build` メソッド内の `switch` 式を使って実現されており、`Result` のすべての可能な状態が網羅されることを保証し、コンパイル時の安全性を提供します。

```dart
// buildメソッド内
child: switch (_result) {
  Loading() => const CircularProgressIndicator(),
  Success(data: final d) => Text(d),
  Error(message: final m) => Text(m, style: TextStyle(color: Colors.red)),
},
```

このアプローチにより、コードがより読みやすく、メンテナンスしやすく、状態処理のエラーに対して堅牢になります。
