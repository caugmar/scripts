#!/bin/sh
# 
# Limpa o cache do repositório que vai ser atualizado,
# para que ele veja as atualizações.
/opt/KopiaUI/resources/server/kopia \
	--config-file=/home/guto/.config/kopia/repository-1786643332412.config \
	cache clear

rclone sync /media/guto/VAULT/kopia-repo/ /media/guto/Arca/kopia-repo/ \
  --progress \
  --verbose \
  --create-empty-src-dirs

