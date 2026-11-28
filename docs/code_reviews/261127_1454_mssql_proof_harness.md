# Код-ревью — проверки MSSQL, замечания №50

**Date:** 28.11.2026 00:22 +0300
**Target:** BUNDLE=current bundle_sha256=fd3a8bf33e2469b37764562910b6f23b4f28cf7c842e0e3be24f3bb2d936d14d
**Spec:** docs/plans/261127_1454_mssql_proof_harness.md
**Status:** ✅ OK

ОК: B1 исправлен и независимо проверен; новых code/contract findings нет. Четыре Reviewer offline цели прошли, включая108 тестов, и единственная Reviewer попытка Q7 дала новый exact9/0/0/0 JUnit на том же снимке, что Coder. Этот файл фиксирует code/runtime verdict до последней exact-сверки: её единственный фактический результат дописывается в Evidence плана после materialization всех reviewer artifacts. До rc0 этой команды plan не передаётся Architect; результат scan здесь заранее не заявляется.

## reviewer_code_risk - GPT-6.1 Sol ultra

- Lane status: complete
- Target snapshot: BUNDLE=current bundle_sha256=fd3a8bf33e2469b37764562910b6f23b4f28cf7c842e0e3be24f3bb2d936d14d
- runner_id: codex
- session_key: reviewer_code_risk
- sid: N/A (why=native collab SID не предоставлен)
- profile: native-collab
- model: gpt-6.1-sol
- reasoning_effort: ultra
- run_id: reviewer_code_risk-20261127T210702Z
- prompt_file: docs/tools/prompts/reviewer_status_driven.md
- Coverage domains: correctness; tests quality; security/privacy; subprocess/timeouts; races/locks/atomicity; data/migrations; performance; observability; integrations; supply chain; failure semantics.
- Findings: новых нет; прежний risk:R1 устранён в текущем exact path.
- No findings reason: новая exact-диагностика скрывает весь path на literal/pattern refusal; public-make regression покрывает server/password в basename/ancestor и pattern-only. Статический rerun и сохранённый Coder proof связаны с fd3a8bf3; самостоятельный runtime этой lane не выполнялся.
- Uses plan lane-run artifact: helper-selected current run reviewer_code_risk-20261127T210702Z из Evidence origin plan; selector rc0/state=selected, selected_line=675, support preflight выполнен самим finalizer.
- Support: `docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer_code_risk_20261127T210702Z.json`, SHA-256 `bf967e5fb9047d17717caab168d9a7f55768d328158b129dc301cc5e718b785c`.
- Исторический support: `docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer_code_risk_20261127T160808Z.json`, SHA-256 `5db302e5503cfc270e76b2e64f44860576dba192177faabbda50ca77a859e523`; immutable bytes сохранены, прежняя compact row superseded новой generation.

## reviewer_code_contracts - GPT-6.1 Sol ultra

- Lane status: complete
- Target snapshot: BUNDLE=current bundle_sha256=fd3a8bf33e2469b37764562910b6f23b4f28cf7c842e0e3be24f3bb2d936d14d
- runner_id: codex
- session_key: reviewer_code_contracts
- sid: N/A (why=native collab SID не предоставлен)
- profile: native-collab
- model: gpt-6.1-sol
- reasoning_effort: ultra
- run_id: reviewer_code_contracts-20261127T211510Z
- prompt_file: docs/tools/prompts/reviewer_status_driven.md
- Coverage domains: plan fidelity; architecture/design fit; maintainability; canon/materialization/build drift; API/schema; documentation/registry; integration semantics; config/deploy/rollout; review artifact truthfulness; LLM/prompt/meta-review. Accessibility/i18n N/A (why=CLI-only task без UI).
- Uses plan lane-run artifact: самостоятельно прочитанный support-preflighted current reviewer_code_risk-20261127T210702Z; Manager memory и pasted findings не использованы.
- Findings: новых нет; прежний contracts:C1 закрывается тем же исправлением B1.
- No findings reason: exact7 diff соответствует десяти требованиям и трём synchronous doc targets; formatter fields остаются диагностикой после parse/custody/atomic write, SQLCMDPASSWORD ограничен конкретным sqlcmd, lexical Extract/validated lint/canary/E8/T2 contracts сохранены. Исправление B1 не меняет inventory, rc2, ordinary behavior или guards. Q7/Planner draft задают тот же HEAD/bundle, новые отдельные .b1 JUnit и final scan последним; никаких новых authority subjects, helper families или target edits Reviewer не создаёт.
- Finalizer proof: собственные build/test/lint/ordinary scan make/wrapper0; test108/0/0 включает пять synthetic B1 subcases и весь retained набор. Версии/cache/custody проверены без конфигурационных значений; одна literal Reviewer db-proof Q7 make/wrapper0 и прямой post-write XML audit exact9/root9/suites8+1. Before/after HEAD и все шесть групп producer равны. Финальная exact-сверка имеет отдельную единственную фактическую запись в origin plan Evidence после фиксации этих bytes.

