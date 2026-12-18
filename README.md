# Sant Honorat · Maqueta 3D

Maqueta 3D interactiva de la reforma (Three.js). Es pot passejar en primera persona, veure-la per plantes, moure mobles i veure la llum en tres moments del dia (Matí, Migdia, Tarda i Nit amb els llums encesos), precalculada amb Blender Cycles (`site/lightmaps/`).

- Web estàtica, sense cap dependència externa: les llibreries són a `site/vendor/` (three 0.160.0).
- `site/` és el que es publica. Cada push a `main` el desplega a GitHub Pages (`.github/workflows/deploy.yml`).
- La pàgina porta `noindex` i `robots.txt`, perquè els cercadors no la indexin. Tot i així, qui tingui l'enllaç la pot obrir.

## Publicar (primera vegada)

```bash
cd maqueta-web
git init -b main && git add -A && git commit -m "Maqueta 3D Sant Honorat"
gh repo create escapa12/maqueta-sant-honorat --public --source . --remote origin
gh api -X POST repos/escapa12/maqueta-sant-honorat/pages -f build_type=workflow
git push -u origin main
```

URL: https://escapa12.github.io/maqueta-sant-honorat/

## Actualitzar

Baixa el `maqueta-web.zip` nou a Descàrregues i, des de la carpeta del repositori:

```bash
./publicar.sh
```

## Provar en local

```bash
python3 -m http.server 8000 --directory site
# http://localhost:8000
```
