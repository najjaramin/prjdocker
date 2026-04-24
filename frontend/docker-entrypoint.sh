#!/bin/sh
# Génère le fichier env.js avec la vraie valeur de API_URL au démarrage
cat > /usr/share/nginx/html/env.js <<EOF
window.ENV = { API_URL: "${API_URL}" };
EOF
echo "✅ env.js généré : API_URL=${API_URL}"

# Lancer nginx
exec nginx -g "daemon off;"
echo "window.API_URL='http://backend:3002';" > /usr/share/nginx/html/env.js
