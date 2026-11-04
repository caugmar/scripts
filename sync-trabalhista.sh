#!/bin/bash
#
# Equivalente em rclone do backup-trabalhista.bat original (que já usava rclone).
#
# Ajuste SRC e DST conforme necessário:
#   SRC -> ponto de montagem CIFS do TRABALHISTA-PC (equivalente ao "t:" do .bat)
#   DST -> pasta local de destino do backup (equivalente ao "d:/backup-minister/" do .bat)

set -e

SRC="/media/guto/trabalhista"
DST="/media/guto/VAULT/backup-minister/trabalhista"

# Opções de velocidade/comportamento:
#   copy                 -> só copia/atualiza, nunca apaga no destino (equivalente ao rsync sem --delete)
#   --update              -> não sobrescreve arquivos de destino mais novos (igual ao --update do rsync)
#   --modify-window=10s   -> tolerância na comparação de datas (equivalente ao --modify-window=10 do rsync)
#   --size-only           -> compara só tamanho, sem checar hash/modtime — muito mais rápido em disco local/CIFS
#   --transfers=16        -> arquivos transferidos em paralelo (padrão é 4; local/CIFS aguenta bem mais)
#   --checkers=32         -> checagens de metadados em paralelo (mais barato que transfers, pode ser bem maior)
#   --multi-thread-streams=4 -> paraleliza a cópia de arquivos grandes individuais
#   --multi-thread-cutoff=50M -> só usa multi-thread em arquivos acima desse tamanho
#   --fast-list           -> lista tudo de uma vez em vez de diretório por diretório (ajuda em árvores grandes)
#   --progress            -> barra/estatísticas de progresso (equivalente ao --info=progress2 do rsync)
#   --stats=5s            -> atualiza estatísticas a cada 5s
#   --no-update-modtime   -> não perde tempo reescrevendo modtime quando já bate

#RCLONE_OPTS=(
#  --update
#  --modify-window=10s
#  --size-only
#  --transfers=16
#  --checkers=32
#  --multi-thread-streams=4
#  --multi-thread-cutoff=50M
#  --fast-list
#  --progress
#  --stats=5s
#)

RCLONE_OPTS=(
  --update
  --modify-window=10s
  --size-only
  --transfers=2        # Reduzido de 16 para 2 (evita concorrência simultânea no FAT)
  --checkers=4         # Reduzido de 32 para 4
  --fast-list
  --progress
  --stats=5s
)


mkdir -p "$DST"

# --- Linhas comentadas no .bat/rsync original (mantidas comentadas aqui) ---
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl5/"        "$DST/fl5/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52015/"    "$DST/fl52015/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52014/"    "$DST/fl52014/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52013/"    "$DST/fl52013/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52012/"    "$DST/fl52012/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52011/"    "$DST/fl52011/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/FL52010/"    "$DST/FL52010/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52003/"    "$DST/fl52003/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52004/"    "$DST/fl52004/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52005/"    "$DST/fl52005/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52006/"    "$DST/fl52006/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/FL52007/"    "$DST/FL52007/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52008/"    "$DST/fl52008/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl52009/"    "$DST/fl52009/"
# rclone copy "${RCLONE_OPTS[@]}" "$SRC/fl5anter/"   "$DST/fl5anter/"

# --- Linhas ativas ---
rclone copy "${RCLONE_OPTS[@]}" "$SRC/CertificadoCNS/" "$DST/CertificadoCNS/"

rclone copy "${RCLONE_OPTS[@]}" "$SRC/Users/Leonardo/Documents/CONECTIVIDADE SOCIAL EMPREGADOR/" \
                                 "$DST/conectividade-social-empregador/"

rclone copy "${RCLONE_OPTS[@]}" "$SRC/Users/Leonardo/Documents/Empregado Domestico/" \
                                 "$DST/empregado-domestico/"

rclone copy "${RCLONE_OPTS[@]}" "$SRC/Users/Leonardo/Documents/Empregador WEB Senhas  procuração/" \
                                 "$DST/empregador-web-senhas-procuracao/"

rclone copy "${RCLONE_OPTS[@]}" "$SRC/ProjetoZ/" "$DST/ProjetoZ/"

echo "Backup concluído."
