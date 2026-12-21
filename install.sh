#!/usr/bin/env bash
set -euo pipefail

# Diretório base onde o repositório foi clonado
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${HOME}/.config"
BACKUP_DIR="${HOME}/.config_backup_$(date +%Y%m%d_%H%M%S)"
BACKUP_CREATED=false

# Mapeamento: "pasta_no_repo:subpasta_config:arquivo_destino"
TARGETS=(
    "fastfetch:fastfetch:config.jsonc"
    "i3:i3:config"
    "i3:i3:i3status.conf"
    "rofi:rofi:config.rasi"
    "kitty:kitty:kitty.conf"
)

echo "Iniciando instalação das dotfiles de: $REPO_DIR"
echo "Destino: $CONFIG_DIR"
echo "------------------------------------------------"

for entry in "${TARGETS[@]}"; do
    IFS=":" read -r src_dir dst_sub dir_file <<< "$entry"

    src_file="${REPO_DIR}/${src_dir}/${dir_file}"
    dst_dir="${CONFIG_DIR}/${dst_sub}"
    dst_file="${dst_dir}/${dir_file}"

    # Garante que o arquivo existe no repositório antes de prosseguir
    if [[ ! -f "$src_file" ]]; then
        echo "[AVISO] Arquivo não encontrado no repositório, pulando: $src_file"
        continue
    fi

    # 1 e 2: Verifica se existe pasta/configuração antiga e faz backup
    if [[ -d "$dst_dir" ]] && [[ -n "$(ls -A "$dst_dir" 2>/dev/null)" ]]; then
        if [[ "$BACKUP_CREATED" = false ]]; then
            mkdir -p "$BACKUP_DIR"
            BACKUP_CREATED=true
            echo "[BACKUP] Pasta de backup criada em: $BACKUP_DIR"
        fi
        mkdir -p "${BACKUP_DIR}/${dst_sub}"
        cp -a "${dst_dir}/." "${BACKUP_DIR}/${dst_sub}/"
        echo "[BACKUP] Conteúdo de '$dst_dir' salvo em '${BACKUP_DIR}/${dst_sub}'"
    fi

    # 3 e 4: Cria a pasta se não existir e copia o arquivo mantendo o padrão
    mkdir -p "$dst_dir"
    cp -f "$src_file" "$dst_file"
    echo "[OK] Instalado: $dst_file"
done

echo "------------------------------------------------"
if [[ "$BACKUP_CREATED" = true ]]; then
    echo "Concluído! Seu backup está em: $BACKUP_DIR"
else
    echo "Concluído! Nenhuma configuração antiga precisou de backup."
fi
