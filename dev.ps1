<#
.SYNOPSIS
    TripHub Dev Server Launcher
    Kills any existing backend (uvicorn) and frontend (flutter) processes,
    ensures the Android Studio emulator is booted,
    then starts both backend and frontend in new terminal windows.
#>

param (
    [string]$Device = "android",
    [switch]$UseProdApi
)

$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot

# ─── Helpers ─────────────────────────────────────────────────────────────────

function Write-Step($msg) {
    Write-Host "`n==> $msg" -ForegroundColor Cyan
}

function Kill-ProcessByPattern($pattern, $label) {
    $procs = Get-WmiObject Win32_Process | Where-Object {
        $_.CommandLine -and $_.CommandLine -like "*$pattern*"
    }
    if ($procs) {
        $procs | ForEach-Object {
            Write-Host "  Killing $label (PID $($_.ProcessId)): $($_.CommandLine.Substring(0, [Math]::Min(80, $_.CommandLine.Length)))..." -ForegroundColor Yellow
            Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue
        }
    } else {
        Write-Host "  No running $label found." -ForegroundColor DarkGray
    }
}

# ─── Step 1: Kill existing servers ───────────────────────────────────────────

Write-Step "Killing existing backend (uvicorn) processes..."
Kill-ProcessByPattern "uvicorn" "uvicorn"

Write-Step "Killing existing Flutter run processes..."
Kill-ProcessByPattern "flutter run" "flutter run"
Kill-ProcessByPattern "flutter_tester" "flutter_tester"

Start-Sleep -Milliseconds 500

# ─── Step 2: Ensure Android Emulator is Started ──────────────────────────────

if ($Device -eq "android" -or $Device -like "*emulator*" -or $Device -eq "") {
    Write-Step "Checking Android emulator status..."
    $runningDevices = flutter devices 2>&1
    $androidRunning = $runningDevices | Where-Object { $_ -match "android" -and $_ -notmatch "offline" }

    if (-not $androidRunning) {
        Write-Host "  No online Android device/emulator detected. Launching Android emulator..." -ForegroundColor Yellow
        
        # Get available emulator ID
        $emulatorList = flutter emulators 2>&1
        $emulatorId = "Pixel_10_Pro_XL" # Default fallback
        foreach ($line in $emulatorList) {
            if ($line -match "^\s*([A-Za-z0-9_]+)\s+•.*android") {
                $emulatorId = $Matches[1]
                break
            }
        }
        
        Write-Host "  Launching emulator: $emulatorId ..." -ForegroundColor Cyan
        flutter emulators --launch $emulatorId
        
        Write-Host "  Waiting for Android emulator to initialize..." -ForegroundColor DarkGray
        Start-Sleep -Seconds 4
    } else {
        Write-Host "  Android device/emulator is already online." -ForegroundColor Green
    }
}

# ─── Step 3: Start Backend ────────────────────────────────────────────────────

Write-Step "Starting backend (FastAPI on http://localhost:8000)..."

$backendDir   = Join-Path $Root "backend"
$venvPython   = Join-Path $backendDir "venv\Scripts\uvicorn.exe"

if (-not (Test-Path $venvPython)) {
    $venvPythonDot = Join-Path $backendDir ".venv\Scripts\uvicorn.exe"
    if (Test-Path $venvPythonDot) {
        $venvPython = $venvPythonDot
    } else {
        Write-Host "  [ERROR] venv not found at: $venvPython" -ForegroundColor Red
        Write-Host "  Run:  cd backend && python -m venv venv && .\\venv\\Scripts\\pip install -e '.[dev]'" -ForegroundColor Yellow
        exit 1
    }
}

Start-Process powershell -ArgumentList @(
    "-NoExit",
    "-Command",
    "cd '$backendDir'; Write-Host '[Backend] Starting uvicorn on http://localhost:8000...' -ForegroundColor Cyan; .\\venv\\Scripts\\uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
) -WindowStyle Normal

Write-Host "  Backend started in a new window." -ForegroundColor Green

# ─── Step 4: Start Flutter Frontend ──────────────────────────────────────────

Write-Step "Starting Flutter app on $Device..."

$appDir = Join-Path $Root "app"

# Configure API URL define (10.0.2.2 for Android emulator local dev unless using prod API)
$extraFlutterArgs = ""
if (-not $UseProdApi) {
    if ($Device -eq "android" -or $Device -like "*emulator*") {
        $extraFlutterArgs = "--dart-define=API_URL=http://10.0.2.2:8000"
    } elseif ($Device -eq "windows" -or $Device -eq "chrome" -or $Device -eq "edge") {
        $extraFlutterArgs = "--dart-define=API_URL=http://localhost:8000"
    }
}

$deviceArg = if ($Device) { "-d $Device" } else { "-d android" }

Start-Process powershell -ArgumentList @(
    "-NoExit",
    "-Command",
    "cd '$appDir'; Write-Host '[Flutter] Starting flutter run $deviceArg $extraFlutterArgs...' -ForegroundColor Cyan; flutter run $deviceArg $extraFlutterArgs"
) -WindowStyle Normal

Write-Host "  Flutter started in a new window." -ForegroundColor Green

# ─── Done ─────────────────────────────────────────────────────────────────────

Write-Host "`n[Done] Both servers are starting up." -ForegroundColor Green
Write-Host "  Backend health:  http://localhost:8000/healthz" -ForegroundColor DarkCyan
Write-Host "  Backend Swagger: http://localhost:8000/docs" -ForegroundColor DarkCyan
Write-Host "  Device Target:   $Device" -ForegroundColor DarkCyan

