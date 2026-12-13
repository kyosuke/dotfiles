# 実測と経緯

運用の前提そのものを変えるときに読む。通常の発注・検収では読まなくてよい。同じ検討を繰り返さないための記録なので、結論だけを運用側（`../SKILL.md`・`ordering.md`・`execution.md`・`review.md`・ランナーの reference）へ置き、根拠はここへ残す。

## ユーザーからの指示の履歴

運用側の規則は日付を持たずに書く。どの規則がいつ、どの観測を受けて決まったかはここで引く。

| 日付 | 指示 | 反映先 |
|---|---|---|
| 2026-08-09 | Codex が検査を実行できないことをプロファイルの根拠にしない。ネットワークが要る検証は開けて走らせ、都度の確認は要らない | `ordering.md` / `execution.md` |
| 2026-08-12 | 上位モデル（当時 `sol`、現在 `dev-max`）の発注は毎回許可を取る。消費が桁で違い、週次リミットに直接効く | `../SKILL.md` / `ordering.md` |
| 2026-09-11 | `~/.codex/config.toml` は書き換えず、モデルと推論量だけを調整する | `execution.md` |
| 2026-09-18 | `--mode full-access` を使わない。ネットワークが要るだけならランナーごとの手段で足りる | `execution.md` |
| 2026-09-18 | 権限の昇格は auto-reviewer に任せる。承認を人へ上げ直す設定変更を提案しない。「本当に危険な操作ならそこで弾かれる」 | `execution.md` |
| 2026-09-18 | 試験運用を終了し、タスクごとの記録をやめる。残す価値のある観測は `evidence.md` へ | `../SKILL.md` |
| 2026-09-24 | Orca を3つ目のランナーに加える | `../SKILL.md` / `runner-orca.md` |
| 2026-09-24 | GPT-6 の公開を受け、`dev-low`〜`dev-high` を `gpt-5.6-luna` から `gpt-6-luna` へ、`dev-max` を `gpt-6-astra` + `low` から `gpt-6-sol` + `xhigh` へ替える。`max` はコストが跳ねるので1段下げる。Fast・許可制は据え置き | `../SKILL.md` / `ordering.md` / `runner-herdr.md` |
| 2026-10-01 | Paseo をランナーから外す（今後使わない）。旧 reference（`runner-paseo`）を削除し、Paseo 固有の実測もここから消す | `../SKILL.md` / `execution.md` / `recovery.md` |
| 2026-10-01 | Codex のプラン変更と GPT-6.1 Sol の公開を受け、5段に組み替える。`dev-high` を `gpt-6.1-sol` + `low` + Fast、`dev-xhigh`（新設）を `gpt-6.1-sol` + `high`、`dev-max` を `gpt-6-astra` + `xhigh` にする。許可制は `dev-max` だけに残し、Sol までは許可なしで出す。`dev-low` は速さを買って `low` のまま残す | `../SKILL.md` / `ordering.md` / `runner-herdr.md` / `runner-orca.md` |
| 2026-10-01 | 書き込みを伴う委任を並列に出すときは、herdr・Orca それぞれの公式の手順で worktree を分ける。全体の速度を上げるため | `../SKILL.md` / `execution.md` / `runner-herdr.md` / `runner-orca.md` |
| 2026-10-01 | worktree の削除に、中身を見ないまま `--force` を使わない（「--forceは事故が起こる」）。変更が残っていたら中身を確かめ、不要と判断できれば消し、ユーザーでないと判断できないものだけ諮る（「大抵の場合はユーザーに確認しなくても不要かどうか判断できる」） | `execution.md` / `runner-herdr.md` / `runner-orca.md` |
| 2026-10-22 | OpenAI の使用量に余裕があるので、`gpt-6.1-sol` は常に Fast で出す。`dev-xhigh` を Fast 有りへ替え、`orca-review` も Sol の時は `service_tier=priority` を渡す | `../SKILL.md` / `ordering.md` / `runner-herdr.md` / `runner-orca.md` |
| 2026-10-28 | Codex アプリ内では herdr・Orca が無く使えなかったため、「見えなくてもいいのでとりあえず使える方法」として `codex exec` を最後のランナーに加える。承認は auto-reviewer へ回して固まらせない | `../SKILL.md` / `runner-exec.md` / `recovery.md` |
| 2026-11-22 | Orca bot のコード委任をネスト方式へ替える。bot は Claude の worker を立てるだけにし、worker が director として codex-director で Codex を起動・検収する。Orca 標準の bot の規則（コード作業は worker へ渡す）と、bot 自身が director になる旧手順が矛盾していたため。旧 reference（`runner-orca-bot`）を削除 | `~/.claude/CLAUDE.md` / `../SKILL.md` / `runner-orca.md` |
| 2026-11-22 | GPT-6.2 の公開を受け、推論量は据え置いてモデルだけ 6.2 系へ揃える。`dev-high` / `dev-xhigh` を `gpt-6.2-sol`、`dev-max` を `gpt-6.2-astra` にする。6.2 Sol は評価が割れているが「新しいの試してみないとわからない」。`gpt-6.1-terra` は採らない | `../SKILL.md` / `ordering.md` / `runner-herdr.md` / `runner-orca.md` / `runner-exec.md` |
| 2026-12-12 | GPT-6.3 Astra の公開を受け、4段に組み替える。`dev-xhigh`（`gpt-6.2-sol` + `high`）を廃止し、`dev-max` を `gpt-6.3-astra` + `high`（Fast なし）にする。`dev-low` / `dev-default` は据え置き。`dev-max` の許可制は「乱発されない仕組みがあれば外してよい」を受け、上げる条件を締めて外す | `../SKILL.md` / `ordering.md` / `execution.md` / `runner-herdr.md` / `runner-orca.md` / `runner-exec.md` |
| 2026-12-13 | `dev-high` を `gpt-6.2-sol` + `high`、Fast なしへ替える。luna + `high` でできない作業を担うので推論を下げず、Fast はやめてコストを抑える | `../SKILL.md` / `ordering.md` / `runner-herdr.md` / `runner-orca.md` / `runner-exec.md` |
| 2026-12-13 | codex-director から起動する Codex に `--dangerously-bypass-hook-trust` を付ける。Hooks need review で委任が止まるため。対象はオーナー管理の hooks.json と導入済みプラグインに限り、新しいプラグインの導入時は見直す | `execution.md` / `runner-orca.md` / `runner-herdr.md` / `runner-exec.md` |

