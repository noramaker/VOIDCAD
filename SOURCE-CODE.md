# VOIDCAD v0.1.0-alpha のソースと再配布情報

VOIDCAD は [CADCraft v0.22.0](https://github.com/storytold/cadcraft/tree/8273ef22d6170d81c2aeec8bcf5d53d9f8c02ff0) に日本語 UI、フォント選択、製品名、設定先とロゴの変更を加えた独立プロジェクトです。リンク先は変更前の上流ソースです。VOIDCAD の公開先は未定です。

## MPL-2.0 対象ソース / Source availability

The following source code is available under the Mozilla Public License 2.0.
Follow the links below to obtain the exact dependency sources at no charge.
VOIDCAD applies no local modifications to these two packages. The MPL applies
to the covered files. Recipients retain their rights in that source code.
See the [MPL 2.0 text](licenses/dwg/acadrust-MPL-2.0.txt) or [Mozilla](https://www.mozilla.org/MPL/2.0/).

| Component | Source and version |
|---|---|
| acadrust 0.6.9 | [Browse commit 468b9d8e](https://github.com/storytold/acadrust/tree/468b9d8e317755209020d5d3f2f1c8a76210c47f) · [Download ZIP](https://github.com/storytold/acadrust/archive/468b9d8e317755209020d5d3f2f1c8a76210c47f.zip) |
| option-ext 0.2.0 | [Browse source](https://docs.rs/crate/option-ext/0.2.0/source/) · [Download Cargo source archive](https://static.crates.io/crates/option-ext/option-ext-0.2.0.crate) |

- acadrust は craft-dwg 経由の依存です。ACadSharp 由来の MIT 表示は [元の通知](licenses/dwg/acadrust-THIRD_PARTY_NOTICES.md) と [NOTICE](NOTICE) にあります。
- option-ext は dirs-sys 0.5.0 経由の依存です。Windows 実行ファイルへの実収録は未確定ですが、入手先を掲載しています。配布元アーカイブは tar.gz 形式です。Cargo.lock の SHA-256 は `04744f49eae99ab78e0d5c0b603ab218f515ea8cfe5a456d7629ad883a3b6e7d` です。
- これらのファイルを改変して再配布する場合は、その改変を含む対応ソースを MPL-2.0 に従って提供し、入手手順を更新してください。

その他の依存関係は [第三者通知](THIRD-PARTY-NOTICES.txt) と [出典一覧](licenses/windows-manifest.tsv) を参照してください。wgpu-hal 30.0.1 の上流版からの差分は [CADCraft の変更記録](vendor/wgpu-hal/CADCRAFT.md) に記載されています。
