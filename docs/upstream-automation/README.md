# CADCraft 由来の自動化設定

[保管先](cadcraft/) は VOIDCAD のコミット `15e59ca7` 時点の設定を元の相対配置で保存しています。GitHub が自動実行用に参照するリポジトリ直下の設定とは分けています。

| 保管先からの相対パス | 内容 |
| --- | --- |
| [.github/workflows/](cadcraft/.github/workflows/) | CI、定期ビルド、署名、配布、サービス通知など14件 |
| [.github/dependabot.yml](cadcraft/.github/dependabot.yml) | Cargo と Actions の定期バージョン更新 |
| [.github/nightly-signing-policy.json](cadcraft/.github/nightly-signing-policy.json) と [公開鍵](cadcraft/.github/nightly-linux-signing-key.asc) | CADCraft の Nightly 署名検証用 |
| [sonar-project.properties](cadcraft/sonar-project.properties) | 上流の SonarCloud プロジェクト指定 |
| [.coderabbit.yaml](cadcraft/.coderabbit.yaml) | 上流のレビュー除外設定 |

[既存のテスト](../../packaging/nightly-release-tests.py) はこの保管内容の整合性を検査します。VOIDCAD の新しいワークフローには別途テストを用意してください。

## VOIDCAD で再利用する場合

- 必要な処理を個別に選び、最初は手動実行、読み取り権限、外部送信なしで確認します。上流の製品名、リポジトリ、署名者、外部サービスや通知先を引き継がないようにします。
- 外部の共通ワークフローやアクションは呼び出し先まで確認し、検証済みのコミットに固定します。秘密情報の継承、書き込み権限、定期実行、料金は個別に判断します。
- 上流の更新を取り込む際は、ルートの `.github/workflows/`、`.github/dependabot.yml`、`sonar-project.properties` の再追加と、ルートの CodeRabbit 自動レビュー停止設定の上書きを確認します。
- Dependency graph、Dependabot alerts、セキュリティ更新の自動PR、GitHub Apps、Webhook は GitHub 側で別途管理します。