## Lane synthesis / aggregate verdict

- Source lanes: reviewer_code_risk, reviewer_code_contracts.
- Canonical mapping: прежние risk:R1 и contracts:C1 относятся к одному B1; Current state B1=historical-fixed. Новых canonical blockers нет.
- Finding: risk:R1 (исторический af916ba2)
  - source_lane: reviewer_code_risk
  - lane_finding_id: risk:R1
  - synthesis_disposition: superseded
  - canonical_ref: docs/code_reviews/261127_1454_mssql_proof_harness.md#B1
  - audit_status: pending_post_merge_audit
  - followup_plan: N/A
- Finding: contracts:C1 (исторический af916ba2)
  - source_lane: reviewer_code_contracts
  - lane_finding_id: contracts:C1
  - synthesis_disposition: superseded
  - canonical_ref: docs/code_reviews/261127_1454_mssql_proof_harness.md#B1
  - audit_status: pending_post_merge_audit
  - followup_plan: N/A
- Finding: N/A (findings отсутствуют)
  - source_lane: reviewer_code_risk+reviewer_code_contracts
  - lane_finding_id: N/A (no lane findings)
  - synthesis_disposition: no_findings
  - canonical_ref: docs/code_reviews/261127_1454_mssql_proof_harness.md#Lane-synthesis--aggregate-verdict
  - audit_status: pending_post_merge_audit
  - followup_plan: N/A
- Aggregate status: ✅ OK
- Outcome: проверенная code/runtime часть без открытых S1. Полный handoff остаётся за единственным final exact scan и последующим plan readback; Architect acceptance, Done и local commit этим review не выполняются.

## S1 Blocker

### B1) Exact-scan раскрывал искомое значение через путь файла

- Blocker ID: B1
- Current state: historical-fixed
- Classification: same-contract reroute
- Primary owner gap: Coder
- Evidence refs: `scripts/sql.py:721-724`, `scripts/test_sql.py:356`, `docs/plans/261127_1454_mssql_proof_harness.md`, `docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer_code_risk_20261127T210702Z.json`, `docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer.b1.proof.json`.

На af916ba2 exact matcher передавал relative path с искомым server/password в stdout; JSON escaping не очищал значение. Current fd3a8bf3 выводит статический `secrets rejected-file=<redacted>` для literal и pattern refusal. Собственный make test выполнил новый public-make regression: server/password × basename/ancestor и отдельный pattern-only случай, отсутствие обоих значений/path в stdout/stderr при rc2, ordinary bare scan сохраняет rc0. Новая selected risk generation без findings и независимый contract review подтверждают исправление существующего A1/S3-3. Текущие файлы конфигурации роль не читала.

- Loop signal: первый rerun после material исправления, симптом не повторился.
- Root cause class: same-contract reroute.
- Next owner: Architect после final exact-scan rc0 и Ready for Arch review.
- Same-contract reroute vs scope gap: исправлено прежнее S3-3 в двух исходных Python targets; новый scope не потребовался.

Старые review observations/Q4/immutable support и `docs/code_reviews/assets/261127_1454_mssql_proof_harness/coder.junit.xml` сохранены как history af916ba2. Они не использованы как proof текущего fd3a8bf3; прежний open B1 заменён этим current same-file verdict по новым фактам.

## S2 Risk

Новых нет.

## S3 Nit

Новых нет.

## Проверки и актуальные proof receipts

