# R13 草稿検証（`13_verifier`, `mode: draft`）外部チャット委託ガイド（`P1`〜`P3`）

草稿 `P1`, `P2`, `P3` の検証者は**互いに独立に**動かす必要があります。必ず **別々の新しいチャット** に 1 本ずつ添付し、下のプロンプトを送ってください。

## 作業資料ファイル一覧
1. `record/scratch/R13/external_draft_verify/verify_draft_R13_P1.md`（草稿 `R13-P1` の `draft` 検証用）
2. `record/scratch/R13/external_draft_verify/verify_draft_R13_P2.md`（草稿 `R13-P2` の `draft` 検証用）
3. `record/scratch/R13/external_draft_verify/verify_draft_R13_P3.md`（草稿 `R13-P3` の `draft` 検証用）

## 共通依頼プロンプト

```text
添付のワークパッケージ内の仕様・対象目標・台帳補題のみを根拠として、第7節の草稿を `mode: draft` で厳密かつ敵対的に検証してください。

厳守事項：
1. 各補題（`D-L1`, `D-L2`, ...）を 1 ステップずつ自分で検算し、退化ケース（`X = ∅`, `F = ∅`, 1点空間等）、引用する `[L-xxxx]` の全仮定充足、反例の有無を確認し、`lemma_verdicts` に全補題の個別判定を入れてください。
2. 出力は第2節の `schemas/13.json`（`mode: "draft"`）に厳密準拠した **妥当な JSON のみ**（コードブロック外に文字を出さない）を返してください。
3. JSON の文字列値の中には LaTeX バックスラッシュ（`\in`, `\tau`, `\\` 等）を含めず、Unicode 記号（`∈`, `⊆`, `⋃`, `ℕ` 等）とバッククォートのみで記述してください。
```
