#!/bin/bash
# Uso: ./mover_arquivos.sh [-d] /caminho/do/diretorio
# -d : remove subpastas vazias após mover

REMOVER_VAZIAS=0
if [ "$1" = "-d" ]; then
    REMOVER_VAZIAS=1
    shift
fi

DIR="${1:-.}"
DIR=$(cd "$DIR" 2>/dev/null && pwd) || { echo "Diretório inválido"; exit 1; }

echo "Movendo arquivos de subpastas para: $DIR"

find "$DIR" -mindepth 1 -type f | while IFS= read -r arquivo; do
    nome=$(basename "$arquivo")
    destino="$DIR/$nome"
    contador=1
    while [ -e "$destino" ]; do
        if [[ "$nome" == *.* ]]; then
            destino="$DIR/${nome%.*}_$contador.${nome##*.}"
        else
            destino="$DIR/${nome}_$contador"
        fi
        ((contador++))
    done
    mv -- "$arquivo" "$destino"
    echo "Movido: $arquivo -> $destino"
done

if [ "$REMOVER_VAZIAS" -eq 1 ]; then
    echo "Removendo pastas vazias..."
    find "$DIR" -mindepth 1 -type d -empty -delete
fi

echo "Concluído!"
