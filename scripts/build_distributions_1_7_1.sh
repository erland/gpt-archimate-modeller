#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
VERSION="${1:?version required}"
ENGINE_ROOT="${GPT_BUILDER_ENGINE_ROOT:-/tmp/gpt-byggaren-engine-1.7.1}"
test -f "$ENGINE_ROOT/scripts/build_distributions.py"
# The engine archives the project tree. Never carry previous build or release
# outputs into a new project ZIP (including staged release-artifacts/*.zip).
rm -rf -- dist build release-artifacts
mkdir -p schemas templates
# Schema originals are tracked; the core engine is external and pinned.
python "$ENGINE_ROOT/scripts/selftest_distribution_engine.py" --source "$ENGINE_ROOT"
for t in START-HERE.chat.md.tpl README.claude.md.tpl README.opencode.md.tpl README.plugin.md.tpl README.claude-plugin.md.tpl; do
  cp "$ENGINE_ROOT/templates/$t" "templates/$t"
done
# Override generic GPT Byggaren README templates with ArchiMate-specific instructions.
cp templates/README.archimate.opencode.md.tpl templates/README.opencode.md.tpl
cp templates/README.archimate.plugin.md.tpl templates/README.plugin.md.tpl
cp templates/START-HERE.archimate.chat.md.tpl templates/START-HERE.chat.md.tpl
python scripts/generate_skill_template_bundle.py
LINT_REPORT="$(mktemp)"
trap 'rm -f "$LINT_REPORT"' EXIT
python "$ENGINE_ROOT/scripts/lint_gpt_project.py" --project-root . --json | tee "$LINT_REPORT"
python -c 'import json,sys; r=json.load(open(sys.argv[1])); sys.exit(int(r.get("result") not in ("pass","warning") or bool(r.get("summary",{}).get("errors"))))' "$LINT_REPORT"
python "$ENGINE_ROOT/scripts/build_distributions.py" --project-root . --version "$VERSION"
python "$ENGINE_ROOT/scripts/validate_distributions.py" --project-root .
python scripts/add_runtime_requirements.py --version "$VERSION"
python scripts/inject_plugin_engine_fallback.py --version "$VERSION"
python scripts/build_archimate_engine_zip.py --version "$VERSION"
python scripts/verify_project_archive_hygiene.py --version "$VERSION"
python scripts/verify_skill_python_closure.py
python scripts/verify_migration_skill_archives.py
python scripts/smoke_test_packaged_skill_data.py
python scripts/smoke_test_packaged_project_flow.py

python scripts/verify_archimate_engine_zip.py --version "$VERSION"
python scripts/verify_engine_download_links.py --version "$VERSION"

python "$ENGINE_ROOT/scripts/validate_distributions.py" --project-root .
python scripts/smoke_test_packaged_analysis_exchange.py
python scripts/smoke_test_packaged_model_change.py
python scripts/validate_current_release_assets.py --version "$VERSION" --dir dist
