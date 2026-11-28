# Code draft: Закрыть остаток октябрьского ревью проверок MSSQL (№50)

**Date:** 2026-11-27 17:28 +0300
**Cluster:** infra
**Related plan:** `docs/plans/261127_1454_mssql_proof_harness.md`
**Author role:** Planner
**Status:** draft

## Meta (machine-readable JSON)

```json
{
  "code_draft_meta": {
    "plan": "docs/plans/261127_1454_mssql_proof_harness.md",
    "cluster": "infra",
    "targets": [
      {"path": "Makefile", "kind": "make"},
      {"path": "scripts/sql.py", "kind": "py"},
      {"path": "scripts/test_sql.py", "kind": "py"},
      {"path": "sql/tests/GetReorderCandidatesTests/test_T2_active_shortage_is_returned.sql", "kind": "sql"},
      {"path": "README.md", "kind": "doc"},
      {"path": "docs/stack_brief.md", "kind": "doc"},
      {"path": "docs/tools/mssql_walkthrough.md", "kind": "doc"}
    ],
    "deleted_paths": [],
    "machine_authority_decision_ref": {
      "applicability": "not_applicable",
      "reason_code": "no_machine_authority_change",
      "carrier_sha256": "d435d5a496b546069ce71672025c9ead04a3366aa611afb39abdfe8e3480e204"
    }
  }
}
```

## Provenance / session context

- Source plan provenance: `reuse PLAN_PATH carrier unless this draft is created/imported/backfilled separately`
- Relation: `created-here`
- Thread ID: `<REDACTED>`
- Parent thread ID: `N/A (why=not exposed by env, wrapper receipts, or session stats)`
- Session SID: `N/A (why=.planveyor.session.planner is missing or empty)`
- Launch surface: `unknown (why=no env, wrapper receipt, or session stats origin identified the launch surface)`
- Captured from: `env`
- Captured at: `2026-11-27T14:24:58Z`

Источник — текущий `planveyor_plan_provenance_context --section code-draft --session-key planner`. Semantic core N-A принадлежит Architect; derived ref создан штатным helper и проверяется fresh oracle. Provenance не является допуском или rerun receipt.

## Purpose

Довести десять замечаний №50 в существующих семи файлах, проверить весь разрешённый A1 офлайн-объём и передать Architect фактический пакет A2. Реальные значения подключения и SQL ждут отдельного нового допуска после этого пакета.

## Reviewability preflight receipt

- `proof-path class`: `checked-in repo-local helper`, существующие make/Python entrypoints и canonical primary-draft snapshot v2; новый launcher не создаётся.
- `mandatory primary lane`: все новые и retained synthetic assertions → `make db-build`, `make test`, `make lint`, `make check-secrets` на итоговых bytes → равные before/after HEAD и canonical snapshots → Coder Q&A к Architect и остановка в `Ready for Architect response`.
- `mandatory non-primary carrier / contextual lane`: после отдельного допуска два последовательных independent db-proof, Coder затем Reviewer, разные JUnit; final `make check-secrets-exact` Reviewer после обоих XML и итоговых reviewer artifacts. До этого live AC открыты.
- `exact helper path + support files`: `Makefile`, `scripts/sql.py`, `scripts/test_sql.py`, существующий T2; внешний public `planveyor_review_target_snapshot` / runtime `scripts/review_target_snapshot.py` только read-only. Canary, source pin, восемь shared-prefix/local-tail carriers, процедура и Imported остаются read-only.
- `dependent tests / dependent docs / known consumer paths`: матрица ниже; три doc targets из metadata синхронны. `docs/testing_runbook.md` — read-only общий harness; Manager/Oracle новую stdout-диагностику не потребляют.
- `preconditions / seed-discovery`: `discovery-or-seed` в начале независимой проверки фиксирует полный source pin, prepared project Python3.12/SDK/cache из README, HEAD, canonical target set и свой JUNIT path. Synthetic config/SQL/XML/Git создаются только в disposable fixture roots из вымышленных данных; действующий файл не открывается и не копируется. Setup/install/restore/Extract отсутствуют.
- `receipt-reuse-only / identity`: после первого capture downstream steps сохраняют PLAN_PATH, source pin, HEAD, `bundle_sha256`, `target_paths`, `files` и свой relative JUNIT; никакого reseed/смены цели/переиспользования другого отчёта. Каждый proof удерживает config identity внутри одного invocation штатной обвязки. Coder и Reviewer не выполняются параллельно на общей dev-базе.
- `observer boundary / mutation truth`: formatter input hash/UTC после successful capture до parse; новая artifact receipt только после valid parse, custody recheck и atomic write. Closure — повторное чтение текущего cleaned JUnit с exact9 identities/root+suite counters и post-proof HEAD/snapshot; `notice/success text != mutation truth`. Valid-red XML сохраняет rc1. `db-state` contextual-only.
- `runtime-lineage preflight`: источник/объявленный SDK/runtime/SqlPackage/cache проверяются до proof; потерянный cache/runtime — owning environment/Architect reroute без установки, смены launcher или нового SQL-defect claim.
- `reroute rule`: неполный offline пакет, red/missing proof, producer error, drift HEAD/target bytes или отсутствующий A2 допуск останавливает соответствующий этап. Расширение targets требует Architect triage. Автоматических SQL retries нет.
- `perceptual truth-source split`: N/A (why=CLI/XML/Git proof, UI и image-reading отсутствуют; истина — codes, structured snapshot и XML).
- `retention class`: `.tmp/mssql-proof-harness/<run-stamp>/` и disposable fixtures — `transient local sanity only`; safe review и cleaned XML под `docs/code_reviews/assets/261127_1454_mssql_proof_harness/` — `durable operator/review evidence`. RAW formatter/config values остаются в памяти обвязки.

