#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"/..

APP_DIR="app"
KS_PATH="$APP_DIR/reels-demo-keystore.jks"
KEY_PROPS="../key.properties"

if [[ ! -f "$KS_PATH" ]]; then
  keytool -genkeypair -v -storetype PKCS12 -keystore "$KS_PATH"     -alias reelsKeyAlias -keyalg RSA -keysize 2048 -validity 3650     -storepass demopass -keypass demopass     -dname "CN=Demo,O=Reels,L=City,ST=State,C=ES"
fi

cat > "$KEY_PROPS" <<EOF
storePassword=demopass
keyPassword=demopass
keyAlias=reelsKeyAlias
storeFile=../app/reels-demo-keystore.jks
EOF

echo "key.properties creado en android/key.properties"
