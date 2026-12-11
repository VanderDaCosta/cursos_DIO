# pegar o diretório atual
$scriptDirectory = Split-Path -Path $MyInvocation.MyCommand.Definition -Parent

#arquivo de saída com todos sql 
$outputfile = join-path -Path $scriptDirectory -ChildPath "migration.sql"

#Verifica se o arquivo de saída já existe, se existir, remove
if (Test-Path $outputfile) {
    Remove-Item $outputfile
}

#Pega o Conteúdo de todos os arquivos .sql no diretório atual e subdiretórios
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Recurse -Filter *.sql -File | Sort-Object Name

# Concatenando Arquivos
foreach ($file in $sqlFiles) {
    # Adiciona o conteúdo do arquivo ao arquivo de saída
    Get-Content $file.FullName | Out-File -Append -FilePath $outputfile 
    "GO" | Out-File -Append -FilePath $outputfile
}

write-Host "Todos os arquivos SQL foram concatenados em $outputfile"