## 試験運用の記録（終了）

2026-07-24 から 2026-09-17 まで、タスクごとに `~/.claude/codex-director/trial-log.md` へ記録を付けた（53タスク、約110KB）。項目はタスク概要 / プロファイル / 一度で完了したか / 修正依頼の回数 / 合否 / プロファイル選択の適否 / 1段下げたか / 権限の昇格。プロファイル体系を2回組み替え（`sol`/`terra`/`luna` の3段 → `luna` 既定 → Paseo のプロファイル4つ）、選択の根拠はこのファイルの「プロファイルの選択」へ昇格済みである。

2026-09-18 に終了した。理由は、ログが次のタスクで読まれる保証がなく、再発する制約は `references/` へ書くほうが効くからである。ファイルは履歴として残し、追記はしない。

## プロファイルの選択

**既定を `luna` にした根拠。** 試験運用19発注の内訳が `sol` 7 / `terra` 9 / `luna` 2 で上位偏重、うちログ自身の評価で `sol` 不要が2件。`luna` の2件はどちらも一度で合格した。`terra`（priority 2）はこの偏りを受けて段から外した。

**`luna` の射程。** 既定を変えた後の7発注は、`high` 3件と `medium` 2件が差し戻し0、`xhigh` 2件が差し戻し1〜2で、いずれも最終合格。`high` の射程に入ったのは、新規アダプタの追加、`defineWorkflow` の素関数化、クラスの private メソッド6本の自由関数化、`getWorkItem` の I/O と組み立ての分離。2ラウンド合計3657行を12ファイルへ分割して `tests/` の差分ゼロ、既存シンボルの消失も新規混入もゼロだった。以前なら `sol` を出していた種類の作業である。

**段を下げて通った例。** `terra` + `medium`（中間段に置いていた当時）が、コード・設定・生成型・仕様書・テストにまたがる7ファイルの移行を、指示していない箇所を grep で見つけて直すところまで一度で通した。`sol` から意図して下げた発注（設計判断を依頼文で全部確定させた5件の修正実装）も差し戻し0で合格した。逆に、判定条件を絞りすぎた依頼文が正しい実装を差し戻させた。

**差し戻しで段が下がって通った例。** `sol` の初回出力に対する差し戻しが `terra` + `medium` で通り、`terra` の差し戻しが `luna` + `low` で通った（どちらも `terra` を中間段に置いていた当時）。差し戻しで段を上げるのを既定にしない根拠はここにある。

**`medium` が値の導出で落ちた例。** 文書の構成・参照・コード読解を正しく処理しながら、期間計算の日付を1週ずらし、境界も誤った。差し戻しで日付をこちらで確定して渡すと、同じ段で一度で通った。

**`luna` の報告の裏取り。** 既存の分岐が例外を再生成すると報告したが、実際は呼び出しが `try` の外にあり再生成されなかった。同種の食い違いを `sol` は前の発注で自力で3件見つけていた。

**`luna` が全体の監査を浅く済ませた例（2026-10-07）。** 社内の TypeScript リポジトリのテスト整理（37ファイル・約18,000行・宣言507件、目標は宣言の1割＝51件の削除）で、候補の洗い出しを `dev-default` に出した。手順・目標・止める条件・候補ごとに求める根拠は依頼文で決め切っていた。返った候補は5件で、すべて1ファイルの約200行の範囲に集まっていた。届かない理由は領域ごとの一般論で、個々のテストを照合した記述は無かった。根拠の付いた候補の故障実験は実際に通っており、手を抜いたのは走査の範囲である。同じ目的の依頼文を当時の `dev-xhigh` へ出すと、37ファイルそれぞれの約束を書き出したうえで20件を削除し、9件の故障実験まで行った（ディレクター側でも4件を壊して確かめ、すべて検出された）。所要は約40分。ユーザーの見立ては「やることが明確なただの作業なら `luna` で問題ない」で、対象を列挙せず全体から選ばせる依頼が射程の外にある。`ordering.md` の「判断を任せる条件」には、こうした発注を一括で出す前にユーザーへ諮るとあり、このときは諮らずに `dev-default` で出していた。

**削除の代わりのテストを、条件を厳しくする変異だけで確かめた抜け（2026-10-08）。** 当時の `dev-xhigh`（`gpt-6.1-sol` + `high`）は、JST 週境界のテストを消す根拠に「`>=` を `>` に変えると代わりのテストが落ちる」を挙げ、ディレクターも同じ向きで確かめて通した。条件を外す変異（下限を消す）では、代わりのテストは落ちなかった。後段にも期間外を除く処理があり、広がった分を吸収していたためである。後のレビュー（`gpt-6.1-sol` + `high`）がこれを指摘し、1本を戻した。範囲や権限の条件を検証するテストを消すときは、条件を厳しくする変異と緩める変異の両方を入れる。