## Targeted changes (by file)

| Target | Контракт изменения |
| --- | --- |
| `scripts/sql.py` | S2-1 formatter hash/UTC; S3-1 lexical SQL validation; S3-2 env конкретного sqlcmd; S3-3 exact scan в прежнем inventory; S3-4 validated lint location. Существующие config/JUNIT/target/atomic/XML/exit guards сохраняются. |
| `scripts/test_sql.py` | Assertions и temporary fixtures ниже; immutable hashes двух canary вместо HEAD baseline; retained pinned-prefix/local-tail/SDK/JUnit/refusal coverage. |
| `Makefile` | Добавить `check-secrets-exact` в `.PHONY` и действующий dispatcher; E8 command-line project PYBIN с буквальным executable и поддержкой пробелов, inherited engine PYBIN игнорируется; literal JUNIT не меняется. |
| `sql/tests/GetReorderCandidatesTests/test_T2_active_shortage_is_returned.sql` | Сохранить existing ProductID1/Shortage4 и добавить отдельный активный товар с Shortage1 в input/expected. AssertEqualsTable проверяет обе точные строки; имя T2 остаётся прежним. |
| `README.md` | Команды/default и explicit project Python, env isolation, обычный vs exact scan, hash/UTC boundary, три ветви RunAll/formatter и сохранённый exit contract. |
| `docs/stack_brief.md` | S3-8: исторический один canary отделить от текущего полного8+1/exact9; E8: project Python selection отделить от engine PYBIN. Исторический SDK контекст не переписывать как новый факт. |
| `docs/tools/mssql_walkthrough.md` | Текущая подсказка команд/отказов: E8, explicit exact scan и9-test current proof; исторические команды/версии/1-test результаты остаются историей. |

`existing baseline surfaces`: read-only canary, процедура, Imported, `global.json`, package manifests, contract marker, локальные правила/их shared prefixes и прежние review/XML. `new targets`: N/A (why=все семь файлов уже существуют; отдельных scripts/manifest/checked-in fixtures нет). Plan/draft/live review/assets — отдельные lifecycle members, не implementation hash targets.

## Steps / AC-to-test map

До implementation edits Coder пишет собственный append-only AC-to-test checklist по `coder_status_driven.md`; эта матрица задаёт требуемую проверку, а не утверждает её прохождение.