HEAD до/после независимых offline и Reviewer proof — `ad0b2f65762c827640ff0202926329c5e44c8d61`; source pin `bbf11a7a2b7b8e473951c4052f749b251fc42578`. Fresh `review_target_snapshot.v2` до/после обоих этапов даёт текущий target header; schema/plan/code_draft/bundle_sha256/target_paths/files полностью совпали с selected support и допуском Q7. Все семь file SHA/mode/size сохранены в safe proof receipt, bundle hash вручную не строился.

Подготовленный command-scoped PATH выбирает Python3.12.14; version-only preflight подтвердил SDK11.0.100, Microsoft.NETCore.App10.0.15 и SqlPackage170.5.96.0 в существующем cache. Четыре отдельные Reviewer команды: `make db-build`, `make test`, `make lint`, `make check-secrets` — actual make0/wrapper0, test108/failures0/errors0. Runtime root передан make test из выбранного launch context, engine PYBIN в project override не переносился. Ordinary scan подтверждает только pattern-проверку.

| Q7 proof | Coder, сохранённый и проверенный | Reviewer, собственный текущий |
| --- | --- | --- |
| Literal JUnit | `docs/code_reviews/assets/261127_1454_mssql_proof_harness/coder.b1.junit.xml` | `docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer.b1.junit.xml` |
| make / wrapper rc | 0 / 0; make0 из primary plan evidence, wrapper0 заново прочитан | 0 / 0; завершённый terminal process и safe stdout |
| Окно наблюдения UTC | 2026-11-27T20:50:21Z–20:50:41Z | 2026-11-27T21:19:32Z–21:20:30Z |
| Formatter observed UTC | 2026-11-27T20:50:29Z | 2026-11-27T21:19:40Z |
| Formatter input SHA-256 | `2efa0ccfe9c42877636fb9404aa19b3e1804a92a58cf76c8a1c2690fe18d987d` | `4673a3cdaad57dc642e6d19f4eda26e656b9dbe722bc44f0191519e6cf53ec75` |
| XML mtime UTC | 2026-11-27T20:50:29.497218Z | 2026-11-27T21:19:40.035197Z |
| XML SHA-256 | `29499c0f69a403fdaef008c83e4028889041e2332b5f5eccc05a5b4bd0961d6f` | `29499c0f69a403fdaef008c83e4028889041e2332b5f5eccc05a5b4bd0961d6f` |
| XML bytes / exact counts | 1174; root9/0/0/0, suites8+1 | 1174; root9/0/0/0, suites8+1 |

Оба XML непосредственно перечитаны: regular/symlink-free/Git-untracked, девять unique identities из literal draft, согласованные root/suite counters, без failure/error/skipped nodes и formatter metadata. Reviewer leaf отсутствовал до попытки. Восемь T1…T8 включают T2 с expected Shortage4/1; девятый testcase — real-table StackAdaptationTests.test Products table exists. Равенство deterministic cleaned XML hash не подменяет независимые command/rc/custody/окна. Hash input относится к decoded UTF-8 строке после replacement/newline normalization, не transport bytes.

Собственная ровно одна SQL-команда:

```sh
PATH="$PWD/.tmp/venv/bin:$PATH" make db-proof JUNIT=docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer.b1.junit.xml
```

Durable safe receipt: `docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer.b1.proof.json`, SHA-256 `cc9a3c498b6ebb80b00f0fa1dbce6142d1a161fab5ca26b1c4d5655b8aac19d9`. Он содержит portable command, actual rc, snapshot files, версии, custody/timestamps/XML fields и границу последнего scan, без конфигурационных значений или private machine paths. Transient captures/logs — `.tmp/mssql-proof-harness/20261127T211510Z-reviewer-b1-proof01/`; test.summary.log — только safe closing excerpt, полный synthetic stdout сохранён terminal capture.

## Последний exact-scan gate

После materialization этого файла, обоих новых XML, нового selected support и safe proof receipt Reviewer выполняет ровно одну принятую третью команду Q7:

```sh
PATH="$PWD/.tmp/venv/bin:$PATH" make check-secrets-exact
```

На момент фиксации этих review bytes команда ещё не выполнена. Единственный её фактический make/wrapper rc, окно и hashes просканированных артефактов после неё дописываются append-only в Evidence origin plan. Этот файл и support/XML после scan сохраняют те же bytes. Только rc0 закрывает final-scan AC и разрешает Ready for Arch review; refusal/drift оставляет stop без повтора SQL/scan. Code/runtime OK выше не является заранее утверждённым результатом этой последней сверки.

