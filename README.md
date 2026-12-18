# file-organizer-scripts

Coleção de scripts em **bash** para organizar arquivos datados (formato `yyyymmdd_*`,
como `20221213_074837.jpg`) em pastas por **ano** e **mês** (ex: `4-abril/`, `12-dezembro/`).

Sem dependências externas — funciona em Linux e macOS com bash padrão.

## ✨ Funcionalidades

- 📁 Mover arquivos por prefixo (`mover_arquivos.sh`)
- 📅 Organizar por ano e mês com filtro interativo (`organizar_por_ano_mes.sh`)
- 🗓️ Organizar por mês, com opção de filtrar por ano (`organizar_por_mes.sh`)
- 🔤 Renomear meses para português (`renomear_meses.sh`)

## 🚀 Uso rápido

```bash
chmod +x scripts/*.sh
./scripts/organizar_por_mes.sh /caminho/para/fotos
```