| AC | Exact surfaces / expected proof |
| --- | --- |
| S2-1 | `ProofTests`, `RedactionTests`, existing `JUnitParserTests`: разные метаданные formatter дают один cleaned XML и разные independently expected SHA UTF-8 decoded input; UTC shape и capture-before-parse boundary. Проверить newline/decode replacement boundary у `subprocess_executor`. Valid-red receipt допустима после atomic write с rc1; invalid/failed read/RunAll/atomic write не дают принятой receipt. |
| S3-1 | `normalize_extract` / `ExtractTests`: strings с doubled quote, double-quoted/bracketed escaped identifiers, line/nested block comments, marker text внутри литералов, unterminated constructs и forbidden tokens/code pairs с comment gaps. Внешние CREATE USER/ALTER ROLE/GRANT/INSERT дают rc2; unsafe paths/count13/16/7 guards и old Imported rollback сохраняются. |
| S3-2 | `Stack.config/run/sqlcmd` / `ConfigTests`, `TargetGuardTests`, `ProofTests`, `RedactionTests`: вымышленный SQLCMDPASSWORD есть только у конкретного sqlcmd; после config Git/dotnet/MSBuild/SqlPackage Publish/другие children его не наследуют на success/error/timeout. Заменить старую all-KEYS-in-Publish-env assertion; fake guard берёт database из `-d`. SqlPackage argv auth и отсутствие raw leaks сохраняются. |
| S3-3 | `Stack.secrets/main` / `SetupBuildTests`, `RepositoryContractTests`, retained config/path tests: обычная цель не читает config. Public make exact-цель в synthetic Git root использует literal UTF-8 server/password match без regex/case-fold/min-length плюс прежние patterns; tracked/untracked nonignored/explicit JUNIT/XML assets и exclusions совпадают с обычной целью. Bare values, short/metacharacter values, valid no-match, missing/invalid/unreadable/unsafe/tracked/not-ignored source и unknown Git дают нужные rc0/2. Late-created XML после раннего scan обнаруживается следующим. Build/tool discovery dotnet/sqlcmd/SQL/сеть не вызываются, values/argv не раскрываются. B1 rerun: `SetupBuildTests.test_public_exact_scan_redacts_secret_basenames_and_ancestors` покрывает server/password × basename/ancestor и pattern-only refusal; exact stdout/stderr скрывают весь rejected path, rc2/inventory/ordinary behavior сохраняются. Это existing S3-3, независимое закрытие B1 остаётся за Reviewer. |
| S3-4 | `Stack.lint` / synthetic SQLFluff JSON в `SetupBuildTests` и redaction tests: реальные nested test/authored inventory paths дают relative file, positive int line и allowed rule code; bool/zero/negative/non-int/foreign/traversal/absolute/alias path не печатают непроверенный location. Описания/SQL скрыты, итог violation rc5. |
| S3-5 | Retain `ProofTests.test_runall_refusal_cannot_reuse_green_xml`, `test_runall_green_summary_does_not_mask_connection_loss`, `test_failure_error_skipped_retained_and_fail`; docs различают RunAll-test rc1, connection rc4 без formatter и successful RunAll+valid-red formatter с записанным XML/rc1. Живой отказ не провоцировать. |
| S3-6 | `RepositoryContractTests.test_exact_pins_projects_lint_and_canary`: SHA-256 StackAdaptationTests.sql=`ad3a6fa1d3e0f23967c01b7bbb882f038fbd675d83aa68960a21816e64eaa46e`; test_Products_table_exists.sql=`4651a095fed6cc98db249585ac8dea5838d216251ef24b0d091dd72228713563`. Temporary real Git fixture с мутацией каждого canary и commit изменённого baseline всё равно red. Positive current bytes green; pinned-source/local-tail/SDK callers проходят прежние проверки. Текущие canary/HEAD/index не меняются. |
| S3-7 | T2 компилируется через `make db-build`; exact result rows Shortage4/1, independent IDs, filter Shortage>1 теряет вторую expected row. Выполнение SQL assertion — только будущий db-proof; build не закрывает эту live часть. EXPECTED_TESTS/FIXTURE_TESTS и девять исходных names сохраняются. |
| S3-8 | Readback трёх doc targets: current8+1/exact9 и historical adaptation1 разделены; старые docs/review/XML не редактируются. |
| E8 | `SetupBuildTests.test_make_junit_literal` и настоящие make-fixtures: default PATH python3; command-line executable, в том числе с пробелами; inherited engine PYBIN игнорируется; empty/non-executable/path-plus-args и wrong-Python3.12 отказ; JUNIT с пробелами/метасимволами остаётся literal и не исполняется. |
| Offline handoff | Actual четыре make rc/wrapper rc, synthetic cases, HEAD и paired canonical snapshots равны; Coder Q&A к Architect/Ready for Architect response, live AC открыты. |
| Live acceptance / A2 | Только после нового допуска Coder+Reviewer fresh independent exact9 JUnit на том же snapshot, затем Reviewer final exact-scan по обоим XML и итоговым reviewer artifacts. Полный пакет/пауза обязательны до чтения действующего источника. |

## Exact JUnit inventory

