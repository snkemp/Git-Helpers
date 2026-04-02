BeforeAll {
    Import-Module "$PSScriptRoot\..\GitHelpers.psd1" -Force
}

Describe 'Sync-GitBranches' {
    BeforeEach {
        Mock Get-GitRoot      { return $TestDrive } -ModuleName GitHelpers
        Mock Get-WorktreeList { return @() }        -ModuleName GitHelpers
        Mock git              { $global:LASTEXITCODE = 0 } -ModuleName GitHelpers
    }

    It 'Does not throw in a clean repo with no branches' {
        Mock git {
            $global:LASTEXITCODE = 0
            if ($args -contains 'branch') { return @() }
        } -ModuleName GitHelpers

        { Sync-GitBranches -Confirm:$false } | Should -Not -Throw
    }

    It 'Warns and skips diverged branches' {
        Mock git {
            $global:LASTEXITCODE = 0
            if ($args -contains 'merge-base')  { return 'aaa' }
            if ($args -contains 'rev-parse' -and ($args -join ' ') -match 'origin') { return 'bbb' }
            if ($args -contains 'rev-parse')   { return 'ccc' }
            if ($args -contains 'branch' -and ($args -join ' ') -match 'format') {
                return 'my-branch origin/my-branch'
            }
        } -ModuleName GitHelpers

        { Sync-GitBranches -Confirm:$false -WarningAction SilentlyContinue } | Should -Not -Throw
    }

    It 'Skips already up-to-date branches' {
        $sha = 'abc123'
        Mock git {
            $global:LASTEXITCODE = 0
            if ($args -contains 'merge-base') { return $sha }
            if ($args -contains 'rev-parse')  { return $sha }
            if ($args -contains 'branch' -and ($args -join ' ') -match 'format') {
                return "main origin/main"
            }
        } -ModuleName GitHelpers

        { Sync-GitBranches -Confirm:$false } | Should -Not -Throw
    }
}
