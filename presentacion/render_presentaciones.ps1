param(
  [switch]$Pdf
)

$presentacion = $PSScriptRoot
$quartoCommand = Get-Command quarto -ErrorAction SilentlyContinue
$quarto = if ($quartoCommand) {
  $quartoCommand.Source
} elseif (Test-Path "C:\Program Files\Quarto\bin\quarto.exe") {
  "C:\Program Files\Quarto\bin\quarto.exe"
} else {
  throw "No se encontró Quarto."
}
$chrome = "C:\Program Files\Google\Chrome\Application\chrome.exe"

Get-ChildItem -Path $presentacion -Filter "*.qmd" | ForEach-Object {
  & $quarto render $_.FullName

  if ($Pdf) {
    $html = [System.IO.Path]::ChangeExtension($_.FullName, ".html")
    $pdfPath = [System.IO.Path]::ChangeExtension($_.FullName, ".pdf")
    $url = "file:///" + $html.Replace("\", "/") + "?print-pdf"

    & $chrome `
      --headless `
      --disable-gpu `
      --no-sandbox `
      --virtual-time-budget=10000 `
      --no-pdf-header-footer `
      "--print-to-pdf=$pdfPath" `
      $url
  }
}
