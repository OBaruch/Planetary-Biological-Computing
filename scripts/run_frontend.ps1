$ErrorActionPreference = "Stop"

Push-Location frontend
try {
  if (-not (Test-Path "node_modules")) {
    npm ci
    if ($LASTEXITCODE -ne 0) { throw "Frontend dependency verification failed." }
  }
  npm run dev
} finally {
  Pop-Location
}
