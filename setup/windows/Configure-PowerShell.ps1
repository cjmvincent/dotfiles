###############################################################################
### PowerShell Console                                                        #
###############################################################################

Write-Host "Configuring Console..." -ForegroundColor "Yellow"

@(`
"HKCU:\Console\%SystemRoot%_System32_bash.exe",`
"HKCU:\Console\%SystemRoot%_System32_WindowsPowerShell_v1.0_powershell.exe",`
"HKCU:\Console\%SystemRoot%_SysWOW64_WindowsPowerShell_v1.0_powershell.exe",`
"HKCU:\Console\Windows PowerShell (x86)",`
"HKCU:\Console\Windows PowerShell",`
"HKCU:\Console"`
) | ForEach {
    If (!(Test-Path $_)) {
        New-Item -path $_ -ItemType Folder | Out-Null
    }

# Dimensions of window, in characters: 8-byte; 4b height, 4b width. Max: 0x7FFF7FFF (32767h x 32767w)
Set-ItemProperty $_ "WindowSize"           0x002D0078 # 45h x 120w
# Dimensions of screen buffer in memory, in characters: 8-byte; 4b height, 4b width. Max: 0x7FFF7FFF (32767h x 32767w)
Set-ItemProperty $_ "ScreenBufferSize"     0x0BB80078 # 3000h x 120w
# Percentage of Character Space for Cursor: 25: Small, 50: Medium, 100: Large
Set-ItemProperty $_ "CursorSize"           100
# Name of display font
Set-ItemProperty $_ "FaceName"             "Source Code Pro"
# Font Family: Raster: 0, TrueType: 54
Set-ItemProperty $_ "FontFamily"           54
# Dimensions of font character in pixels, not Points: 8-byte; 4b height, 4b width. 0: Auto
Set-ItemProperty $_ "FontSize"             0x00110000 # 17px height x auto width
# Boldness of font: Raster=(Normal: 0, Bold: 1), TrueType=(100-900, Normal: 400)
Set-ItemProperty $_ "FontWeight"           400
# Number of commands in history buffer
Set-ItemProperty $_ "HistoryBufferSize"    50
# Discard duplicate commands
Set-ItemProperty $_ "HistoryNoDup"         1
# Typing Mode: Overtype: 0, Insert: 1
Set-ItemProperty $_ "InsertMode"           1
# Enable Copy/Paste using Mouse
Set-ItemProperty $_ "QuickEdit"            1
# Background and Foreground Colors for Window: 2-byte; 1b background, 1b foreground; Color: 0-F
Set-ItemProperty $_ "ScreenColors"         0x0F
# Background and Foreground Colors for Popup Window: 2-byte; 1b background, 1b foreground; Color: 0-F
Set-ItemProperty $_ "PopupColors"          0xF0
# Adjust opacity between 30% and 100%: 0x4C to 0xFF -or- 76 to 255
Set-ItemProperty $_ "WindowAlpha"          0xF2

# The 16 colors in the Console color well. Stored as DWORD 0x00BBGGRR
# (hex color #RRGGBB with the red and blue bytes swapped).
# Theme: Jellybeans
Set-ItemProperty $_ "ColorTable00"         0x00151515 # Black (0)
Set-ItemProperty $_ "ColorTable01"         0x00BF9781 # DarkBlue (1)
Set-ItemProperty $_ "ColorTable02"         0x00197043 # DarkGreen (2)
Set-ItemProperty $_ "ColorTable03"         0x00796755 # DarkCyan (3)
Set-ItemProperty $_ "ColorTable04"         0x00202090 # DarkRed (4)
Set-ItemProperty $_ "ColorTable05"         0x00630054 # DarkMagenta (5)
Set-ItemProperty $_ "ColorTable06"         0x0085D0DA # DarkYellow (6)
Set-ItemProperty $_ "ColorTable07"         0x00888888 # Gray (7)
Set-ItemProperty $_ "ColorTable08"         0x00606060 # DarkGray (8)
Set-ItemProperty $_ "ColorTable09"         0x00D69776 # Blue (9)
Set-ItemProperty $_ "ColorTable10"         0x006AAD99 # Green (A)
Set-ItemProperty $_ "ColorTable11"         0x00EEB6C6 # Cyan (B)
Set-ItemProperty $_ "ColorTable12"         0x004C6ACF # Red (C)
Set-ItemProperty $_ "ColorTable13"         0x00C0A0F0 # Magenta (D)
Set-ItemProperty $_ "ColorTable14"         0x007AD0FA # Yellow (E)
Set-ItemProperty $_ "ColorTable15"         0x00D3E8E8 # White (F)
}

# Customizing PoSh syntax (only affects this session; put this block in your
# $PROFILE to make it stick)
# Theme: Jellybeans
Set-PSReadlineOption -Colors @{
    "Default"   = "#e8e8d3"
    "Comment"   = "#888888"
    "Keyword"   = "#8197bf"
    "String"    = "#99ad6a"
    "Operator"  = "#c6b6ee"
    "Variable"  = "#c6b6ee"
    "Command"   = "#8197bf"
    "Parameter" = "#e8e8d3"
    "Type"      = "#fad07a"
    "Number"    = "#cf6a4c"
    "Member"    = "#fad07a"
    "Emphasis"  = "#f0a0c0"
    "Error"     = "#902020"
}


### Package Providers
Write-Host "Installing Package Providers..." -ForegroundColor "Yellow"
Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force | Out-Null
Set-PSRepository -Name PSGallery -InstallationPolicy Trusted

### Install PowerShell Modules
Write-Host "Installing PowerShell Modules..." -ForegroundColor "Yellow"
Install-Module Posh-Git -Scope CurrentUser -Force
Install-Module PSWindowsUpdate -Scope CurrentUser -Force

### Update Modules
Write-Host "Updating Existing Powershell Modules..." -ForegroundColor "Yellow"
Update-Module -ErrorAction SilentlyContinue

### Update Help for Modules
Write-Host "Updating Help..." -ForegroundColor "Yellow"
Update-Help -Force -ErrorAction SilentlyContinue