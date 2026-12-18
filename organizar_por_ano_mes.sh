#!/bin/bash

# Script para organizar arquivos por mês, filtrando por ano informado pelo usuário
# Formato esperado dos arquivos: yyyymmdd_* (ex: 20221213_074837.jpg)

# Diretório de origem (padrão: diretório atual)
SOURCE_DIR="${1:-.}"

# Verificar se o diretório existe
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Erro: O diretório '$SOURCE_DIR' não existe."
    exit 1
fi

# Perguntar o ano ao usuário
while true; do
    read -rp "Qual ano você deseja organizar? (ex: 2022): " ANO
    if [[ "$ANO" =~ ^[0-9]{4}$ ]]; then
        break
    else
        echo "Ano inválido. Digite um ano com 4 dígitos (ex: 2022)."
    fi
done

echo "Organizando arquivos do ano $ANO..."

# Array com os meses (índice 0 = janeiro, ..., 11 = dezembro)
meses=("janeiro" "fevereiro" "março" "abril" "maio" "junho" \
       "julho" "agosto" "setembro" "outubro" "novembro" "dezembro")

# Contador
count=0

# Percorrer apenas arquivos que começam com o ano informado + 4 dígitos
for file in "$SOURCE_DIR"/"$ANO"[0-9][0-9][0-9][0-9]_*; do
    # Pular se não for arquivo (ex: diretório ou inexistente)
    [ -f "$file" ] || continue

    # Extrair o nome base
    basename=$(basename "$file")

    # Extrair o mês (posições 5-6 do nome: yyyyMMdd)
    mes_num=${basename:4:2}

    # Validar se o mês está entre 01 e 12
    if ! [[ "$mes_num" =~ ^0[1-9]$|^1[0-2]$ ]]; then
        echo "Ignorado (mês inválido): $basename"
        continue
    fi

    # Converter para número inteiro (remove zero à esquerda)
    mes_int=$((10#$mes_num))

    # Nome do mês em português (índice = mes_int - 1)
    mes_nome="${meses[$((mes_int - 1))]}"

    # Nome da pasta no formato "número-mês"
    pasta_destino="$SOURCE_DIR/${mes_int}-${mes_nome}"

    # Criar a pasta se não existir
    mkdir -p "$pasta_destino"

    # Mover o arquivo
    mv "$file" "$pasta_destino/"
    echo "Movido: $basename → ${mes_int}-${mes_nome}/"
    ((count++))
done

# Resultado final
if [ $count -eq 0 ]; then
    echo "Nenhum arquivo do ano $ANO no formato 'yyyymmdd_*' foi encontrado."
else
    echo "Total de $count arquivo(s) do ano $ANO organizado(s) por mês."
fi
