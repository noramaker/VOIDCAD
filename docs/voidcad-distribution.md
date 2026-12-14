# VOIDCAD v0.1.0-alpha 公開・配布手順

VOIDCAD は CADCraft v0.22.0（8273ef22d6170d81c2aeec8bcf5d53d9f8c02ff0）から派生した独立プロジェクトです。プロジェクトのコードは [MIT](../LICENSE-MIT) または [Apache-2.0](../LICENSE-APACHE) のいずれかを選び、その条件に従って個人利用、商用利用、改変、再配布ができます。第三者素材にはそれぞれの条件が適用されます。

## ソース公開前

- 元の著作権表示、ライセンス、[NOTICE](../NOTICE)、[帰属表示](../ATTRIBUTION.md) を維持します。Apache-2.0 第4条に沿って、上流から変更した既存ファイルに変更表示を残し、以後の改変でも対象ファイルを点検します。日本語化で参照した PR #1822 の記録は帰属表示にあります。
- Git 履歴を維持します。先端で削除した ArtCraft 画像8点も過去のコミットから取得できます。[旧ブランド条件](brand/LICENSE-brand.txt) の Forks and modified versions と履歴公開の関係は未確認です。履歴を含む公開の可否を権利者に書面で確認してから公開します。
- [ブランド利用方針](../BRAND-GUIDELINES.md) に沿って、公式配布物と改変版の識別を確認します。第三者の権利や先行商標の確認は別途必要です。

## Windows x64 公開用ビルド

[README の前提環境](../README_ja.md) を用意し、プロジェクト直下の PowerShell で次を実行します。Rust のホストは `x86_64-pc-windows-msvc`、出力ディレクトリは Cargo の既定値を使います。既存の設定で出力先やコンパイラフラグを変更していないことを確認してください。

```powershell
git rev-parse HEAD
rustc -Vv
cargo -V
powershell.exe -NoProfile -File .\packaging\windows\build-voidcad.ps1
if ($LASTEXITCODE -ne 0) { throw 'Release build or privacy check failed' }
```

- 依存関係のキャッシュが揃っている場合はスクリプトに `-Offline` を付けます。`-CheckOnly` は同じ環境で既存の EXE だけを再検査します。検査に失敗した場合は、出力先に EXE が残っていても配布しないでください。
- [ビルドスクリプト](../packaging/windows/build-voidcad.ps1) は `Cargo.lock` を固定し、ユーザープロファイル、作業フォルダー、Cargo・rustup の各ホームを実行時に取得します。依存先も含めて `--remap-path-prefix` を適用し、コンパイラが記録するパスを `/voidcad/` 以下の仮想パスに置換します。フラグ変更後の初回は依存ライブラリの再コンパイルが発生します。空き容量に余裕がないときは、専用の PowerShell で実行前に `$env:CARGO_BUILD_JOBS = "1"` を設定すると、時間はかかりますが同時コンパイルに伴う一時領域の使用量を抑えられます。
- `target\release\voidcad.exe` のアーキテクチャと UTF-8・UTF-16LE 文字列を検査し、成功時にサイズと SHA-256 を出力します。短いユーザー名などは一般の文字列にも一致するため、検出時には非公開の環境で確認してください。コンパイラ以外が埋め込む情報や未知の秘密情報を網羅する検査ではありません。
- 通常の `cargo build` では同じ置換が保証されません。公開前には必ず上記手順で生成したファイルを使い、起動・作図・保存・再読み込みを確認し、最終ファイルのハッシュを再照合します。PDB、ビルドログ、検証用設定やトークンは配布しません。再現手順は異なるツールチェーンでのバイト単位の同一性を保証しません。

## Windows ZIP の同梱チェック

配布漏れを防ぐための推奨構成です。リポジトリ直下を基準に相対パスを保ちます。

- 配布対象の voidcad.exe
- LICENSE-MIT、LICENSE-APACHE、NOTICE、ATTRIBUTION.md
- [THIRD-PARTY-NOTICES.txt](../THIRD-PARTY-NOTICES.txt)、[SOURCE-CODE.md](../SOURCE-CODE.md)、licenses/ 一式（[フォント](../licenses/fonts/README.md)、DWG 関連、依存関係の索引、旧版の帰属資料を含む）
- vendor/wgpu-hal/ の LICENSE.MIT、LICENSE.APACHE、CADCRAFT.md と docs/brand/LICENSE-brand.txt
- BRAND-GUIDELINES.md

