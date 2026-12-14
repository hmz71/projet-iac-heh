#!/usr/bin/env bash
# Script d'amorçage : crée les 3 buckets S3 de l'état Terraform.
# À lancer UNE SEULE FOIS, avant le premier "terraform init".
# Usage : bash scripts/create_bucket.sh
#         SUFFIX=-hmz71 bash scripts/create_bucket.sh   (si les noms sont pris)
set -euo pipefail

REGION="us-east-1"
PREFIX="heh-tfstate"
SUFFIX="${SUFFIX:--hmz71}"   # nom "heh-tfstate-hmz71"
for ENV in dev staging prod; do
  BUCKET="${PREFIX}-${ENV}${SUFFIX}"
  echo "=== ${BUCKET}"

  # 1. Création (en us-east-1, pas de LocationConstraint)
  if aws s3api head-bucket --bucket "$BUCKET" 2>/dev/null; then
    echo "    existe déjà"
  else
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"
  fi

  # 2. Bloquer tout accès public
  aws s3api put-public-access-block --bucket "$BUCKET" \
    --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

  # 3. Versioning : garde l'historique des fichiers d'état
  aws s3api put-bucket-versioning --bucket "$BUCKET" \
    --versioning-configuration Status=Enabled

  # 4. Chiffrement par défaut (SSE-S3 / AES256)
  aws s3api put-bucket-encryption --bucket "$BUCKET" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

  echo "    OK : privé, versionné, chiffré"
done

aws s3 ls | grep "$PREFIX"