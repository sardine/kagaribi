# Kagaribi - システムトレイツール

システムトレイに常駐し、頻繁に行う作業を簡単に行えるようにします。

Windows 11に標準でインストールされている.NET Frameworkのcsc.exeを使ってコンパイルできます。

## 必要なもの

- Windows 11 (.NET Frameworkが標準でインストール済み)
- 追加のSDKやVisual Studioは不要

## ファイル構成

```
├── src/
│   └── MainForm.cs      # メインのC#ソースコード (トレイアプリ)
├── config.yaml          # 設定ファイル (サンプル)
├── test-stub.bat        # テスト用スタブコマンド
├── compile.bat          # コンパイル用バッチファイル
├── clean.bat           # クリーンアップ用バッチファイル
└── README.md           # このファイル
```

## 使用方法

1. **設定ファイルの編集**
   `config.yaml`を編集して、アプリの動作をカスタマイズ

2. **テスト用スタブの準備 (初回のみ)**
   - `test-stub.bat`を実行して、正しく動作するか確認
   - 実際のコマンドに置き換える場合は、`config.yaml`の`command_list`を変更

3. **コンパイルの実行**
   ```
   compile.bat
   ```

4. **バッチファイルが自動で以下を実行します**
   - .NET Frameworkのcsc.exeを自動検出
   - C#ソースコードをコンパイル
   - 実行ファイル (Kagaribi.exe) を生成
   - コンパイル成功時にアプリの実行を提案

## アプリの機能

- システムトレイに常駐するアプリケーション (Kagaribi)
- 左クリックでコンテキストメニューを表示
- コマンド実行結果をメニューとして表示
- エラー発生時にログファイルを生成
- YAML設定ファイルによるカスタマイズ対応

## 設定ファイル (config.yaml) の説明

```yaml
app_name: "アプリ名"
command_list: "サーバー一覧を取得するコマンド"
timeout_seconds: 30
icon_path: "アイコンファイルのパス"
log_path: "ログファイルの保存先"
display_field: "メニューに表示するフィールド名"

actions:
  - name: "アクション名"
    command: "実行するコマンド ({フィールド名}でプレースホルダー使用)"
```

## 現在の制限事項

- 簡易的なYAMLパーサーのため、複雑なYAML構文には対応していません
- 基本的なキー: 値形式とリスト形式のみサポート
- ネストした構造には対応していません

## トラブルシューティング

### csc.exeが見つからない場合

以下のパスに.NET Frameworkがインストールされているか確認してください：
- `C:\Windows\Microsoft.NET\Framework64\v4.0.30319\`
- `C:\Windows\Microsoft.NET\Framework\v4.0.30319\`
- `C:\Windows\Microsoft.NET\Framework\v3.5\`

### コンパイルエラーが発生する場合

- ソースコードの構文を確認
- ファイルパスに日本語や特殊文字が含まれていないか確認
- 必要な参照 (System.dll、System.Windows.Forms.dll等) が正しく指定されているか確認

## カスタマイズ

`src/MainForm.cs`を編集することで、アプリの機能を変更できます。編集後は`compile.bat`を再実行してコンパイルしてください。

## 注意事項

このアプリはC# 5以前の構文で記述されており、古い.NET Frameworkのcsc.exeでもコンパイルできるようになっています。文字列補間 (`$""`) やタプル構文などの新しい機能は使用していません。

## 簡易YAMLパーサーの仕様

- コメント行 (#で始まる行) は無視
- 空行は無視
- キー: 値の形式で設定を読み込み
- リストは `-` で始まる行で識別
- クォート (`"` や `'`)は自動的に除去
- 大文字小文字を区別しないキー名

## テスト用スタブコマンド

`test-stub.bat`は、Kagaribiをサーバー管理に使うイメージのスタブコマンドです。

**出力形式例:**
```
- name: Server1
  ip: 192.168.1.100
  status: running
- name: Server2
  ip: 192.168.1.101
  status: stopped
```

**実際の使用時:**
1. `config.yaml`の`command_list`を実際のコマンドに変更
2. 実際のコマンドが同じ形式で出力するように調整
3. 必要に応じて`display_field`を変更 (例：`status`を表示したい場合は`display_field: "status"`)
