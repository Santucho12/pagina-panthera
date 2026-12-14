# Revisión semanal de los armadores contra la tienda (2026-12-13, pedido del usuario). SOLO LEE: no cambia ni sube nada.
# La corre el Programador de tareas de Windows ("Panthera - revisión de armadores", lunes 10:00). Deja el informe en
# herramientas/revision/informes/AAAA-MM-DD.txt y avisa con una notificación de Windows.
$raiz = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
Set-Location $raiz
$fecha = Get-Date -Format 'yyyy-MM-dd'
$inf = Join-Path $PSScriptRoot "informes\$fecha.txt"
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$texto = (& node 'herramientas/revision/revisa_armadores.mjs' 2>&1 | Out-String)
[IO.File]::WriteAllText($inf, $texto, [Text.UTF8Encoding]::new($false))
$lineas = $texto -split "`n"
# Charms que la tienda tiene SIN FOTO (ícono de cámara): no se pueden sumar al armador; no cuentan como cambio
# hasta que Panthera les cargue una foto (entonces hay que sacarlos de acá y sumarlos).
$conocidos = @('/productos/corazon-con-arbol-de-corazones-3551/', '/productos/galaxias-2758-134dd/')
function Cuenta($desde, $hasta) {
  $en = $false; $n = 0
  foreach ($l in $lineas) {
    if ($l -match $desde) { $en = $true; continue }
    if ($en -and $hasta -and $l -match $hasta) { break }
    if ($en -and $l -match '^\s+\[' -and $l -notmatch 'ya está sin stock') { $n++ }
    if ($en -and $l -match '^\s{4}\S.*/productos/' -and -not ($conocidos | Where-Object { $l.Contains($_) })) { $n++ }
  }
  $n
}
$cambios = (Cuenta 'PRECIOS Y STOCK' 'YA NO SE PUEDEN') + (Cuenta 'YA NO SE PUEDEN' 'EN LA TIENDA PERO') + (Cuenta 'EN LA TIENDA PERO' $null)
if ($texto -notmatch 'PRECIOS Y STOCK') { $titulo = 'Panthera: la revisión no pudo correr'; $msg = 'Mirá el informe ' + $fecha }
elseif ($cambios -eq 0) { $titulo = 'Panthera: armadores al día'; $msg = 'Sin cambios de precios, stock ni productos.' }
else { $titulo = "Panthera: $cambios cambios para actualizar"; $msg = 'Pedile a Claude: "actualizá los armadores". Informe: ' + $fecha }
[IO.File]::AppendAllText($inf, "`n== Aviso que se mostró: $titulo · $msg`n", [Text.UTF8Encoding]::new($false))
Add-Type -AssemblyName System.Windows.Forms
$n = New-Object System.Windows.Forms.NotifyIcon
$n.Icon = [System.Drawing.SystemIcons]::Information; $n.Visible = $true
$n.ShowBalloonTip(30000, $titulo, $msg, 'Info'); Start-Sleep -Seconds 32; $n.Dispose()