**単価（2026-07-30 の値下げ後、2026-07-31 確認）。** 100万トークンあたりの出力単価は `luna` $1.2 / `terra` $12 / `sol` $30、入力は $0.2 / $2 / $5（[OpenAI の告知](https://openai.com/index/advancing-the-price-performance-frontier-with-gpt-5-6/)）。`luna` は `sol` の25分の1で、推論量を `max` まで上げても桁が違う。倍率は入力にも同じだけ効くので、一次資料の通読や広域の走査を `sol` へ出すと週次リミットを1タスクで使い切る（2026-08-12、ユーザーからの指示）。

**GPT-6 への切り替え（2026-09-24 確認）。** 100万トークンあたりの出力単価は `gpt-6-luna` $0.5 / `gpt-6-sol` $10 / `gpt-6-astra` $50、入力は $0.1 / $2 / $10。Fast はいずれも2倍（[OpenAI の料金表](https://developers.openai.com/api/docs/pricing)）。`gpt-6-luna` は `gpt-5.6-luna` の半額で、`gpt-6-sol` は `gpt-5.6-terra` より安い。`dev-max` は `astra` の5分の1になる `sol` を選んだ（ユーザーの判断）。

**`dev-max` を `gpt-6-sol` + `xhigh` に置いた根拠（2026-09-24、10-01 に置き換え）。** OpenAI 公表のグラフ（スコア / 1タスクあたりのコスト）。

| ベンチマーク | `sol` + `high` | `sol` + `xhigh` | `sol` + `max` | `astra` + `low` |
|---|---|---|---|---|
| DeepSWE v1.1 | 65.3% / $0.64 | 66.6% / $1.00 | 68.8% / $2.74 | 67% / $1.60 |
| OSWorld 2.0 | 58.3% / $1.64 | 60.5% / $2.21 | 64.4% / $3.25 | 62.2% / $2.55 |
| AutomationBench 1.0.6 | 31.2% / $0.24 | 33.2% / $0.27 | 32% / $0.34 | 30.3% / $1.08 |

`astra` + `low` を全項目で上回るのは `max` だけだが、DeepSWE では `xhigh` から `max` でスコア +2.2pt に対しコストが2.7倍になる。`xhigh` は DeepSWE で `astra` + `low` に 0.4pt 届かないがコストは6割強、OSWorld では 1.7pt 下でコストは9割弱、AutomationBench では上回る。FrontierCode では `sol` + `xhigh` 48.4% / $1.37 が `astra` + `medium` 48.8% / $2.43 とほぼ並ぶ。いったん `max` に置いた後、コストを見て `xhigh` に下げた（ユーザーの判断）。OpenAI 自身は GPT-5.6 Sol + `high` の後継に `astra` + `low` を勧めている（[Kingy AI の集計](https://kingy.ai/blog/gpt-6-sol-vs-astra-effort-pricing/)、[OpenAI Community](https://community.openai.com/t/set-astra-low-medium-as-a-replacement-for-5-6-sol-high/1395421)、2026-09-24参照）。

**5段への組み替え（2026-10-01 確認）。** `gpt-6.1-sol` は 2026-09-29 公開で、単価は `gpt-6-sol` と同じ（入力 $2 / 出力 $10、キャッシュ入力 $0.10）。`codex debug models` のカタログに載り、`priority` に対応する。速度は `gpt-6-luna` が約140〜157 tok/s、`gpt-6.1-sol` が約67 tok/s（`max`）で、Fast は1.5倍速・料金2倍。公表値と第三者の集計（スコア / 1タスクあたりのコスト）。

| | DeepSWE v1.1 | OSWorld 2.0 | AutomationBench 1.0.6 |
|---|---|---|---|
| `luna` + `low` | 2.4% / $0.006 | 8.3% / $0.030 | 1.2% / $0.006 |
| `luna` + `medium` | 44.5% / $0.052 | 31.5% / $0.062 | 9.4% / $0.016 |
| `luna` + `high` | 59.3% / $0.084 | 41.4% / $0.12 | 14.5% / $0.021 |
| `luna` + `xhigh` | 61.3% / $0.11 | 46.7% / $0.16 | 12.6% / $0.025 |
| `luna` + `max` | 66.6% / $0.22 | 52.7% / $0.27 | 20.7% / $0.037 |
| `6.1-sol` + `low` | 64.4% / $0.17 | — | — |
| `6.1-sol` + `medium` | 73.0% / $0.42 | — | 31.7% / $0.19 |
| `6.1-sol` + `high` | 75.2% / $0.65 | — | — |
| `6.1-sol` + `xhigh` | 71.9% / $0.79 | — | — |
| `6.1-sol` + `max` | 71.9% / $1.57 | 71.4% / $1.27 | — |
| `astra` + `low` | 67.0% / — | — | — |
| `astra` + `xhigh` | 74.1% / $4.43 | — | — |
| `astra` + `max` | 73.2% / — | 73.5% / $9.3 | — |

- `luna` は `high` → `xhigh` の上積みが小さく（DeepSWE +2pt、AutomationBench は低下）、既定は `high` のまま据え置いた。`low` は探索の要る課題ではほぼ解けないが、Hex DataBench で所要時間が `medium` の約半分（63秒 / 117秒）なので、判断の残らない作業向けに残した（ユーザーの判断）。
- `6.1-sol` + `low` は `luna` + `max` とスコアもコストもほぼ並び、低い推論量での誤答率は 7.7%（`gpt-6-sol` は 11.4%）。遅いので Fast を付ける。
- `6.1-sol` は `high` が最高点で、`xhigh` 以上はスコアが下がりコストが上がる。旧 `dev-max`（`gpt-6-sol` + `xhigh`、66.6% / $1.00）より安く高い。
- `astra` は `low` だと `6.1-sol` + `high` を下回る。`xhigh` でも DeepSWE では上回らず、OSWorld や Artificial Analysis 指数（53 / $3.26、`6.1-sol` は 52 / $0.72）で僅かに上回る程度。逃げ道として `dev-max` に置き、許可制を残した。
- `6.1-sol` + `high` の DeepSWE のコストは出典で $0.65 と約 $1.50 に割れる。`6.1-sol` の推論量に対する非単調さはノイズの可能性もある。

出典（2026-10-01参照）: [Kingy AI（Luna）](https://kingy.ai/blog/gpt-6-sol-luna-specs-benchmarks-pricing-comparison/)、[Kingy AI（6.1 Sol）](https://kingy.ai/blog/gpt-6-1-sol-specs-benchmarks-pricing-task-costs/)、[Emergent](https://emergent.sh/learn/gpt-6-1-sol-benchmarks)、[Vellum](https://www.vellum.ai/blog/gpt-6-1-sol-benchmarks-explained)、[AI Agent Store](https://aiagentstore.ai/ai-models/reasoning-effort/gpt-6-luna)。

**GPT-6.2 への差し替え（2026-11-22 確認）。** `gpt-6.2-sol` / `gpt-6.2-astra` は 2026-11-17 公開。`~/.codex/models_cache.json` に載り、どちらも `priority`（Fast）に対応する。単価（100万トークンあたり、入力 / 出力）は Sol $2 / $10（6.1 と同じ）、Astra $8 / $40（GPT-6 Astra の2割安）。推論量ごとの DeepSWE 値は出ていないので、段の推論量は上の 2026-10-01 の表で決めたまま据え置いた。手元の値（スコア / 1タスクのコスト）:

| | `6.2-sol` | `6.1-sol` | `6.2-astra` | `6-astra` |
|---|---|---|---|---|
| DeepSWE v1.1 | 68.8%（`max`、第三者の集計で未検証） | 75.2% / $0.65（`high`） | 公表なし | 74.1% / $4.43（`xhigh`） |
| FrontierCode 2.0（`max`） | 43.8% / $1.29 | 39.0% | 44.2% / $5.97 | 42.8% |
| Terminal-Bench 4.0 | 56.1%（`medium`、Artificial Analysis） | 52.7%（`medium`） | — | — |
| Agents' Last Exam v1.1 | 73.0% / $1.32（`max`） | 72.5% | 78.3% / $2.89 | 73.1% / $8.99 |
| AA Coding Agent Index v2.1（Codex） | 50（6.1 から −3） | 53 | 53 | — |

- 6.2 Sol は指標で勝ち負けが割れ、根拠にしてきた DeepSWE では後退している。OpenAI の公表は 6.2 が上。試してみないと分からないというユーザーの判断で差し替えた。推論量ごとの DeepSWE 値が出たら `dev-high`（`low`）と当時の `dev-xhigh`（`high`）の置き場所を見直す。
- 6.2 Astra は公表値の範囲で GPT-6 Astra を上回り、1タスクのコストは3分の1未満。置き換えの不利が無い。
- `gpt-6.1-terra` + `medium` を `dev-high` に置く案は採らなかった。Terminal-Bench 4.0 で `medium` 35.8%（6.1 Sol `medium` 52.7%）、`low` での誤答率 16.7%（6.1 Sol 7.7%）で、OpenAI もソフトウェア開発には Sol / Astra を勧めている。
- 2026-11-22 時点で Orca の `models_cache.json` は 2026-10-11 取得のままで 6.2 が載っていないが、Orca から `dev-high` / `dev-max` の引数（`-s read-only` 付き）で起動すると、どちらも返事が返った。実行ログの `turn_context` には指定どおりのモデル・推論量・`auto_review` が載り、Sol のフッターには `fast` が出た。

出典（2026-11-22参照）: [DataCamp](https://www.datacamp.com/blog/gpt-6-2-astra-and-sol)、[DataCamp（Sol vs Opus 5.5）](https://www.datacamp.com/blog/gpt-6-2-sol-vs-claude-opus-5-5)、[geotoolbox](https://geotoolbox.ai/blog/gpt-6-2)、[Atomic Agent](https://atomicagent.io/blog/gpt-6-2/)、[OpenAI Community](https://community.openai.com/t/gpt-6-2-astra-and-sol-are-now-available/1417531)、[Emergent（Terra）](https://emergent.sh/learn/gpt-6-1-terra-benchmarks)。

**GPT-6.3 Astra と4段への組み替え（2026-12-12 確認）。** `gpt-6.3-astra` は 2026-12-11 公開。codex-cli 0.177.3 の `codex debug models` に載り、推論量 `low` / `medium` / `high` / `xhigh` / `max` / `ultra` / `persistent`、既定 `low`、`priority`（Fast、2倍速）への対応を確認した。カタログ説明は `gpt-6.2-astra` が “Previous generation model” に変わっていた。標準単価（100万トークンあたり、入力 / キャッシュ入力 / 出力）は `gpt-6.3-astra` と `gpt-6.2-astra` がともに $8 / $0.40 / $40、`gpt-6.2-sol` が $2 / $0.10 / $10、`gpt-6-luna` が $0.10 / $0.01 / $0.50。Fast はいずれも標準のちょうど2倍（[OpenAI 料金表](https://developers.openai.com/api/docs/pricing)）。Codex の Plus / Pro / Business では 6.3 Astra の使用枠が 6.2 Astra の3倍になった（[OpenAI 発表](https://openai.com/index/introducing-gpt-6-3-astra/)）。Artificial Analysis の第三者計測では、Astra `max` が 6.3 で指数64 / 1タスク $6.13、6.2 で62 / $4.00。Sol は `low` 41 / `medium` 53 / `high` 55 / `xhigh` 56 / `max` 57、`max` の1タスク $1.01。6.3 Astra の `low`〜`xhigh` の推論量別スコアは掲載されず、`persistent` は63で `xhigh` と `max` の間（[Artificial Analysis: GPT-6.3 Astra](https://artificialanalysis.ai/articles/gpt-6-3-astra-new-number-two-intelligence)、[Sol の推論量別集計](https://www.eesel.ai/blog/gpt-6-2-sol)）。実起動は `codex exec -s read-only -m gpt-6.3-astra -c model_reasoning_effort=low -c service_tier=priority` で応答を確認した。存在しない ID `gpt-6.3-astrax` は ChatGPT アカウントで未対応というエラーになった。

- 6.3 Astra は 6.2 Astra と同額の後継で、`max` の Artificial Analysis 指数は +2。置き換えの不利が無い。
- 6.3 Astra の推論量ごとの公表値は無い。`high` はユーザーの判断で、値が出たら見直す。
- 旧 `dev-xhigh`（6.2 Sol + `high`、Artificial Analysis 指数55）はユーザーの判断で廃止した。参考までに、Sol は `high` から上の伸びが小さい（`max` でも57）。
- 許可制を外した代わりに、`dev-high` で落ちた事実を条件にし、1作業1回までにした（`ordering.md`）。最初から `dev-max` を出す、何度も上げ直す、という使い方を条件で塞ぐ。

ただし発注1件のコストは、差し戻し1回で発生するディレクター側の検収サイクル（差分の読み直し、テストの再実行、追加の依頼文）より小さい。安いから下げるのではなく、依頼文で迷う余地を消せたから下げる。単価は判定の順序を覆さない。`models_cache.json` に単価は載っていないので、この数値は確認日つきの参考であり、判断に効くほどの差を感じたら出典を引き直す。サブスクリプション経由の実行では、請求は単価ではなくクレジット消費になる。

## service_tier（2026-08-10 実測）

ローカルの捕捉サーバーへ `-c model_providers.<名前>.base_url` で向け、実際のリクエスト本文を読んで確認した（`codex exec -m gpt-5.6-luna`）。

| 渡す値 | 送られる `service_tier` | 警告 |
|---|---|---|
| `priority` | `"priority"` | なし |
| `default` | フィールドごと無し | なし |
| `flex` / `standard` / `auto` / `scale` / `none` / 空文字 | フィールドごと無し | あり |
| `false`（真偽値） | 起動しない | `Error loading config.toml: invalid type: boolean` |

対応ティアに無い値でもオフにはなるが、`warning: Configured service tier ... will be omitted from requests.` が毎回ペインに出る（`flex` はスキーマにあっても GPT-5.6 の4モデルの対応ティアに無く、ここへ落ちる）。警告の有無だけでは、送っていないのかモデル既定の `priority` へ解決されたのかを判別できない。値を変えるときはこの方法でリクエスト本文まで読む。

GPT-5.6 の4モデルが対応ティアとして載せているのは `priority`（`service_tiers[].id`）と `fast`（`additional_speed_tiers`）だけである。

**`fast` と `priority` が同じものかは未確認。** Paseo は Fast のトグルで `service_tier = "fast"` を渡し、ソースのコメントは「Codex Fast は API の priority 処理とは別」と書く（2026-09-12参照）。`ordering.md` が `priority` を指定しているのは上の実測（`priority` だけが警告なしでリクエストに載る）に基づくが、`fast` を渡したときのリクエスト本文は測っていない。Fast の扱いを詰めるなら、同じ捕捉サーバーの手順で `fast` を測ってから決める。

## サンドボックスのネットワーク

**`network_access` の効果（2026-07-30 / 2026-08-05 実測）。** `sandbox_workspace_write.network_access = true` だけが実際に効く。

| 設定 | `127.0.0.1` への listen | `npm test`（workers プール込み） | 外向き通信 |
|---|---|---|---|
| 既定（未設定） | `EPERM` | pool startup error、サマリ行なし | DNS 解決不可 |
| `network_access = true` | 成功 | 10ファイル / 121件 通過 | HTTP 200 |

ファイル変更を許した委任実行でも121件通過を確認した。ペイン起動時に `-c` で渡した場合、効果はそのセッションに閉じる（2026-08-05、Codex 0.146.0 で `LISTEN OK` / `OUTBOUND OK 200`。同時刻に config.toml 未設定のまま `codex exec` を既定で走らせると `EPERM` / `ENOTFOUND` のままだった）。

**ループバックだけを開ける方法は無い（0.145.0 で実測）。**

- `sandbox_workspace_write.allow_local_binds` は存在しないフィールドとして拒否される。
- `permissions.network.mode` / `.allow_local_binding` / `.domains` は config 検証を通るが、workspace-write の挙動を変えない（`allow_local_binding = true` でも listen は `EPERM`、外向きもブロックされたまま）。`[permissions]` はプロファイルを選んで使う系統である。
- `features.network_proxy` は実在し、有効にすると実際に通信を遮断する（`curl: (56) CONNECT tunnel failed, response 403`）。ただし `network_access = true` と併用しても listen は `EPERM` のままだった。プロキシ経路にすると直接ソケットを失うため、必要なローカルバインドのほうが消える。`permissions.network.domains` で許可したドメインも 403 になった。

Seatbelt 側にはループバック限定のルール（`(allow network-inbound (local ip "localhost:*"))`）が存在し、`CODEX_NETWORK_ALLOW_LOCAL_BINDING` という環境変数も binary に含まれる。将来この組み合わせが設定から届くようになったら、外向きを閉じたまま有効化する価値がある。

**コマンド単位の昇格でネットワークが取れる（2026-09-18 実測）。** Paseo 0.8.0 / Codex 0.154.0、`codex/gpt-5.6-luna` + `high` + `--mode auto-review`、cwd は dotfiles。rollout の `turn_context` は `approval_policy: on-request` / `approvals_reviewer: auto_review` / `sandbox_policy: {workspace-write, network_access: false}` / `permission_profile.network: restricted`。

| 試行 | 結果 |
|---|---|
| 昇格なし `curl https://api.github.com` | 終了コード6 `curl: (6) Could not resolve host` |
| 昇格なし `curl https://registry.npmjs.org/` | 同上 |
| 昇格なし `127.0.0.1` へ listen | `PermissionError: [Errno 1] Operation not permitted` |
| 昇格あり `curl https://api.github.com` | 終了コード0、`200`。所要17秒 |

昇格時に Codex が発行したのは `tools.exec_command({..., sandbox_permissions: "require_escalated", justification: "...", prefix_rule: ["curl"]})`。`paseo permit ls` は空のままで、アプリにもダイアログは出ず、人は一度も答えていない。auto-reviewer が処理している。ユーザーの方針はこれを許容する（2026-09-18。「本当に危険な操作ならそこで弾かれる」）。

`--mode full-access` は、この実測までディレクターの裁量で選べる運用になっていた。ユーザーの許可を取らないまま `danger-full-access` を当てた発注が3件ある（2026-09-11、09-17×2。いずれも社内リポジトリ）。

**書き込み範囲。** `workspace-write` は作業ツリー以外に `/tmp` 配下も既定で書ける（`sandbox_workspace_write.exclude_slash_tmp` の既定が `false`。[`config.schema.json`](https://github.com/openai/codex/blob/main/codex-rs/core/config.schema.json)、2026-08-12参照）。委任で実測し、`/private/tmp` 配下のスクラッチパッドへ承認なしで書き込めた。収集役の出力経路には使わない（書き込みを開けると同じ作業ツリーで並列に走らせられなくなる）。

## ランナー越しの運用（2026-08-05 / 08-09 / 08-12 / 09-11 実測）

herdr のペインで測った値。ランナーに依らない項目（所要時間、読み取り量、`codex exec` の挙動）は Orca でもそのまま効く。

- 幅81桁（325x98 のタブで兄弟ペインがある状態から右へ割った値）でも Codex の TUI は崩れず、237行規模の報告も欠落なく回収できた。単一ペインのタブなら162桁になる。
- `--no-alt-screen` 付きで `recent-unwrapped` が262行（対象5ファイル全項目、冒頭のマーカーも残る）、81桁のペインでも213行を全項目そろって回収できた。同じ依頼を短い応答で走らせたときも40行返った。付け忘れた同構成では0行だった。
- 読み取りは常に下端が基準である（500行の出力を `--lines 10` で読むと 493〜500 が返り、1〜10 は返らない）。
- 所要時間は読み取りだけの小さな依頼で12〜40秒、実装を伴う依頼は20分超。開始3分後はまだ調査中だった。
- `-c model_reasoning_effort=none` で起動したペインは、フッターに `gpt-5.6-luna default fast` と出しながら `/status` は `reasoning none` を返した（2026-08-12）。起動直後のバナーは `/status` と一致した。
- 承認プロンプトは `send-keys esc` で却下でき、ファイルは作られなかった。承認の代理入力はclassifierに止められる。
- 素の shell の `codex resume` はランナーの管理外に出る。起動引数として `resume <UUID>` を渡す形で復旧できた（2026-08-09、herdr 0.8.0 / Codex 0.146.0）。
- `codex exec` をヘッドレスで走らせると、`approval_policy = on-request` では承認待ちのまま標準出力へ1バイトも出さずに固まる（2026-08-12、27分放置）。
- `codex exec` に `-c approval_policy=on-request -c approvals_reviewer=auto_review` を渡すと固まらない。ネットワークを閉じたサンドボックスで `curl` が失敗したあと、Codex は `require_escalated` を出し、auto-reviewer が承認して11秒で完了した（2026-10-28、Codex 0.164.0）。`exec resume` で `sandbox_mode` を渡さないと、read-only で起動したスレッドが `workspace-write` に戻った。
- 同日、推論量 `low` で「列挙します」とだけ返って終了し、`.events.jsonl` に `command_execution` が無い例があった。

**ペインの記録が事実と食い違った例。** listen の可否を調べさせたとき、最終報告は `EPERM` と書いていたが、画面に見えていたのは `TIMEOUT` と `SERVER_CLOSED` で、畳まれた行（`… +464 lines`）に本当の出力があった。追試すると `EPERM` が事実で、`TIMEOUT` は Codex 自身のスクリプトに残ったタイマーの出力だった。

## 依頼文と検収の事故

**依頼文をシェルへ埋め込んだ事故。** 文中のバックティックがコマンド置換され、`` `wrangler dev` `` が起動して残り、仕様の核が欠落した依頼文が渡った。Claude Code の classifier は権限昇格の文言を含むヒアドキュメントを止めた。

[Anthropic の Prompting best practices](https://platform.claude.com/docs/en/docs/build-with-claude/prompt-engineering/claude-prompting-best-practices) は禁止より要望と背景を書くよう勧める。[OpenAI の GPT-5 prompting guide](https://developers.openai.com/cookbook/examples/gpt-5/gpt-5_prompting_guide) は GPT-5 が矛盾する指示の調停に推論を費やすと説明している（いずれも2026-08参照）。

**脆い手段を選ばれた2件。** 生成バンドルを読む検査で「バンドラ生成の識別子に依存しない形にする」と差し戻したら、依存先が `default: () => ident` という出力形状へ移り、ブレースを数える手書きのパーサ100行が入った（検査を取り下げ、依存バージョンの固定へ振り替えた）。エラーメッセージが呼び出し側の引数名を指すことだけを条件にしたら、上流の Error を `replace(/\bfrom\b/g, "startDate").replace(/\bto\b/g, "endDate")` で書き換える実装が来た（"to" は英文に普遍的に現れるので、上流の文言が増えるだけで別の箇所が壊れる）。どちらも条件の照合だけでは合格になる。

**範囲を広げたgrep。** `grep -rn "対象Project外" src scripts tests` を検収条件にしたところ、消したかった箇所とは別に、本番の別経路の表示名として使われていた文字列まで消えた。条件の照合では指示どおりに見え、`git diff` の通読で発見した（社内の TypeScript リポジトリ、2026-08-06、4回発注のうち1回）。

**型定義と実データのずれ。** `projects: Array<...>` が必須の型定義を根拠に依頼したところ、DBの実データにはプロパティ自体がなく、新規スクリプトが `Cannot read properties of undefined` で落ちた。本番コードはvalibotのパースで `?? []` を通るため無傷だった（同上、別の1回）。

**検証できない詳細を受入条件に書いた2件。** 本番 D1 からローカル D1 へデータを移す実装で、除外対象を `sqlite_%` と `d1_migrations` に限ると指定したら内部テーブル `_cf_KV` を拾って rowid 不在で落ち、`BEGIN` / `COMMIT` の維持を指定したらローカル D1 がトランザクション文を拒否して落ちた。どちらもネットワークが要るため Codex 側では検証できない。

**検査コマンドの取り違え。** `npm run format` が check モードの環境で、Codex が自力で `format:write` へ切り替えた。

**テストが走らないまま「完了」。** workers プールの起動に失敗して新規4件が1件も走らず、vitest は起動できたプールの36件だけを passed として表示した。この報告は `sol` の発注で出た。

**層をまたぐ代入が検証されていなかった。** 正規化結果を保存層へ渡す `linkedWorkItemNodeIds: item.linkedItemIds` を `[]` に書き換えても305件が全部通った。新規テスト5件がすべて末端の repository API を直接呼び、フィールドを手渡していたためである。

**`git checkout` で成果物を消した。** 検収でファイルを壊した後の復元に `git checkout src/activity-observer/team-digest.ts` を打ち、Codex の変更5箇所を消した（差分を読んだ直後だったため手で復元でき、`git diff` が元の差分と一致することまで確認して復旧した）。

**formatter による再flow。** oxfmt が移動先で三項演算子を1行へ畳み、冗長な括弧を落としたので、純粋な移動でも差分が数百行になった。宣言単位・リテラル単位の照合（`review.md`）はここから来ている。2ラウンド・3657行の分割では CHANGED 37件がすべて `export` の付加と再flowだけだった。SQL 30本・GraphQL 44本の一致も一発で確認でき、唯一出た差分も `${field}` → `${input.field}` の引数名変更だと即断できた。

## 文章成果物の観測

**節末の言い直し（2026-08-06、knowledge リポジトリ、`luna` + `high` 2本）。** 節末に前段の要約が積まれた（3節中2節と4節中3節、どちらも差し戻し1回で解消）。分量の下限を書かなかった2本目でも出たので、下限を外すだけでは足りない。

**枠を増やすと継ぎ目が崩れる（2026-08-11、同リポジトリ、4件連続）。** 見出しを列挙して「これ以外の節を作らない」と書いた回は、節を増やす癖と同じ主張の重複が止まった。代わりに、地の文の句点の脱落、出典3要素を1文へ詰め込む、コードブロック直後に導入なしで始まる箇条書き、「対処は〜させる」の主述のねじれが出た。指定した項目は全部埋まっているのに、つなぎだけが雑になる。4件はいずれも事実関係と検査を初回で通し、落ちたのは文体だけで、差し戻し1〜2回で合格した。

## Orca（2026-09-24 実測）

Orca 1.4.210 / Codex 0.156.1、`gpt-6-luna` + `low` + `service_tier=priority` + `-s read-only`、cwd は dotfiles。読み取りだけの発注（SKILL.md の列挙、5件）と、ネットワークの昇格を求めさせる発注（`curl -sI`）を、同じターミナルで順に出した。

- **`tui-idle` は完了を表さない（1.4.219 で解消。下記）。** 送信の直後に待つと、`send` の `stages` が `turn_started` まで進んでいるのに、`terminal wait --for tui-idle` は1〜2秒で `result.wait.satisfied: true` を返した。その時点で Codex は作業中で、`terminal show` の `title` 先頭にはスピナーが回っていた。代替画面の有無に関係なく、2回とも同じだった。
- **画面の読み取りは報告に使えない。** `terminal read` の `source` は `stream` で、PTY の生の出力を返す。報告の行の間に、再描画の断片（`WorkWorkWork…`、入力欄とフッターの繰り返し）が挟まる。`--no-alt-screen` の有無で差は無かった。
- **実行ログは完全だった。** `$ORCA_CODEX_HOME/sessions/…/rollout-*.jsonl` の `task_complete.last_agent_message` が報告の全文を改行つきで持ち、`turn_context` には起動引数どおりの `model: gpt-6-luna` / `effort: low` / `approval_policy: on-request` / `sandbox_policy: read-only` が載った。`session_meta` にはターミナルのハンドルも Orca の変数も載らないので、ターミナルとログの対応は依頼文の本文で取る。
- **承認待ちの見え方。** 昇格の要求で止まると、`title` が `[ ! ] Action Required | …` に、`agentWait` が `{source: prompt-text, reason: agent-interactive-prompt}` に変わった。`terminal read` の末尾にコマンド・理由・選択肢が出た。ESC を送って却下すると、実行ログに `turn_aborted` が残り、`title` は元に戻ったが、`agentWait` は同じ `since` のまま残った。
- **`terminal close` の戻り値。** 3回とも `ok: false`（`terminal_stop_unverifiable`、`ptyKilled: false`）が返ったが、タブは `terminal list` から消え、`pgrep -f` でも起動コマンドは残っていなかった。
- **Codex の設定の置き場所。** `ORCA_CODEX_HOME` は `~/Library/Application Support/orca/codex-runtime-home/home` で、`config.toml`・`models_cache.json`・`sessions/` を独自に持つ。`config.toml` はリンクではない複製で、Orca のフック（`hooks.json`）の設定が足されている。
- **Orchestration を採らなかった理由。** `orchestration worker-start` は `--model` / `--effort` しか持たない（`--help`、1.4.210）。`worktree create --agent codex` はモデルや推論量の引数を受け付けない（`orca skills get orca-cli`）。
- **承認の既定（2026-09-29 実測）。** どちらの `config.toml` にも `approvals_reviewer` の指定が無く、起動引数で省くと `turn_context.approvals_reviewer` が `user` になり、承認がすべて人へ上がった。

## Orca の tui-idle（2026-10-03 実測）

Orca 1.4.219、`gpt-6.1-sol` + `high` + `-s read-only`、cwd は dotfiles。

- **起動待ち。** `terminal create` の直後に `wait --for tui-idle --timeout-ms 60000` で待つと、2回とも約6秒で `result.wait.satisfied: true` が返り、その時点で画面に `Ask Codex` が出ていた。続けて送った依頼は `turn_started` まで進んだ。`-a never` を足しても同じだった。
- **完了待ち。** ターンの開始後に待つと、2回とも Codex の作業が終わるまで返らなかった（21秒と約2分半）。返った時点で実行ログの最後は `task_complete` だった。1.4.210 で見た、作業中に1〜2秒で返る挙動は再現しなかった。
- **承認待ち。** `-a on-request` で昇格を求めて止まると、`wait` は `result.wait.satisfied: false`、`result.wait.blockedReason: agent-interactive-prompt` で返った。
- **最後のターンの状態での判定（codex-director の手順で実測）。** `dev-low` + `-s read-only` の同じスレッドへ3ターン送った。完了したターンは最後の行が `task_complete` で、報告は実物と一致した。送信直後に ESC で中断したターンは `task_started` に続いて `turn_aborted` が足され、`tui-idle` も `result.wait.satisfied: true` で返った。終わりの行の数を比べる旧方式ならこれを完了と取り違え、前のターンの `task_complete` を報告として読んでいた。中断の後に送ったターンは、作業中が `task_started`、待機後が `task_complete` になった。ログは送信後に依頼文の先頭行で特定でき、`turn_context` は起動引数どおりだった。
- **画面の読み取り。** `terminal read --screen` は描画された画面を `source: screen` で返した。報告の全文は画面に収まらないことがあるので、回収は引き続き実行ログから取る。

## Orca の実行ログと起動（2026-10-07 実測）

`dev-default` と当時の `dev-xhigh` をネットワークを開けて社内の TypeScript リポジトリで起動した。

- **auto-reviewer のログ。** `approvals_reviewer=auto_review` で動くと、auto-reviewer が依頼文を含む自分の rollout を、本体と同じ起動時刻（ファイル名の時刻部分が同じ）で書いた。依頼文の先頭行で探して名前の最新を取るとこちらを掴み、`task_complete.last_agent_message` は審査結果の JSON（`{"risk_level":"low",…}`）だった。`turn_context.model` が `codex-auto-review`、`sandbox_policy` が `read-only` なので、それで除ける。
- **時間切れの返り値。** `wait --for tui-idle --timeout-ms 560000` が時間切れで返ったとき、`satisfied` は `false` ではなく `null` だった（3回）。実行ログの最後は `task_started` のままだった。この記録も `.result.satisfied` を読んだパス違いだった可能性が高く、実際の状態は `result.wait.satisfied` にある。
- **初回のワークスペース信頼。** Codex を初めて起動した repo では、`tui-idle` が `result.wait.satisfied: false`、`result.wait.blockedReason: agent-trust-workspace` で返り、画面にフォルダを信頼するかの確認が出た。ユーザーが画面で答えると、次の待機は `result.wait.satisfied: true` になった。2回目の起動では出なかった。

## Orca の tui-idle 待機ループ（2026-11-23 実測）

原因は jq が `.result.satisfied`（常に null）を読んでいたことだった。複数ターミナルのループは20分で1万回以上、ディレクター自身の待機も同じ誤りで20分空回りした。終わった Codex に対する `terminal wait` は約0.09秒で `result.wait.satisfied: true` を返し続けていた。時間切れは `ok: false` / `error.code: timeout`、終了したターミナルは `error.code: terminal_exited`、存在しないハンドルは `error.code: runtime_unavailable` だった。`terminal_exited` はシェルが実際に終了した後に返り、そのターミナルは `terminal show` で `connected: false`、`terminal list` には出なかった。

## Orca の実行ログの場所（2026-10-19 実測）

社内の Astro サイトで、`orca terminal create --command 'codex -m gpt-6-luna …'` で起動した。

- **ログは `~/.codex/sessions` に書かれた。** `$ORCA_CODEX_HOME`（`~/Library/Application Support/orca/codex-runtime-home/home`）には `config.toml`・`auth.json`・`logs_2.sqlite` などはあったが `sessions/` が無かった。2026-09-24 は `$ORCA_CODEX_HOME/sessions` だったので、どちらに書かれるかは決め打ちしない。
- **`ORCA_CODEX_HOME` が空だった。** ディレクター側の Claude Code のシェルには `ORCA_TERMINAL_HANDLE` はあったが `ORCA_CODEX_HOME` が無く、`"$ORCA_CODEX_HOME/sessions/…"` が `/sessions/…` に展開されて no matches で落ちた。
- ログの選び方（依頼文の先頭行で探し、`turn_context.model` が `codex-auto-review` でないもの）は `~/.codex/sessions` でもそのまま効いた。起動引数（`gpt-6-luna`・`high`・`approvals_reviewer=auto_review`）も効いていた。
- 初回起動では今回も `agent-trust-workspace` が `tui-idle` から即座に返った。

## Orca bot の監督経路（2026-11-22 実測）

この経路（bot 自身が director になり、`terminal create` した Codex を `worker-start --terminal` で監督する）は同日に退けた。理由と比較は次の節。ここの観測のうち、ネスト方式でも効くもの（dispatch された worker からの `--terminal` の拒否、`--base-branch` がローカルの ref で解決されること、`worktree rm` の後に残るブランチ）の運用は `runner-orca.md` にある。

Orca 1.4.269、dotfiles の使い捨て worktree で `dev-low` の Codex を `terminal create --command` で起動し、dispatch されていない素のシェルを coordinator 代わりにして試した。`--item` だけは bot の Home chat から確かめた。

- `worker-start --spec-file … --terminal <handle>` は `--task` も `task-create` も無しで通り、Task・Run（`runCreated: true`）・Dispatch が作られた。Codex は前置きどおり `worker_done` を `--report-path` 付きで送った。
- dispatch された worker のシェルから `--terminal` を付けると「A worker starts helpers in a new agent on this host; omit --on and --terminal」で拒否された。
- `--item` を `--terminal` と併用すると、bot 以外からは「Only a bot writes items, from one of its own chats」で拒否された。併用そのものは引数の誤りにならなかった。
- bot の Home chat から `worker-start --environment local --spec … --terminal <handle> --item <n> --json` を実行すると通り、`dispatchId`・`taskId`・`state: ready` が返った。`bot item show` では item に `dispatch:<id> · <タイトル> · working` として結び付き、item は In progress になり、イベントに `linked dispatch:<id>` が残った。
- `check` の表示では `reportPath` はパスだけで、中身は展開されなかった。`inbox --json` の簡易表示では payload の `outcome`・`reportPath` が落ち、`--full` で載った。
- `send --to dispatch:<id>` を終わった worker へ送ると `delivery: follow_up` で新しい Dispatch になり、同じ Codex の実行ログに2つ目のターンが足された。
- 上の bot の chat からの試験は Codex を `-s read-only` で起動していた。worker は `worker_done` が Codex のサンドボックスに `runtime_access_denied` で拒否されたと出してターンを終え、Orca は `worker_done` 無しの escalation（`stopReason: finished`）を bot に送った。読み取り専用の Codex は `orca` CLI を呼べず、`worker_done` も `ask` も送れない。
- 外部ターミナルの worker に `worker-stop` を送ると `stop_unknown`（「The worker terminal is external; no terminal was closed.」）が返った。
- 外から渡したターミナルは終了後も `terminalState: retained` で、`worker-release` は `reason: external_terminal`・`processAction: none` で閉じなかった。`terminal close` で閉じた。
- `worktree create --base-branch main` はローカルの `main`（`origin/main` より古い）から作られた。`worktree rm --force` の後、ブランチが残った（2026-10-01 は消えた）。

## Orca bot のネスト方式（2026-11-22 比較）

同じ小タスクを、bot 自身が director になる上の経路と、bot が Claude の worker を立て、その worker が director として codex-director を使う経路とで比べた。後者を採った。

- bot の会話に入るのが worker の結果通知だけで済んだ。前者は Codex の起動・待機・検収の出力がすべて bot の会話に積もる。
- Orca 標準の bot の規則（コード作業は自分の agent の worker へ渡し、bot 自身は対象リポジトリを見ない）とそのまま合う。前者は CLAUDE.md の指示とこの規則が食い違い、bot の判断がぶれた。
- dispatch された Claude worker の環境には `ORCA_BOT_TOOLS_TOKEN` が引き継がれず、`ORCA_TERMINAL_HANDLE` が入った。worker の中の codex-director は `runner-orca.md` の経路（`terminal create` → `tui-idle` → `terminal send` → 実行ログ回収 → `terminal close`）に当たり、そのまま通った。
- 詰まったのは `terminal create` に付いた、ターミナルを discoverable にできないという warning だけで、`terminal focus` で解消した。

## worktree（2026-10-01 実測）

Orca 1.4.217、cwd は dotfiles（`feat/codex-director-gpt61` ブランチ、未コミットの変更あり）。Codex は起動せず、worktree の作成から削除までを確かめた。

- `orca worktree create --name cd-wt-probe --no-parent --setup skip --json` は `result.worktree.id`（`<repoId>::<パス>`）・`path`（`~/orca/workspaces/dotfiles/cd-wt-probe`）・`branch`（`refs/heads/kyosuke/cd-wt-probe`）を返し、`startupTerminal` は `null` だった。`terminal list` には fish のターミナルが1つ載った。
- 起点は今いるブランチではなく `main`（8c1e78a）で、元の作業ツリーの未コミットの変更は入っていなかった。
- worktree で既存ファイルを変更し、新規ファイルを足して `git add -N .` → `git diff --binary` で取ったパッチは、元の作業ツリーで `git apply --check` を通った。
- 変更が残ったままの `orca worktree rm` は `runtime_error` で止まり、`--force` を付けると通った。ディレクトリも、`git worktree list` の登録も、ブランチも消えた。`--force` は実験の後始末として使ったもので、運用では使わない（同日、ユーザーからの指示）。

herdr（0.9.3）は、このセッションが Orca の中だったので実測していない。`runner-herdr.md` の手順は公式の CLI リファレンスとスキルに基づく。初回に使ったら、返り値の形と `worktree remove` のあとに残るものを確かめ、ここへ書く。
