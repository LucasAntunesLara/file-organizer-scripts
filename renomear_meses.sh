#!/bin/bash
# renomear_meses.sh
# Converte pastas no formato "7 - JUL" para "7-julho"

# Diretório alvo (padrão: diretório atual)
DIRETORIO="${1:-.}"

# Mapa de abreviações para nomes completos (minúsculo)
declare -A MESES=(
    ["JAN"]="janeiro"
    ["FEV"]="fevereiro"
    ["MAR"]="marco"
    ["ABR"]="abril"
    ["MAI"]="maio"
    ["JUN"]="junho"
    ["JUL"]="julho"
    ["AGO"]="agosto"
    ["SET"]="setembro"
    ["OUT"]="outubro"
    ["NOV"]="novembro"
    ["DEZ"]="dezembro"
)

# Verifica se o diretório existe
if [ ! -d "$DIRETORIO" ]; then
    echo "Erro: diretório '$DIRETORIO' não encontrado."
    exit 1
fi

cd "$DIRETORIO" || exit 1

# Contador
alterados=0
ignorados=0

# Percorre as pastas
for pasta in */; do
    # Remove a barra final
    pasta="${pasta%/}"

    # Verifica se está no formato: número - MES (ex: "7 - JUL")
    if [[ "$pasta" =~ ^([0-9]+)\ *-\ *([A-Za-z]+)$ ]]; then
        numero="${BASH_REMATCH[1]}"
        mes="${BASH_REMATCH[2]^^}"  # Converte para maiúsculo

        if [[ -n "${MESES[$mes]}" ]]; then
            novo_nome="${numero}-${MESES[$mes]}"

            if [ -d "$novo_nome" ]; then
                echo "⚠️  Pulando '$pasta' → '$novo_nome' já existe"
                ((ignorados++))
            else
                if mv "$pasta" "$novo_nome"; then
                    echo "✓ '$pasta' → '$novo_nome'"
                    ((alterados++))
                else
                    echo "✗ Falha ao renomear '$pasta'"
                fi
            fi
        else
            echo "⚠️  Pulando '$pasta' — mês '$mes' não reconhecido"
            ((ignorados++))
        fi
    fi
done

echo ""
echo "========================================"
echo "Pastas renomeadas: $alterados"
echo "Pastas ignoradas:  $ignorados"
echo "========================================"