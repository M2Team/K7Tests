param(
    [Parameter(Mandatory)]
    [string]$Program,
    [Parameter(Mandatory)]
    [string]$AssetsDir
)

BeforeDiscovery {
    Import-Module -Force "$PSScriptRoot/../helpers.psm1" -Verbose:$false
}

Describe "Zstd tests for <InputFile>" -Tag "NanaZip" -ForEach @(
    foreach ($File in (Get-ChildItem -Path "$AssetsDir/TestData/Canterbury" -File -Recurse -Name)) {
        @{ InputFile = "$AssetsDir/TestData/Canterbury/$File" }
    }
    foreach ($File in (Get-ChildItem -Path "$AssetsDir/TestData/Artificial" -File -Recurse -Name)) {
        @{ InputFile = "$AssetsDir/TestData/Artificial/$File" }
    }
) {
    . $PSScriptRoot/../fixtures/testdir.ps1
    . $PSScriptRoot/../fixtures/roundtrip.ps1

    BeforeAll {
        $FileName = Split-Path -Leaf $InputFile
    }

    Context "with zstd <Zstd>" -ForEach @(
        @{ Zstd = "$AssetsDir/Zstd/zstd-v1.6.0-win64.exe" }
    ) {
        It "decompresses archives created by zstd <CompressOptions>" -ForEach @(
            @{ CompressOptions = @() }
            foreach ($Level in 1..19) {
                @{ CompressOptions = @("-$Level") }
            }
            foreach ($Level in 20..22) {
                @{ CompressOptions = @("--ultra", "-$Level") }
            }
            foreach ($Option in @(
                    "--fast",
                    "--fast=5",
                    "--check",
                    "--no-check",
                    "--no-content-size",
                    "--no-compress-literals",
                    "--long",
                    "--single-thread"
                )) {
                @{ CompressOptions = @($Option) }
            }
            foreach ($Threads in 1, 2) {
                @{ CompressOptions = @("-T$Threads") }
            }
            @{ CompressOptions = @("-T2", "--jobsize=512K") }
        ) {
            $CompressedFile = "$TestDrive/compressed/$FileName.zst"
            $Output = & $Zstd -q @CompressOptions -o $CompressedFile -- $InputFile 2>&1
            $ExitCode = $LASTEXITCODE
            $Output | Write-Verbose -Verbose:$VerbosePreference
            $ExitCode | Should -Be 0

            Expand-7zArchive `
                -Program $Program `
                -CompressedFile $CompressedFile `
                -ExtractedDir "$TestDrive/extracted" `
                -Verbose:$VerbosePreference
            "$TestDrive/extracted/$FileName" | Should -EqualFile $InputFile
        }

        It "creates compatible .zst archives <CompressOptions>" -ForEach $RoundtripZstd {
            $CompressedFile = "$TestDrive/compressed/$FileName.zst"
            Invoke-Roundtrip `
                -Program $Program `
                -InputFile $InputFile `
                -CompressedFile $CompressedFile `
                -ExtractedDir "$TestDrive/extracted" `
                -CompressOptions $CompressOptions `
                -Verbose:$VerbosePreference
            "$TestDrive/extracted/$FileName" | Should -EqualFile $InputFile

            $ExtractedFile = "$TestDrive/extracted/zstd-$FileName"
            $Output = & $Zstd -q -d -o $ExtractedFile -- $CompressedFile 2>&1
            $ExitCode = $LASTEXITCODE
            $Output | Write-Verbose -Verbose:$VerbosePreference
            $ExitCode | Should -Be 0
            $ExtractedFile | Should -EqualFile $InputFile
        }
    }
}
