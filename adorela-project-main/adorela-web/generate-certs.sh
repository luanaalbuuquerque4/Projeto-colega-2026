#!/bin/bash
# =================================================================
# Script de geração de certificados TLS self-signed para o Frontend
# =================================================================

set -e

CERT_DIR="./certs"
mkdir -p "$CERT_DIR"

echo "==> Gerando certificado self-signed para o Frontend (Nginx)..."

# Gera chave privada + certificado X.509 (válido por 365 dias)
# MSYS_NO_PATHCONV=1 evita que o Git Bash quebre o argumento -subj no Windows
MSYS_NO_PATHCONV=1 openssl req -x509 -newkey rsa:4096 -sha256 -days 365 -nodes \
  -keyout "${CERT_DIR}/front-key.pem" \
  -out    "${CERT_DIR}/front-cert.pem" \
  -subj   "//CN=sistema1.net/O=Adorela/C=BR" \
  -addext "subjectAltName=DNS:localhost,DNS:sistema1.net,DNS:sistema2.net,IP:127.0.0.1"

echo ""
echo "==> Certificados gerados com sucesso em: ${CERT_DIR}/"
echo ""
echo "Arquivos:"
ls -la "${CERT_DIR}/"
echo ""
echo "IMPORTANTE: Adicione 'certs/' ao .gitignore para não versionar os certificados!"
