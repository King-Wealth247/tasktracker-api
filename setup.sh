
#!/usr/bin/env bash
set -euo pipefail

PYTHON="python3.12"
RUN_APP="false"

# Log messages with timestamps
log() {
    printf '[%s] %s\n' "$(date +%H:%M:%S)" "$*"
}

# Log an error and exit
die() {
    log "ERROR: $*" >&2
    exit 1
}

# Process command-line arguments
while [[ $# -gt 0 ]]; do
    case "$1" in
        --python)
            [[ $# -ge 2 && -n "$2" ]] || die "--python requires a path"
            PYTHON="$2"
            shift 2
            ;;
        --run)
            RUN_APP="true"
            shift
            ;;
        -h|--help)
            echo "Usage: $0 [--python PATH] [--run]"
            exit 0
            ;;
        *)
            die "unknown option: $1"
            ;;
    esac
done

# Check Python availability
command -v "$PYTHON" >/dev/null 2>&1 || die "$PYTHON not found"

# Check Python version (minimum 3.12)
"$PYTHON" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 12) else 1)' \
    || die "Python 3.12 or newer is required"

log "Python version check passed"

# Check requirements file
[[ -f requirements.txt ]] || die "requirements.txt not found"

# Create virtual environment if necessary
if [[ ! -d .venv ]]; then
    log "Creating virtual environment"
    "$PYTHON" -m venv .venv
fi

# Activate virtual environment
# shellcheck disable=SC1091
source .venv/bin/activate

# Upgrade pip and install dependencies
python -m pip install --quiet --upgrade pip
python -m pip install --quiet -r requirements.txt

log "Dependencies installed: $(python -m pip list --format=freeze | wc -l) packages"

# Optionally start the application
if [[ "$RUN_APP" == "true" ]]; then
    log "Starting application on http://127.0.0.1:5000"
    python -m flask --app app run --debug
fi

# Final summary
log "=================================="
log "SETUP COMPLETED SUCCESSFULLY"
log "Python: $("$PYTHON" --version)"
log "Virtual environment: .venv"
log "Application started: $RUN_APP"
log "=================================="

exit 0
