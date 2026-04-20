# Image custom MongoDB pour un moteur de blog
# Init auto de blog_db avec validator JSON Schema au premier lancement
FROM mongo:7.0
COPY init/01-init-blog.js /docker-entrypoint-initdb.d/01-init-blog.js
EXPOSE 27017
USER mongodb
