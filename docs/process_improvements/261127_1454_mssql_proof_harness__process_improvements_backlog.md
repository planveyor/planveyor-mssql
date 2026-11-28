# Process improvements backlog — 261127 1454 mssql proof harness

**Date:** 2026-11-28 11:29 +0300
**Source ref:** `docs/plans/261127_1454_mssql_proof_harness.md`
**Status:** Draft

Зачем этот файл: держать raw process-improvement suggestions отдельно от обычных follow-ups и канонических doc edits.

Правила:
- Truth surface = блоки `### PI-...` ниже; derived surfaces `index.md`, `deferred.md`, `promotion_surface.md` пересобираются helper'ом.
- Literal no-op `NO PROCESS IMPROVEMENTS — why: <reason_code>` не materialize-ится как backlog row.
- Wave 1 ограничен `collect + triage`: promotion paths фиксируются literal fields, но не auto-promote логикой.
- Owner-facing `urgency` хранится в existing `priority`; отдельное поле `urgency` не добавляется.
- Mature rows фиксируют non-`P?` `priority`, `target_canon_path`, `target_repo_scope`, `delivery_mode`, `execution_kind`, `execution_ref`, `delivery_refs`, `handled_ref`, `promoted_at`, `handled_at`.

## Suggestions (truth)
### PI-001
- status: `open`
- priority: `P?`
- role: `Architect`
- owner: `Architect`
- promotion_class: `prompt_change`
- target_canon_path: `null`
- target_repo_scope: `null`
- delivery_mode: `null`
- execution_kind: `null`
- execution_ref: `null`
- delivery_refs: `null`
- handled_ref: `null`
- promoted_at: `null`
- handled_at: `null`
- trigger_ref: `docs/plans/261127_1454_mssql_proof_harness.md`
- source_ref: `docs/plans/261127_1454_mssql_proof_harness.md`
- symptom: `После принятия всех доказательств первый simulated Done lint остановил локальный semantic closeout из-за открытого Post-merge checklist; последующий docs/followups capture при этом ещё требовал terminal commit identity.`
- process_gap: `Шаблон ограничивает Post-merge gate этапом после merge, но native_existing инструкция перед simulated Done lint не напоминает проверить его применимость и отдельно сохранить обязательство post-semantic capture.`
- suggested_fix: `В исходном docs/tools/prompts/architect_status_driven.md перед simulated Done lint добавить проверку применимости Post-merge gate. Для локального semantic commit без merge или удаления плана использовать разрешённый каноном explicit N/A, сохраняя реальный последующий docs/followups capture как pending в Close-out routing. Не менять lint, authority, lifecycle или условия фактического завершения capture.`
- created_at: `2026-11-28 11:19 +0300`
- triage_note: `auto-collected from memory-finalize general lane`

### PI-002
- status: `open`
- priority: `P?`
- role: `Planner`
- owner: `Planner`
- promotion_class: `prompt_change`
- target_canon_path: `null`
- target_repo_scope: `null`
- delivery_mode: `null`
- execution_kind: `null`
- execution_ref: `null`
- delivery_refs: `null`
- handled_ref: `null`
- promoted_at: `null`
- handled_at: `null`
- trigger_ref: `docs/code_reviews/261127_1454_mssql_proof_harness.md#B1`
- source_ref: `docs/plans/261127_1454_mssql_proof_harness.md`
- symptom: `Reviewer обнаружил B1: exact-scan раскрывал искомое значение через путь файла в диагностике; потребовались исправление, дополнительная офлайн-проверка и новый цикл доказательств.`
- process_gap: `Planner закрепил запрет раскрытия значений и проверки stdout/stderr, но первоначальная тестовая матрица явно не выделяла диагностические метаданные, в частности basename и ancestor, как возможные носители секретов.`
- suggested_fix: `В source-owned docs/tools/prompts/planner_status_driven.md добавить условную проверку для задач подавления секретов: до executable handoff перечислить выводимые диагностические метаданные и включить synthetic public-entrypoint cases с защищаемым значением в этих метаданных, проверкой обоих потоков и сохранением ожидаемого exit category. Для файловых диагностик явно учитывать basename и ancestor; обычные задачи этим требованием не расширять.`
- created_at: `2026-11-28 11:27 +0300`
- triage_note: `auto-collected from memory-finalize general lane`

### PI-003
- status: `open`
- priority: `P?`
- role: `Reviewer`
- owner: `Reviewer`
- promotion_class: `canon_update`
- target_canon_path: `null`
- target_repo_scope: `null`
- delivery_mode: `null`
- execution_kind: `null`
- execution_ref: `null`
- delivery_refs: `null`
- handled_ref: `null`
- promoted_at: `null`
- handled_at: `null`
- trigger_ref: `docs/plans/261127_1454_mssql_proof_harness.md#reviewer-qa`
- source_ref: `docs/plans/261127_1454_mssql_proof_harness.md`
- symptom: `В цикле Q8 strict bundle check дал rc0 для 13 путей, но ссылки assets/... не включили обязательные JUnit и proof receipt. Исправление ссылок после scan изменило review bytes и потребовало отдельного допуска Q9.`
- process_gap: `Оба code-review шаблона рекомендуют assets/... как relative preferred, тогда как exact bundle resolver распознаёт literal docs/code_reviews/assets/...; успешный check проверяет обнаруженный inventory и не подтверждает полноту ожидаемых assets.`
- suggested_fix: `В source-owned code-review шаблонах заменить asset-примеры на полные repo-relative paths. В Exact bundle hygiene добавить явную сверку обязательных asset paths с фактическим helper inventory до финальной однократной проверки. Resolver, authority и lifecycle не менять.`
- created_at: `2026-11-28 11:29 +0300`
- triage_note: `auto-collected from memory-finalize general lane`

## Notes
- Если suggestion уже promoted в live plan/canon/helper, triage helper должен обновить `status`, `target_canon_path`, `target_repo_scope`, `delivery_mode`, а не переписывать historical fields по памяти.
- `promoted`/`handled` rows должны хранить literal execution refs; `delivery_refs` допускает только `null` или `; `-separated literal refs.
- `triaged` rows требуют non-`P?` `priority`, literal target/delivery carrier и execution/delivery refs либо explicit `triage_note` decision.
- `deferred` rows должны хранить owner, reason/revisit trigger в `triage_note` и literal `delivery_refs` либо explicit null-delivery reason.
- `docs/followups/*` остаётся отдельной carrier family: process-improvement row не дублируется туда без отдельного явного follow-up decision.
