FROM nginx:1.25-alpine

# Copier les fichiers statiques
COPY index.html /usr/share/nginx/html/index.html

# Copier la configuration nginx personnalisée
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copier le script d'entrée qui génère env.js au démarrage
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

# Variable d'environnement pour l'URL du backend (surchargée via docker-compose)
ENV API_URL=http://localhost:3002

# Exposer le port 80
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
    CMD wget -qO- http://localhost/ || exit 1

# Utiliser notre script comme point d'entrée
ENTRYPOINT ["/docker-entrypoint.sh"]