Каждый separately admitted Coder/Reviewer XML содержит ровно следующие девять уникальных identities: root counters9/0/0/0, suite GetReorderCandidatesTests8/0/0/0 и suite StackAdaptationTests1/0/0/0, без failure/error/skipped nodes; suite sums совпадают с root. Порядок suites/cases не является identity. Имя T2 сохраняется после добавления второй строки.

| Class | Testcase name |
| --- | --- |
| `GetReorderCandidatesTests` | `test T1 empty Products returns empty result` |
| `GetReorderCandidatesTests` | `test T2 active shortage is returned` |
| `GetReorderCandidatesTests` | `test T3 zero and negative shortage excluded` |
| `GetReorderCandidatesTests` | `test T4 on order units cover shortage` |
| `GetReorderCandidatesTests` | `test T5 discontinued products excluded` |
| `GetReorderCandidatesTests` | `test T6 numeric nulls treated as zero` |
| `GetReorderCandidatesTests` | `test T7 smallint arithmetic does not overflow` |
| `GetReorderCandidatesTests` | `test T8 result metadata and ProductID order` |
| `StackAdaptationTests` | `test Products table exists` |

## Receipt schema emitter inventory

Новая durable schema/validator N/A (why=cleaned XML/parser и authority contracts не меняются). Добавляются только stdout diagnostic fields `formatter_input_sha256` (64 lowercase hex) и `formatter_observed_at_utc` (UTC YYYY-MM-DDTHH:MM:SSZ); source — `Stack.proof`, assertion — `ProofTests`/`RedactionTests`. Make dispatcher/main в targets; README/walkthrough описывают диагностику, stack brief ограничен S3-8/E8. `parse_junit`, `db-state`, Planveyor snapshot/Manager/Oracle — read-only consumers/context с N/A (why=не создают и не читают новые diagnostic fields). Generated skeleton/bootstrap emitter N/A (why=у этого stdout нет generated bootstrap). Поля не добавляются в XML и не дают green verdict.

## Truth-host fixture matrix

- `authoritative_host`: текущий formatter input и его testcase result nodes, после принятой atomic write — cleaned JUnit того же attempt.
- `derived_summary_field`: stdout JUnit totals и hash/UTC; это diagnostic-only проекции.
- `green_case`: `ProofTests.test_current_success_stage_order` и S2-1 assertions → exact9/0/0/0, valid artifact receipt, rc0.
- `missing_case`: missing/truncated/invalid formatter → rc1 либо read failure rc4, принятой новой receipt/старого XML нет.
- `ambiguous_case`: duplicate/unknown/missing identities и несогласованные counters в `JUnitParserTests`/`ProofTests` → rc1.
- `present_but_red_or_inconsistent_case`: failure/error/skipped при зелёных totals отклоняется; coherent red XML сохраняется красным и rc1 даже с hash/UTC.
- `expected_fail_closed_verdict`: green stdout/hash/UTC/старый XML не перекрывают red host; сохраняются существующие rc1/4 и custody refusal rc2.

## Commands / execution handoff

### Текущий цикл B1: proof identity и возврат Architect

Этот раздел синхронизирован с закрытым Q5 и current Decisions/Commands плана. Классификация — `same-contract reroute` существующего S3-3 с ограниченным Planner-owned restamp proof identity/command paths. Семь metadata targets, deleted_paths=[], strict N-A/ref, exact9/rc/guards и product requirements прежние. Изменённые implementation snapshot и literal proof paths требуют этого рестампа; unchanged-contract skip-Planner здесь не применяется.

