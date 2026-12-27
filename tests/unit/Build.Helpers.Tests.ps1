BeforeAll {
    . (Join-Path $PSScriptRoot '../../tools/Build.Helpers.ps1')
}

Describe 'Get-MamlCommandName' {
    It 'reads non-ASCII command names from BOM-less UTF-8 MAML' {
        $path = Join-Path $TestDrive 'Example-Help.xml'
        $name = 'Get-' + [char]0x65E5 + [char]0x672C + [char]0x8A9E
        $xml = @"
<?xml version="1.0" encoding="utf-8"?>
<helpItems xmlns:command="http://schemas.microsoft.com/maml/dev/command/2004/10">
  <command:command>
    <command:details>
      <command:name>$name</command:name>
    </command:details>
  </command:command>
</helpItems>
"@
        [System.IO.File]::WriteAllText($path, $xml, [System.Text.UTF8Encoding]::new($false))

        Get-MamlCommandName -Path $path | Should -BeExactly $name
    }
}
