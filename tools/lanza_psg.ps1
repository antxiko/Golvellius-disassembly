# lanza_psg.ps1 -nombre psg_04 -siempre 0x04 [-segs 90] [-solo 1]: UN openMSX (Philips VG-8020, la BIOS que se ha
# leido para golv_run.py) con tools/omsx_psg.tcl: lo que el juego escribe de verdad en el PSG, en
# work/<nombre>/psg.txt. Con -siempre, la peticion del titulo (y todas) se cambia por ese numero: la pieza entera.
param([string]$nombre = "psg", [string]$segs = "90", [string]$siempre = "", [string]$teclas = "0:0x00", [string]$maquina = "Philips_VG_8020", [string]$solo = "")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/$nombre" | Out-Null
$env:PSG_OUT = "work/$nombre"
$env:PSG_FIN = $segs
$env:PSG_SIEMPRE = $siempre
# el motor (banco 1 en 0x8000): el cuadro b1:801B (su primer byte, 0x21 = 33) y la peticion b1:8548 (0x4F = 79);
# ningun otro banco tiene esos bytes ahi
$env:PSG_FRAME = "0x801B"
$env:PSG_FRAME_BYTE = "33"
$env:PSG_PIDE = "0x8548"
$env:PSG_PIDE_BYTE = "79"
# la RAM del motor: 0xE340-0xE434
$env:PSG_MRAM = "58176 244"
$env:PSG_PIDE_NO = ""
$env:PSG_TECLAS = $teclas
# -solo: desde la segunda peticion, al `ret` de b1:8547: la primera pieza suena entera
if ($solo -ne "") { $env:PSG_SOLO = "0x8547" } else { Remove-Item Env:PSG_SOLO -ErrorAction SilentlyContinue }
# con -solo tambien se desvia "calla todo" (b1:851C, primer byte 0xDD = 221): el titulo la llama al empezar
if ($solo -ne "") { $env:PSG_INIT = "0x851C 221" } else { Remove-Item Env:PSG_INIT -ErrorAction SilentlyContinue }
$args_ = @("-machine", $maquina, "-cart", "golvellius.rom", "-romtype", "ASCII16", "-script", "tools/omsx_psg.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -Wait -WindowStyle Minimized
"hecho" | Out-File -Encoding ascii "work/$nombre/fin.txt"
