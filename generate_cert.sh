#!/bin/bash

# --- Auto-Detection ---
# Detects the Fully Qualified Domain Name
DETECTED_FQDN=$(hostname -f)

# Detects the primary IP address (the first one listed)
DETECTED_IP=$(hostname -I | awk '{print $1}')

# Fallback/Manual Configuration
# If detection fails, it defaults to these or asks for input
FQDN=${DETECTED_FQDN:-"truenas.local"}
IP=${DETECTED_IP:-"127.0.0.1"}
CERT_NAME="truenas_cert"

echo "-----------------------------------------------"
echo "TrueNAS Certificate Generator"
echo "-----------------------------------------------"
echo "Detected FQDN: $FQDN"
echo "Detected IP:   $IP"
echo "-----------------------------------------------"

# Create the OpenSSL configuration
cat > openssl.conf <<EOF
[req]
distinguished_name = req_distinguished_name
x509_extensions = v3_req
prompt = no

[req_distinguished_name]
C = US
ST = State
L = City
O = TrueNAS-Internal
CN = $FQDN

[v3_req]
# Includes digitalSignature to fix Chrome's ERR_SSL_KEY_USAGE_INCOMPATIBLE
keyUsage = critical, digitalSignature, keyEncipherment
extendedKeyUsage = serverAuth
subjectAltName = @alt_names

[alt_names]
DNS.1 = $FQDN
IP.1 = $IP
EOF

echo "Generating private key and certificate..."
openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
  -keyout ${CERT_NAME}.key \
  -out ${CERT_NAME}.crt \
  -config openssl.conf -extensions v3_req

# Cleanup
rm openssl.conf

echo "Success!"
echo "Files created: ${CERT_NAME}.crt and ${CERT_NAME}.key"