- Current HEAD: `ad0b2f65762c827640ff0202926329c5e44c8d61`.
- Current canonical `bundle_sha256`: `fd3a8bf33e2469b37764562910b6f23b4f28cf7c842e0e3be24f3bb2d936d14d`, exact7 `target_paths`/`files` нового пакета. Источник — public snapshot producer и retained `.tmp/mssql-proof-harness/20261127T162629Z-b1-offline01/offline.before.snapshot.json` / `offline.after.snapshot.json`; ручной hash bundle не используется.
- Сохранённый offline пакет Coder: четыре separate make/wrapper0, `offline tests=108 failures=0 errors=0`, before/after HEAD и все шесть групп snapshot parity совпадают. Planner только читает эти carriers и metadata helpers, не повторяет product/offline/live команды.
- После ordinary lint/oracle и inventory-only `planveyor_plan_bundle --scope-check` текущий Planner возвращает `Ready for Architect response` с новым Q&A к Architect о согласованном exact A2 package. Нового Owner допуска ещё нет, `Ready for Coder`/исполнение Coder из этого handoff не следует. Новый Owner-вопрос и фактический допуск принадлежат Architect/Owner; только затем возможен `Coder intake` на том же snapshot.
- Current review: `docs/code_reviews/261127_1454_mssql_proof_harness.md#B1`, open/red на historical bundle `af916ba29b202d33e0564c1b2450193495ece127e8804e9054b8a87020da3907`. Candidate fix/offline108 и scope-check не снимают B1 и `CURRENT-REVIEW-RED`; независимый Reviewer создаёт новый immutable selected risk support для fd3a8bf3 и переписывает тот же live review с B1 reconciliation. Нового competing review path нет.
- Preservation: старый `docs/code_reviews/assets/261127_1454_mssql_proof_harness/coder.junit.xml`, immutable `reviewer_code_risk_20261127T160808Z.json`, прежние risk/CENSOR/Q4/evidence сохраняются. Старый Q4 и Coder exact9 доказывают только af916ba2; они не разрешают и не закрывают fd3a8bf3. Текущие distinct proof paths — только `coder.b1.junit.xml` и `reviewer.b1.junit.xml` ниже.
- Отдельный derived handoff digest: N/A (why=выбранный public facade отверг plan_handoff_digest.py как Unsupported runtime helper, rc64). Прямой запуск runtime script/поиск другого checkout не применяется. Актуальные facts читаются штатными ordinary lint/oracle, inventory-only scope-check и canonical snapshot producer; отсутствие digest не объявляется green. Red review/terminal guard не подменяется inventory green и не исправляется переписыванием старого support.

### Объявленный offline harness и metadata captures

Проектные проверки только make из корня sibling, prepared command-scoped `PATH="$PWD/.tmp/venv/bin:$PATH"` выбирает Python3.12.14; SDK stable10.0.x>=10.0.401 или11.0.x>=11.0.100, runtime/SqlPackage/cache по README. Engine PYBIN не задаётся как project override. Runtime для `make test` уже выбран через непустой `PLANVEYOR_RUNTIME_ROOT`, полный source pin обязателен. Missing prerequisite → factual blocker без setup/install/restore/SDK switch. Четыре цели ниже описывают сохранённый Coder offline contract и будущий independent Reviewer lane; Planner их не запускает.

После всех implementation edits: read-only `git rev-parse HEAD` и canonical producer ниже перед checks, затем четыре отдельные цели, затем повторить HEAD/producer. Это metadata-read, не новая project test entrypoint.

```sh
"$PLANVEYOR_RUNTIME_ROOT/bin/planveyor" --project "$PWD" \
  planveyor_review_target_snapshot docs/plans/261127_1454_mssql_proof_harness.md --current-bundle
```

```sh
make db-build
make test
make lint
make check-secrets
```

Producer stdout сохранять standard tool output capture, без shell launcher/glue, create-only `.tmp/mssql-proof-harness/<run-stamp>/offline.before.snapshot.json` и `offline.after.snapshot.json`; HEAD — соседние `offline.before.head.txt`/`offline.after.head.txt`. Snapshot v2 не содержит HEAD: сравнить его отдельные captures, а в JSON — `schema_version`, `plan`, `code_draft`, `bundle_sha256`, `target_paths`, `files` (path/sha256/git_mode/size_bytes). Exact target set равен metadata; producer error/отсутствующее поле — отказ без ручного hash. Safe evidence содержит actual command, make/wrapper rc, offline counts, HEAD, canonical bundle_sha256 и relative refs. При target edit повторить все final checks/captures; plan/Q&A не входят в hash.

### Новый exact A2 пакет B1 — до фактического допуска не выполнять

Следующие три команды буквально совпадают с текущим Commands плана; они относятся только к указанным HEAD/fd3a8bf3 и отдельно выбранным `.b1` JUNIT. До нового Owner допуска действующий источник недоступен. `db-state`, setup/restore/Extract, target/server changes и project stage/commit/push не включены.

```sh
PATH="$PWD/.tmp/venv/bin:$PATH" make db-proof JUNIT=docs/code_reviews/assets/261127_1454_mssql_proof_harness/coder.b1.junit.xml
PATH="$PWD/.tmp/venv/bin:$PATH" make db-proof JUNIT=docs/code_reviews/assets/261127_1454_mssql_proof_harness/reviewer.b1.junit.xml
PATH="$PWD/.tmp/venv/bin:$PATH" make check-secrets-exact
```