## Exact bundle hygiene

- Exact bundle hygiene: `git diff HEAD --check -- <семь literal targets>` дал rc0; lifecycle/untracked carriers дополнительно проверяются full-file scan перед последней exact-командой.
- Untracked files check: `rg -n '[[:blank:]]$|^(<<<<<<<|=======|>>>>>>>)'` по plan/draft/review/обоим selected-history support/safe receipt — без совпадений; финальные actual readbacks фиксируются в Evidence origin plan.
- Один current review path, два immutable risk support и literal XML/receipt refs выше остаются exact bundle members. Project stage/commit/push не выполнялись.

## Визуальные доказательства

- Visual env: N/A (why=CLI/XML task без browser/native UI, visual lane не объявлена).

## Архитектурное ревью

Вердикт: принято.

[2026-11-28 11:00 +0300] Независимо сверены PLAN_PATH, current draft, обе code lanes, B1 lineage, исходный diff семи targets, synchronous docs и сохранённые execution receipts. Принят implementation bundle fd3a8bf33e2469b37764562910b6f23b4f28cf7c842e0e3be24f3bb2d936d14d; HEAD при проверке ad0b2f65762c827640ff0202926329c5e44c8d61. Fresh public producer полностью совпал с допущенным snapshot по schema/plan/draft/bundle/target_paths/files; strict bundle --check подтвердил16 paths/1 root/0 issues, oracle — Q&A clean/no guard/current review ok.

- Все десять AC соответствуют existing make/Python harness и exact7 targets. Обе роли отдельно получили offline108/0/0 и четыре make/wrapper0. Сохранены decode/newline boundary formatter diagnostics, per-sqlcmd env, lexical Extract guards, validated lint locations, immutable canary anchors, T2 Shortage4/1 и E8 literal executable/JUNIT behavior. Процедура/Imported/real canary bytes, runtime pin и общие правила не изменены.
- Непосредственный XML readback подтвердил два текущих Q7 JUnit: exact9 unique identities, root9/0/0/0, suites8+1, без failure/error/skipped nodes; оба SHA29499c0f69a403fdaef008c83e4028889041e2332b5f5eccc05a5b4bd0961d6f,1174 bytes. Независимость установлена разными actual command/observation windows/formatter receipts и custody, а не равенством deterministic XML. SQL повторно не выполнялся.
- B1 historical-fixed подтверждён current selected no-findings risk support и независимым contracts verdict: exact literal/pattern refusal скрывает весь path, пять synthetic public-make cases покрывают server/password в basename/ancestor и pattern-only ветвь. Прежние risk:R1/contracts:C1 и immutable support сохранены исторически; открытых blockers либо новых out-of-scope требований нет.
- Q9 выполнен ровно один раз с actual make/wrapper0 в окне2026-11-27T22:58:46Z–22:59:00Z. Exact16 before/after manifest подтверждает reviewer-owned review SHAa1c1a0899bec0aa2c4af1d4ada1685110df46b5832f9ef434ffa154a523a4c73, оба JUnit/support/receipt/draft и семь targets. Свежий readback перед Arch review совпал с этими hashes. Q7 scan до исправления ссылок не подменяет этот final Q9 факт.
- Граница последующего Architect-owned текста: все reviewer-owned bytes до этой секции сохранены неизменными относительно Q9. Только данный предусмотренный раздел заменяет прежний Arch placeholder после завершённой Reviewer проверки; Q9 не объявляется сканом новых Architect строк. Новые строки содержат только разрешённые metadata/выводы, роль не читает действующие credentials, SQL/db-state/Q9 не повторяет.
- Документы README/stack_brief/walkthrough синхронны targets, testing_runbook/context read-only; UI/visual N/A. Discovered findings/suggestions обработаны в плане, docs-impact gap или нового helper/proof path не осталось. runner_quality: row_status=not_applicable (why=plan-resident Coder/Reviewer attribution — native Codex, external runner не участвовал).

Открыт штатный native_existing exact local closeout: simulated Done lint → exact stage/preflight при non-Done → provisional Done и немедленный ordinary lint → exact restage/final preflight → один local exact commit. При failed final gate owning Architect arch review восстанавливается до остановки. Push не выполняется. Этот verdict принимает существующий proof/контракт; фактическая materialization подтверждается canonical closeout readback отдельно.
