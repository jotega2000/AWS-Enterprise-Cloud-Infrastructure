
# AWS Enterprise Cloud Infrastructure
# Automated CloudFormation Template Validation

param(
    [string]$Region = "us-east-2"
)

$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent $PSScriptRoot
$TemplatePath = Join-Path $ProjectRoot "cloudformation"

$Passed = 0
$Failed = 0

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "AWS CLOUDFORMATION TEMPLATE VALIDATION" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Region: $Region"
Write-Host "Template directory: $TemplatePath"

if (-not (Get-Command aws -ErrorAction SilentlyContinue)) {
    Write-Host "AWS CLI is not installed." -ForegroundColor Red
    exit 1
}

$Templates = @(Get-ChildItem -Path $TemplatePath -File |
    Where-Object { $_.Extension -in ".yaml", ".yml" })

if ($Templates.Count -eq 0) {
    Write-Host "No CloudFormation templates found." -ForegroundColor Red
    exit 1
}

foreach ($Template in $Templates) {

    Write-Host "`nValidating: $($Template.Name)" -ForegroundColor Cyan

    aws cloudformation validate-template `
        --template-body "file://$($Template.FullName)" `
        --region $Region `
        --query Description `
        --output text `
        --no-cli-pager

    if ($LASTEXITCODE -eq 0) {
        Write-Host "PASSED" -ForegroundColor Green
        $Passed++
    }
    else {
        Write-Host "FAILED" -ForegroundColor Red
        $Failed++
    }
}

$Total = $Passed + $Failed
$SuccessRate = [math]::Round(($Passed / $Total) * 100, 2)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "VALIDATION SUMMARY" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "Total templates: $Total"
Write-Host "Passed: $Passed" -ForegroundColor Green
Write-Host "Failed: $Failed" -ForegroundColor Red
Write-Host "Success rate: $SuccessRate%"

if ($Failed -gt 0) {
    exit 1
}

exit 0
