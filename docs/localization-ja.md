# CADCraft 日本語版の仕様と検証

対象はローカルブランチ `local/ja` の日本語版です。公式コードの起点は `8273ef22`、改良前の日本語版は `e2609024` です。

## 使用方法

「編集」→「表示言語」で「日本語」を選択します。英語表示では **Edit → Interface Language** です。自動設定では `ja-JP` や `ja_JP.UTF-8` を認識します。保存された個別設定がある場合はそちらを優先します。自動操作での指定は `ui.language` の `{"lang":"ja"}` または `ui.set` の `{"interfaceLanguage":"ja"}` です。

## 翻訳範囲と用語

[日本語カタログ](../crates/ui-egui/src/i18n/ja.tsv) は UTF-8 のタブ区切りで、文脈、英語原文、日本語訳の順です。コメントを除いて2,709件あり、通常のラベル2,678件、メニュー見出し5件、単一形の数表現2件、追加の文脈別表記24件です。

元の2,663件を維持し、130件を修正しました。比較対象のうち訳差がある1,106件で65件、独自の768件で60件、両者が一致した789件で5件を修正しました。さらに通常のラベル22件と文脈別表記を追加しました。英語キーの存在は、すべての画面で翻訳が実際に使われることを保証しません。

| 使用場面 | 表示方針 |
|---|---|
| 画層と線 | 画層、線種、線の太さ、線種尺度を区別します。 |
| 作図・修正 | 作図、配列複写、トリム、面取り、再作図などの操作名を使用します。 |
| 尺度 | `Scale` は修正コマンドでは「尺度変更」、数値欄では「尺度」です。 |
| 座標と換算 | `From` はスナップ修飾で「基点設定」、QuickCalcでは「変換元」です。 |
| スナップと拘束 | `Perpendicular` はスナップで「垂線」、幾何拘束で「直交」です。 |
| 文字・寸法 | `Degree` は文字エディタで「度記号」、次数を表す通常のラベルでは「次数」です。 |
| 印刷 | 印刷範囲の `Window` は「窓」、メニューの `Window` は「ウィンドウ」です。 |

既存の `menu` に加え、`command`、`constraint`、`conversion`、`symbol`、`dimension`、`plot`、`property` を使います。文脈別の訳がなければ通常訳、それもなければ原文を表示します。コマンドの識別子、実際に入力するキーワード、図面中の文字、ユーザーのスタイル名は翻訳対象外です。ダイアログの識別子には原文を維持します。

コマンドラインとカーソル横の動的入力では、完全一致を優先し、登録された書式の可変部分を一度だけ差し込みます。LISPの独自プロンプトは翻訳対象外です。英語原文の変更、新規の動的メッセージ、エンジンの診断、外部ライブラリの表示には未翻訳が残り得ます。

## 日本語フォント

カタログの訳文と「日本語」から仮名、漢字、全角記号などの必要文字を抽出します。デスクトップではWindowsの游ゴシック、メイリオ、MSゴシック、macOSのヒラギノ、LinuxのIPAやNotoなどを検索します。候補のTTCは収録書体を調べ、選んだ書体番号をeguiに渡します。共通CJKフォントは実際に読み込む先頭書体で判定します。日本語向けの埋め込み書体も選択した番号を描画に使用します。

適切な書体がない場合、選択した言語を保持して英語で表示します。フォントを導入した後はアプリを再起動してください。WebAssemblyではOSのフォントを検索できず、ビルドに適切な埋め込み書体が必要です。この変更にフォントファイルは含まれません。

カタログを表示できることと、図面固有の外字・異体字・SHX文字やIMEの変換動作は別の問題です。複数フォントを組み合わせれば全字を表示できる場合も、単一書体で検証できなければ英語に戻ることがあります。全DPI・全OSでの表示確認は未実施です。

## 出典と帰属

初版はOpenAI Codexが英語原文から作成しました。改良版は [PR #1822](https://github.com/storytold/cadcraft/pull/1822) の [1ce0c0bb](https://github.com/storytold/cadcraft/tree/1ce0c0bb99166265e483a65eb2874b483237420b) を比較資料に使いました。

- @midasdf の [フォント処理とTTCテスト](https://github.com/storytold/cadcraft/blob/1ce0c0bb99166265e483a65eb2874b483237420b/crates/ui-egui/src/theme.rs) を移植し、検索対象、判定のキャッシュ、Webビルドでの条件分岐、埋め込み書体の選択を調整しました。
- @midasdf と @ratorin の [翻訳](https://github.com/storytold/cadcraft/blob/1ce0c0bb99166265e483a65eb2874b483237420b/crates/ui-egui/src/i18n/ja.tsv) と [用語修正の説明](https://github.com/storytold/cadcraft/pull/1822#issuecomment-6768046324) を参考に、ズーム、タブ挿入、折り曲げ半径寸法などを修正しました。@midasdf はAI利用を明記しています。@ratorin のAI利用は未確認です。改良にもOpenAI Codexを使用しています。
- 用語の確認にはAutodeskの公開ヘルプの [ディバイダとメジャー](https://help.autodesk.com/cloudhelp/2024/JPN/AutoCAD-LT-DidYouKnow/files/GUID-1823FF63-6952-47DD-89F8-29E4AA5B2582.htm) と [再作図](https://help.autodesk.com/cloudhelp/2024/JPN/AutoCAD-MAC-Core/files/GUID-CC98095F-B4C4-4B25-9097-A7B6EF4260B2.htm) も参照しました。製品の翻訳リソースは取り込んでいません。

本体および利用したPRの適用ライセンスは [MIT](../LICENSE-MIT) または [Apache-2.0](../LICENSE-APACHE) です。著作権表示は [ATTRIBUTION.md](../ATTRIBUTION.md) を参照してください。

## 検証の再現

既存のRust環境を有効にしてリポジトリ直下で実行します。オフライン実行には取得済みの依存ライブラリが必要です。

```powershell
cargo fmt --all -- --check
cargo clippy --locked --offline --release -p cadcraft-ui-egui --lib --tests --no-deps -- -D warnings
cargo test --locked --offline --release -p cadcraft-ui-egui --lib
cargo test --locked --offline --release -p cadcraft-ui-egui --lib i18n::tests::translation_gaps -- --ignored --nocapture
cargo build --locked --offline --release -p cadcraft
```

翻訳漏れ検査は対象として列挙されたラベルのみを調べます。実機では日本語に切り替え、画層、プロパティ、寸法、印刷、入力案内を確認してください。英語や別の表示言語に戻したときに図面名や実行中コマンドが変化しないことも確認の対象です。