Новый offline пакет уже предъявлен Coder и проверен Architect по закрытому Q5. Текущий Planner синхронизирует этот draft, открывает служебный вопрос Architect (`blocker=yes`, `needs_owner=no`, `status=open`) о готовом новом exact A2 package и возвращает `Ready for Architect response`. Architect сверяет согласованность carriers и задаёт новый Owner-вопрос на эти три команды/роли/порядок/HEAD/fd3a8bf3; до фактического ответа остаётся `Architect response`. Повторного допуска к A1 и повторного Coder implementation cycle сейчас не требуется; после полного нового допуска неизменная реализация может вернуться на `Coder intake` как `same-contract reroute`.

Первую future команду после нового допуска выполняет только Coder в `coder.b1.junit.xml`, вторую — только независимый Reviewer в `reviewer.b1.junit.xml` после собственного offline набора, третью — Reviewer после обоих новых `.b1` XML, нового selected risk support и итоговых reviewer artifacts. Для каждого attempt до/после HEAD и canonical snapshot должны совпадать с допущенным fd3a8bf3 package; JUNIT custody/path зафиксированы до attempt, regular/symlink-free и достоверно Git-untracked. Каждый новый XML atomic-written и повторно прочитан; evidence фиксирует его SHA-256, exact9 identities, root9/0/0/0 и согласованные suite counters8/0/0/0 +1/0/0/0. Оба formatter fields и attempt/custody timestamps живут только в safe stdout/evidence этого запуска, в XML не добавляются. Равенство cleaned SHA допустимо и не доказывает независимость; старый coder.junit.xml остаётся history af916ba2. Любой отказ/target drift прекращает lane, auto-retry SQL отсутствует.

## Review route

- `Primary artifact`: `docs/code_reviews/261127_1454_mssql_proof_harness.md`
- `Lane type`: code review; обе canonical code lanes и final proof, без UI.

План, draft, единственный live review и explicit assets добавляются к final exact bundle отдельно; сам PLAN_PATH не входит в targets/hash. First Planner preflight проверяет inventory, planned review не означает пройденного review. Runtime/source/one-shot Manager dispatch N/A (why=их interfaces/semantics не меняются). Golden Path N/A (why=bounded existing MSSQL make harness, новая или изменённая process lane отсутствует).

## Critical invariants / traps / bypass paths

- Offline green не открывает действующий config/SQL: обязательный Coder→Architect пакет и отдельный новый A2 допуск; ранний Owner stop до завершения A1 запрещён.
- Hash/UTC относятся к decoded input, не transport bytes; valid-red не становится green, old XML и success text не принимаются за fresh proof.
- Обычная secret scan не читает config; synthetic exact-mode green не закрывает final scan двух ещё не существовавших JUnit.
- Файл canary и его expected hashes независимы от меняющегося HEAD. Snapshot hash берётся только у canonical producer, HEAD отдельно.
- UI/runtime-layout invariants N/A (why=UI отсутствует); SQL runtime Shortage1 остаётся частью separately admitted proof.

## Assumptions / risks

Все семь targets уже существуют. Исторические SDK/run/canary proofs — только background. Нет обещания нового cache, живого результата, approval или commit. Если требования перестают помещаться в семь targets, сначала Architect triage.

## Notes for Coder

Plan имеет приоритет над sketch. Реализация и тестовые имена остаются во владении Coder, контракт/пауза — literal выше. Открытые live AC не являются преждевременным blocker для разрешённой offline работы; до их actual proof `Ready for Review` не ставить. Проектный stage/commit/push, новые role launches и реальные отрицательные SQL experiments не разрешены этим draft.

## Review stamps (append-only)

- [2026-11-27 17:28 +0300] (Planner) Финализированы exact7 targets/derived N-A ref, assertions и offline→Architect pause; product checks/live proof ещё не выполнялись.
- [2026-11-27 19:52 +0300] (Planner, B1 restamp) Синхронизированы Commands/proof identity fd3a8bf3, literal PATH и coder.b1.junit.xml/reviewer.b1.junit.xml, B1 regression/preservation/same-file rerun notes. Семь metadata targets, semantic N-A/ref и исторические artifacts прежние; следующий sink Architect для нового exact допуска, не Coder. Продуктовые команды этим рестампом не выполнялись.
