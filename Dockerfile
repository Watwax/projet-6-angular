# Étape 1 : build de l'application Angular
# Angular 20 exige Node ^20.19, ^22.12 ou >=24
FROM node:22-alpine AS build
WORKDIR /app

# Copier d'abord les manifestes : npm ci reste en cache tant qu'ils ne changent pas
COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Étape 2 : Nginx sert uniquement les fichiers statiques
FROM nginx:1.27-alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
# Le builder "application" d'Angular place les fichiers dans le sous-dossier browser/
COPY --from=build /app/dist/olympic-games-starter/browser /app

EXPOSE 80
