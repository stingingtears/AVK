"""Часть 1: что о машине говорят Python и ОС (Windows)."""
import os
import platform
import shutil
import subprocess

print("platform.machine():", platform.machine())
print("platform.processor():", platform.processor())
print("platform.system() / release():", platform.system(), platform.release())
print("os.cpu_count():", os.cpu_count())
print("Python:", platform.python_version())


def run(cmd):
    try:
        out = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
        return (out.stdout or out.stderr).strip()
    except Exception as exc:  # noqa: BLE001
        return f"<{exc}>"


# Аналог `lscpu` / `wmic cpu get name` на Windows 11 (wmic удалён):
# сведения о процессоре и кэшах берём через CIM/WMI.
ps = shutil.which("powershell") or shutil.which("pwsh")
if ps:
    script = (
        "Get-CimInstance Win32_Processor | "
        "Select-Object Name,NumberOfCores,NumberOfLogicalProcessors,"
        "MaxClockSpeed,L2CacheSize,L3CacheSize | Format-List; "
        "Get-CimInstance Win32_CacheMemory | "
        "Select-Object Level,Associativity,MaxCacheSize,InstalledSize | Format-Table -AutoSize"
    )
    print("\n--- Win32_Processor / Win32_CacheMemory (CIM) ---")
    print(run([ps, "-NoProfile", "-Command", script]))
else:
    print("PowerShell не найден")
