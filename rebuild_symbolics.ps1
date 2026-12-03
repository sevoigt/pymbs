# Rebuild the C++ symbolics extension and re-link it into the dev environment.
#
# Usage (from the repo root, with the .venv active or not):
#   .\rebuild_symbolics.ps1
#
# This is the fast "I changed a .cpp file, recompile" command. It:
#   1. Sets a persistent CMake build dir so the cache is reused (incremental builds).
#   2. Runs `pip install -e .` which invokes CMake via scikit-build-core.
#
# On Linux/macOS, the equivalent is:
#   SKBUILD_BUILD_DIR="$PWD/build" pip install -e . --no-build-isolation

$ErrorActionPreference = "Stop"

# Resolve repo root as the directory containing this script.
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoRoot

# Persistent build dir so CMake reuses its cache across runs.
$env:SKBUILD_BUILD_DIR = Join-Path $repoRoot "build"

# Use the venv's Python if it exists, otherwise the system Python.
$venvPython = Join-Path $repoRoot ".venv\Scripts\python.exe"
if (-not (Test-Path $venvPython)) {
    Write-Warning ".venv not found; using system python. Activate the venv or create it first."
    $py = "python"
} else {
    $py = $venvPython
}

Write-Host "Rebuilding pymbs.symbolics..." -ForegroundColor Cyan
& $py -m pip install -e . --no-build-isolation
if ($LASTEXITCODE -ne 0) {
    Write-Error "Rebuild failed."
    exit $LASTEXITCODE
}
Write-Host "Done. The symbolics module is up to date." -ForegroundColor Green
