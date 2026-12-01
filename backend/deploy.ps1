<#
.SYNOPSIS
    Deploy TripHub Backend to Google Cloud Run
#>

$Region = "us-east1"
$Service = "triphub-backend"

Write-Host "Deploying to Cloud Run with Cost Guardrails..." -ForegroundColor Cyan

gcloud run deploy $Service `
  --source . `
  --region $Region `
  --allow-unauthenticated `
  --max-instances=2 `
  --min-instances=0 `
  --concurrency=80 `
  --cpu=1 `
  --memory=512Mi `
  --timeout=60s `
  --service-account triphub-backend@triphub-yc.iam.gserviceaccount.com `
  --set-env-vars "AI_MODEL=gpt-4o-mini,AI_TIMEOUT_SECONDS=90,ENV=production,FIREBASE_PROJECT_ID=triphub-yc,FIRESTORE_DATABASE=(default),GCP_PROJECT_ID=triphub-yc,LOG_LEVEL=INFO,MAX_AI_CALLS_PER_USER_PER_DAY=20" `
  --set-secrets "GEMINI_API_KEY=GEMINI_API_KEY:latest,OPENAI_API_KEY=OPENAI_API_KEY:latest"

Write-Host "Deployment Completed." -ForegroundColor Green
