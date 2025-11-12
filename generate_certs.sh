#!/bin/bash
# Script to generate self-signed SSL certificates for Web Reverse Proxy

CERT_DIR="./ssl"
CERT_FILE="$CERT_DIR/nginx.crt"
KEY_FILE="$CERT_DIR/nginx.key"

# Create ssl directory if it doesn't exist
mkdir -p "$CERT_DIR"

echo "🔐 Generating self-signed SSL certificate for Web Reverse Proxy..."

# Generate self-signed certificate valid for 365 days
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout "$KEY_FILE" \
    -out "$CERT_FILE" \
    -subj "/C=CO/ST=Bogota/L=Bogota/O=Arquisoft/OU=Web/CN=localhost" \
    -addext "subjectAltName=DNS:localhost,DNS:web-reverse-proxy,IP:127.0.0.1"

# Set appropriate permissions
chmod 644 "$CERT_FILE"
chmod 600 "$KEY_FILE"

echo "✅ SSL certificates generated successfully!"
echo "   Certificate: $CERT_FILE"
echo "   Private Key: $KEY_FILE"
echo ""
echo "Note: These are self-signed certificates for development only."
echo "For production, use certificates from a trusted CA."
