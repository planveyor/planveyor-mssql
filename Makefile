# Preserve JUNIT literally: neither make nor the recipe evaluates path contents.
override JUNIT := $(value JUNIT)
export JUNIT

ifeq ($(origin PYBIN),command line)
override PYBIN := $(value PYBIN)
override MSSQL_PROJECT_PYTHON := $(value PYBIN)
else
override MSSQL_PROJECT_PYTHON := python3
endif
export MSSQL_PROJECT_PYTHON

.PHONY: setup db-extract db-build lint test check-secrets check-secrets-exact db-proof db-state
setup db-extract db-build lint test check-secrets check-secrets-exact db-proof db-state:
	@mssql_python=$$(command -v "$$MSSQL_PROJECT_PYTHON" 2>/dev/null); \
	if [ -z "$$MSSQL_PROJECT_PYTHON" ] || [ ! -f "$$mssql_python" ] || [ ! -x "$$mssql_python" ]; then \
		printf '%s\n' 'sql phase=environment category=configuration rc=2 reason=project-python-unavailable'; exit 2; \
	fi; \
	"$$mssql_python" -B scripts/sql.py $@
