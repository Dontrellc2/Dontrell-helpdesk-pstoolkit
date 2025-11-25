# Returns disk space and memory usage details
Get-PSDrive -PSProvider FileSystem |
Select-Object Name, Free, Used, @{Name='Total';Expression={$_.Free + $_.Used}}

Get-CimInstance Win32_OperatingSystem |
Select-Object TotalVisibleMemorySize, FreePhysicalMemory