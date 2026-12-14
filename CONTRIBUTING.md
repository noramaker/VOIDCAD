# VOIDCAD への参加 / Contributing to VOIDCAD

VOIDCAD Project Founder & Maintainer — Kazuhiko Ohira ([@noramaker](https://github.com/noramaker))

## 日本語

日本語・英語のどちらでも参加できます。VOIDCAD 固有の報告や提案は、公開後の VOIDCAD リポジトリで受け付けます。派生元の CADCraft とは窓口が異なります。

### GitHub Issues

まず既存の Issue を検索し、同じ問題があれば再現情報を追記してください。

- **不具合報告**には、VOIDCAD のバージョン、OS、表示言語、再現手順、期待した結果、実際の結果を記載してください。添付する図面や画像から顧客情報や機密情報を除いてください。
- **機能提案**には、実際の作業で困っている点、現在の回避方法、希望する操作と結果を記載してください。
- 脆弱性は公開 Issue に書かず、GitHub の非公開の脆弱性報告機能が利用できる場合はそちらを使用してください。

### GitHub Pull Requests

1. 大きな変更は先に Issue で相談してください。VOIDCAD をフォークし、公開リポジトリの既定ブランチから作業ブランチを作成します。
2. 一つの目的に絞ってコードや文書を改良し、必要なテストを追加します。表示文は翻訳機構を通し、既存の帰属表示を維持してください。
3. Rust の変更では `cargo fmt --all -- --check` と対象クレートのテストを実行します。UI の例は `cargo test -p cadcraft-ui-egui --lib` です。
4. VOIDCAD に PR を送り、関連 Issue、変更理由、確認手順、結果、未実施のテストを記載してください。画面変更には可能なら画像を添えます。管理者がレビューします。

自分が提供する権限を持つ内容だけを提出してください。コードの貢献は [MIT](LICENSE-MIT) OR [Apache-2.0](LICENSE-APACHE) で提供してください。第三者素材の出典・許諾条件や AI 支援の内容を明記し、[ブランド利用方針](BRAND-GUIDELINES.md) を確認してください。

## English

We welcome contributions in English or Japanese. Once the VOIDCAD repository is public, use its GitHub Issues and Pull Requests for VOIDCAD changes. CADCraft has a separate upstream project.

### GitHub Issues

Search existing issues first and add reproduction details to matching reports.

- **Bug reports** should include the VOIDCAD version, OS, UI language, steps to reproduce, expected result and actual result. Remove client and confidential data from drawings and screenshots.
- **Feature requests** should describe a real workflow, current workarounds and the desired interaction and outcome.
- Keep vulnerabilities out of public issues. Use GitHub private vulnerability reporting when available.

### GitHub Pull Requests

1. Discuss large changes in an issue first. Fork VOIDCAD and create a branch from the public repository’s default branch.
2. Focus each code or documentation change on one goal. Add relevant tests, use the translation system for UI text and preserve existing credits.
3. For Rust changes, run `cargo fmt --all -- --check` and tests for affected crates. For UI work, run `cargo test -p cadcraft-ui-egui --lib`.
4. Open a PR against VOIDCAD for maintainer review. Link related issues, explain the change, and list verification steps, results and skipped checks. Include screenshots for visual changes when possible.

Submit only work you have authority to contribute. Offer code under [MIT](LICENSE-MIT) OR [Apache-2.0](LICENSE-APACHE). Document third-party sources, permissions and AI assistance. Review the [brand policy](BRAND-GUIDELINES.md).
