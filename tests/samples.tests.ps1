param(
    [Parameter(Mandatory)]
    [string]$Program,
    [Parameter(Mandatory)]
    [string]$AssetsDir
)

BeforeDiscovery {
    Import-Module -Force "$PSScriptRoot/../helpers.psm1" -Verbose:$false
}

Describe "NanaZip-specific container tests" -Tag "NanaZip" {
    . $PSScriptRoot/../fixtures/testdir.ps1

    It "parses the archive <InputFile>" -ForEach @(
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Electron.Sample.asar" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/ExFat.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Gguf.Sample.gguf" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Le.Sample.386" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Le.Sample.vxd" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Le.Sample.W3.exe" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Le.Sample.W4.vxd" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Littlefs.V1.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Littlefs.V2.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Ne.Sample.dll" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Ne.Sample.drv" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Ne.Sample.exe" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Ne.Sample.fon" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Ntfs.Sample.4Kn.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Pri.Sample.pri" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/RegistryHive.Sample.hiv" }
        # @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/ROMFS.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SafeTensors.Sample.safetensors" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/StorageSpaces.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SxS.Sample.dcd" }
        # It's the dependency file for SxS.Sample.dcd, so we skip it.
        # @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SxS.Sample.dcd.src" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SxS.Sample.dcm" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SxS.Sample.dcn" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SxS.Sample.dcs" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/SxS.Sample.exe" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/WebAssembly.Sample.wasm" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Wof.Sample.Lzx.wof" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Wof.Sample.wof" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/ZealFS.V1.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/ZealFs.V1.Sample.New.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/ZealFs.V2.Sample.F16.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/ZealFs.V2.Sample.F8.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.BigEndian.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.GangHeaderAbsoluteOffset.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.GangHeaderRelativeOffset.img" }
        # We don't support ZFS LZJB compression, so we skip this sample.
        # @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.LittleEndian.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.MixedEndian.img" }
        @{ InputFile = "$AssetsDir/TestData/NanaZip.Codecs.Samples/Zfs.Sample.RawChecksum.img" }
    ) {
        $Output = & $Program t $InputFile 2>&1
        $ExitCode = $LASTEXITCODE
        $Output | Write-Verbose -Verbose:$VerbosePreference
        $ExitCode | Should -Be 0
    }
}