既存の packaging/windows/package.ps1 は CADCraft 用です。上記の同梱は自動化されていません。旧実行ファイル、開発用キャッシュ、OS のフォントを入れず、展開した ZIP で文書の可読性と MPL 対象ソースの取得可否を確認します。依存先の公開が停止した場合に備えて対応ソースを保管し、必要に応じて提供先を更新します。

## 収集範囲と更新

調査基準は 4c7880b5 の Cargo.lock と Windows デスクトップの既定機能です。

```powershell
cargo tree --locked --offline -p cadcraft --target x86_64-pc-windows-msvc -e normal --prefix none --format '{p}|{l}'
```

重複を除いた474パッケージからプロジェクト内11件を除き、463件を収録しました。[索引](../licenses/windows-manifest.tsv) は原文の場所と SHA-256 を本文の文書 ID に対応させます。配布パッケージに原文がない場合は対応する上流リビジョンを調べました。本文は改行と行末空白を整理し、重複をまとめています。旧版の NOTICE と資料は帰属の経緯を残すために維持しています。現行の jpeg-encoder は 0.7.1 です。

この一覧にはマクロ等も含まれ、実行ファイルのリンク結果とは一致しない場合があります。依存、機能、対象環境を変更した場合は一覧を再取得し、各パッケージ内の個別素材、ネイティブ部品、追加 DLL、フォント、ソース提供先を再点検します。Web 版、他 OS、CLI の配布は別途確認が必要です。

## a114a504 で変更表示と配布文書を整備したファイル

```text
ATTRIBUTION.md
README.md
apps/cadcraft-web/index.html
apps/cadcraft-web/src/main.rs
apps/cadcraft-web/src/panel_layout.rs
apps/cadcraft/Cargo.toml
apps/cadcraft/build.rs
apps/cadcraft/src/build_channel.rs
apps/cadcraft/src/env.rs
apps/cadcraft/src/launch_args.rs
apps/cadcraft/src/launch_profile.rs
apps/cadcraft/src/main.rs
apps/cadcraft/src/native_menu.rs
apps/cadcraft/src/portable.rs
apps/cadcraft/src/profile_root.rs
apps/cadcraft/src/single_instance.rs
apps/cadcraft/src/workspace.rs
crates/ui-egui/src/agents.rs
crates/ui-egui/src/autosave.rs
crates/ui-egui/src/canvas/dyn_boxes.rs
crates/ui-egui/src/chrome.rs
crates/ui-egui/src/cmdline.rs
crates/ui-egui/src/dialogs.rs
crates/ui-egui/src/exchange.rs
crates/ui-egui/src/fault.rs
crates/ui-egui/src/framework.rs
crates/ui-egui/src/i18n.rs
crates/ui-egui/src/i18n/tests.rs
crates/ui-egui/src/lib.rs
crates/ui-egui/src/managers.rs
crates/ui-egui/src/managers/battman.rs
crates/ui-egui/src/managers/dimstyle.rs
crates/ui-egui/src/managers/named_vports.rs
crates/ui-egui/src/menus.rs
crates/ui-egui/src/mtext_editor.rs
crates/ui-egui/src/options.rs
crates/ui-egui/src/options/dialog.rs
crates/ui-egui/src/os_window.rs
crates/ui-egui/src/palettes.rs
crates/ui-egui/src/palettes/described.rs
crates/ui-egui/src/palettes/quickcalc.rs
crates/ui-egui/src/parametric.rs
crates/ui-egui/src/theme.rs
crates/ui-egui/src/viewcube.rs
docs/localization.md
NOTICE
BRAND-GUIDELINES.md
SOURCE-CODE.md
THIRD-PARTY-NOTICES.txt
docs/voidcad-distribution.md
licenses/windows-manifest.tsv
licenses/fonts/Hack-Regular.txt
licenses/fonts/OFL.txt
licenses/fonts/UFL.txt
licenses/fonts/emoji-icon-font-mit-license.txt
licenses/fonts/README.md
```
