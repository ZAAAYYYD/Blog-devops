# blog-mongo

Image Docker custom MongoDB qui initialise automatiquement une base `blog_db` avec une collection `posts` validee par JSON Schema. User non-root, tag fige, credentials via env-file.

## Prerequis

- Docker installe
- Fichier `.env` cree a partir de `.env.example`

## Build

```bash
docker build -t <zaaayyyd>/blog-mongo:1.0.0 .
```

## Run

```bash
cp .env.example .env
# editer .env avec tes credentials
docker run -d --name blog-mongo --env-file .env -p 27017:27017 <zaaayyyd>/blog-mongo:1.0.0
```

## Verification

```bash
chmod +x check-status.sh
./check-status.sh
```

## Tester le JSON Schema validator (doit echouer)

```bash
docker exec blog-mongo mongosh \
  -u admin -p changeme --authenticationDatabase admin \
  --eval 'db.getSiblingDB("blog_db").posts.insertOne({ titre: 12345, auteur: "Zayd", vues: NumberInt(10) })'
```

Resultat attendu : `Document failed validation`.

## Publication Docker Hub

```bash
docker login
docker push <zaaayyyd>/blog-mongo:1.0.0
```

## Liens

- Docker Hub : https://hub.docker.com/r/zaaayyyd/blog-mongo
- Image : `zaaayyyd/blog-mongo:1.0.0`
