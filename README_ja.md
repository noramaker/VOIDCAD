<p align="center"><img src="assets/voidcad/logo-light.png" width="480" alt="VOIDCAD"></p>

[English](README.md) · **日本語**

# VOIDCAD（ボイドキャド）

**[v0.1.0-alpha](VOIDCAD_VERSION) · Windows x64 · 一般公開準備中**

VOIDCAD は、図面の作成から寸法・注記の記入、印刷までを行えるオープンソースのデスクトップCADです。CADCraft を基に、画面やコマンドプロンプトの日本語化と日本語フォントの表示処理を加えました。

誰もが無料で利用でき、個人や企業がそれぞれの設計業務に合わせて自由に改良できるCADを目指しています。日々の作図で感じた不便を自分たちで解消し、その成果をほかの利用者とも共有できる環境をつくります。

**VOIDCAD プロジェクト創設者・管理者（Project Founder & Maintainer）** — Kazuhiko Ohira ([@noramaker](https://github.com/noramaker))

## 現在使える機能

| 作業 | 実装済みの主な機能 |
| --- | --- |
| 作図・編集 | 線分、ポリライン、円弧、円、ハッチング、ブロック、移動、複写、オフセット、トリム、延長 |
| 精密な作図 | オブジェクトスナップ、直交モード、極トラッキング、座標入力、幾何拘束 |
| 図面の整理・注記 | 画層、オブジェクトのプロパティ、寸法、文字、マルチ引出線、表 |
| 日本語表示 | メニュー、ダイアログ、プロパティ、操作に応じて変わるプロンプト。`LINE` などのコマンド名はそのまま使えます。[日本語化の詳細](docs/localization-ja.md) |
| 図面の受け渡し | DXF・DWG の読み込みと書き出し。[形式ごとの対応範囲](docs/file-format-parity.md) |
| 印刷・出力 | レイアウト、ビューポート、ページ設定、PDF印刷、SVG・PNG出力 |

**アルファ版では図面のコピーを使ってください。** 未対応の図形は保存時に失われることがあります。原図を残し、`SAVEAS` で別名保存したファイルを受け渡し先のCADで開き、形状・文字・寸法を確認してください。他のCADソフトとの完全な互換性は保証していません。

## 対応OSと動作確認の範囲

| 環境 | VOIDCAD での確認状況 |
| --- | --- |
| Windows x64（MSVC） | ローカル環境でリリースビルド、起動、日本語表示を確認済み。標準の描画環境は DirectX 12 です。 |
| Windows ARM64、macOS、Linux、FreeBSD | 各環境でのビルドから起動までの動作は未確認です。 |
| WebAssembly | 上流由来のWeb版のコードがあります。ブラウザー上の動作は未確認です。 |

### v0.1.0-alpha の検証状況（Windows x64）

- 開発環境がインストールされていない別のPCでの動作確認は未実施です。
- 個人情報対策前のビルドでは、自動テスト1,810件がすべて合格しました。
- 個人情報対策後のビルドでは、実行ファイルから開発環境のローカルパスを除去し、起動、基本作図、DWG・DXFの保存と再読み込みを確認しました。このビルドでは自動テスト一式を再実行していません。
- 本製品はアルファ版です。実務での安定性や他のCADソフトとの完全互換性は保証していません。

機能表は実装状況を示しています。すべてのコマンド、プリンター、図面形式を通した実務検証は完了していません。上流の記録では、DWG R13・R14 の読み込みは未検証で、DWG 2018 の読み込みはテスト用に生成したファイルでのみ確認されています。日本語の表示はOSで利用できるフォントにも依存します。

## ダウンロード・起動方法

**Windows のセキュリティ警告について**　v0.1.0-alpha の実行ファイルは未署名です。Windows が SmartScreen や発行元不明の警告を表示する場合があります。実行前に入手元を確認し、SHA-256 が公開されている場合は照合してください。

現在、VOIDCAD の一般向けダウンロード先、インストーラー、配布用ZIPはありません。VOIDCAD のソースコードをお持ちの場合は、以下の手順で起動できます。CADCraft の配布パッケージでインストールされるのは派生元の製品です。

### Windows x64 でソースコードからビルドする

1. Git、Rust 1.95 以上と Cargo（rustup の安定版MSVCツールチェーン）、Visual Studio Build Tools の「C++ によるデスクトップ開発」、Windows SDK をインストールします。
2. `Cargo.toml` と `VOIDCAD_VERSION` がある VOIDCAD のプロジェクト直下で PowerShell を開きます。初回は依存ライブラリの取得にインターネット接続が必要です。
3. 次のコマンドでデスクトップ版をビルドし、サンプル図面を開きます。

[Windows 公開用ビルドスクリプト](packaging/windows/build-voidcad.ps1) はローカルパスを置換し、実行ファイルを検査して SHA-256 を表示します。検査に失敗した場合は配布しないでください。依存関係を取得済みの場合はスクリプトに `-Offline` を付けられます。

```powershell
powershell.exe -NoProfile -File .\packaging\windows\build-voidcad.ps1
if ($LASTEXITCODE -ne 0) { throw 'Release build or privacy check failed' }
.\target\release\voidcad.exe --sample
```

Cargo のパッケージ名は上流と同じ `cadcraft` です。通常は `target\release\voidcad.exe` を直接起動します。ビルド後にインストーラーを実行する必要はありません。Windows の設定先は `%APPDATA%\VOIDCAD`、自動保存先はその中の `autosave` フォルダーです。`VOIDCAD_CONFIG_DIR` で変更する場合は CADCraft と別のフォルダーを指定してください。

最初の操作として、コマンドラインに `CIRCLE` と入力し、中心点を指定して半径を入力してみてください。`ZOOM` で作図結果を拡大・縮小できます。

### コマンドラインツール（任意）

上流由来の [CLI](docs/cli.md) と [MCPサーバー](docs/mcp.md) はデスクトップ版とは別のツールです。ソースから `cargo run --locked -p cadcraft-cli -- --help` でオプションを確認できます。このアルファ版での動作は未確認です。

## 今後の構想と開発への参加

今後は実務図面を使ったデータ交換の検証、日本語の専門用語の改善、Windows版の配布準備を進めたいと考えています。公開日は未定です。

VOIDCAD のリポジトリ公開後は、不具合報告と機能提案を **GitHub Issues** で、コード・文書・翻訳の改良を **Pull Requests** で受け付けます。不具合報告にはバージョン、OS、再現手順、期待した結果を記載し、添付図面から機密情報を取り除いてください。レビューの流れは[開発参加ガイド](CONTRIBUTING.md)をご覧ください。

## ライセンスと帰属表示

> Modified by the VOIDCAD project from CADCraft v0.22.0 (8273ef22).

VOIDCAD は [CADCraft v0.22.0](https://github.com/storytold/cadcraft/tree/8273ef22) の日本語改良版 `b7417e1e` から派生した独立プロジェクトです。CADCraft は [ArtCraft](https://getartcraft.com/) チームと[既存の貢献者](docs/contributors.md)によって開発されました。VOIDCAD は独立して運営されています。

Copyright (c) 2026 ArtCraft Team and the CADCraft contributors.

プロジェクトのコードは [MIT](LICENSE-MIT) OR [Apache-2.0](LICENSE-APACHE) です。いずれかを選び、その条件に従って個人利用、商用利用、改変、再配布ができます。第三者のライブラリや素材には個別の条件が適用されます。

CADCraft のアイコン、単線製図フォント、ハッチングパターン、線種、サンプル図面は、コードで作成された独自の成果物です。ArtCraft の名称・ワードマーク・ロゴは ArtCraft Team の商標で、コードのライセンス対象外です。[ArtCraft のブランド条件](docs/brand/LICENSE-brand.txt)では、使用を元のリポジトリと CADCraft での無改変の利用に限定し、フォーク・改変版の配布時には削除を求めています。VOIDCAD の名称とロゴには別途 [VOIDCAD ブランド利用方針](BRAND-GUIDELINES.md) が適用されます。

- [著作権・帰属表示](NOTICE) · [素材・翻訳の出典とAI利用記録](ATTRIBUTION.md)
- [第三者ライセンス](THIRD-PARTY-NOTICES.txt) · [組み込みフォント](licenses/fonts/README.md) · [MPL 対象ソースの入手方法](SOURCE-CODE.md)
- [配布時の確認事項](docs/voidcad-distribution.md)
