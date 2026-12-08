@if not defined _echo echo off
REM Microsoft.VisualStudio.Component.UWP.VC.ARM64 is the only component that installs the ARM64 VCLibs
REM framework packages (Microsoft.VCLibs.140.00 and Microsoft.VCLibs.140.00.UWPDesktop) into the Windows
REM SDK's extension SDKs. The UWP workload installs only the x86 and x64 ones, and an ARM64 MSIX bundle has
REM to ship them beside it. Both installs add it, so either one is complete on its own.
echo Installing Visual Studio Build Tools 2022
call C:\Build\CollectLogs.cmd C:\Build\2022\vs_buildtools.exe --wait --quiet --norestart --nocache ^
    --installPath "%ProgramFiles%\Microsoft Visual Studio\2022\BuildTools" ^
    --add Microsoft.VisualStudio.Workload.MSBuildTools ^
    --add Microsoft.VisualStudio.Workload.UniversalBuildTools ^
    --add Microsoft.VisualStudio.Workload.VCTools ^
    --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64 ^
    --add Microsoft.VisualStudio.Component.VC.Tools.ARM64 ^
    --add Microsoft.VisualStudio.Component.UWP.VC.ARM64 ^
    --add Microsoft.NetCore.Component.SDK ^
    --add Microsoft.NetCore.Component.Runtime.3.1 ^
    --add Microsoft.NetCore.Component.Runtime.6.0 ^
    --add Microsoft.NetCore.Component.Runtime.7.0 ^
    --add Microsoft.NetCore.Component.Runtime.8.0 ^
    --add Microsoft.NetCore.Component.Runtime.9.0 ^
    --add Microsoft.VisualStudio.Component.Windows11SDK.26100 ^
    || IF "%ERRORLEVEL%"=="3010" EXIT 0

echo Installing Visual Studio Build Tools 2026
call C:\Build\CollectLogs.cmd C:\Build\2026\vs_buildtools.exe --wait --quiet --norestart --nocache ^
    --installPath "%ProgramFiles%\Microsoft Visual Studio\2026\BuildTools" ^
    --add Microsoft.VisualStudio.Workload.MSBuildTools ^
    --add Microsoft.VisualStudio.Workload.UniversalBuildTools ^
    --add Microsoft.VisualStudio.Workload.VCTools ^
    --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64 ^
    --add Microsoft.VisualStudio.Component.VC.Tools.ARM64 ^
    --add Microsoft.VisualStudio.Component.UWP.VC.ARM64 ^
    --add Microsoft.NetCore.Component.SDK ^
    --add Microsoft.NetCore.Component.Runtime.3.1 ^
    --add Microsoft.NetCore.Component.Runtime.6.0 ^
    --add Microsoft.NetCore.Component.Runtime.7.0 ^
    --add Microsoft.NetCore.Component.Runtime.8.0 ^
    --add Microsoft.NetCore.Component.Runtime.9.0 ^
    --add Microsoft.NetCore.Component.Runtime.10.0 ^
    --add Microsoft.NetCore.Component.Runtime.11.0 ^
    --add Microsoft.VisualStudio.Component.Windows11SDK.26100 ^
    || IF "%ERRORLEVEL%"=="3010" EXIT 0

echo Installing Microsoft Store Services SDK
msiexec /i C:\Build\MicrosoftStoreServicesSDK.msi /quiet

echo Visual Studio Build Tools installation complete