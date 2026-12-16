# Tests for feature 0000902 req-002: a setup.ps1 crash names its exit code and
# the PowerShell version. Keep this file ASCII.

. (Join-Path $PSScriptRoot 'helpers\assert.ps1')
. (Join-Path $PSScriptRoot 'helpers\setup-workspace.ps1')

try {
    foreach ($case in @(@{ Code = 139; Crash = $true }, @{ Code = 1; Crash = $false })) {
        $ws = New-SetupWorkspace
        [System.IO.File]::WriteAllText((Join-Path $ws 'ravintio-zero/setup.ps1'), "exit $($case.Code)`n")
        $run = Invoke-Setup $ws @('claude-code')
        Assert-Equal $case.Code $run.Code "req-002: the exit code $($case.Code) reaches the suite"
        $line = "setup.ps1 crashed: exit $($case.Code), PowerShell $($PSVersionTable.PSVersion)"
        Assert-Equal $case.Crash ($run.Output.Contains($line)) "req-002: exit $($case.Code) crash line present is $($case.Crash)"
        Remove-SetupWorkspace $ws
    }
}
finally { Remove-AllWorkspaces }

Complete-Suite
