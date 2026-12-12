# La trastienda

Web estática hecha con [Hugo](https://gohugo.io/) y el tema [Broadsheet](https://github.com/parkscloud/hugo-broadsheet), migrada desde entrastienda.wordpress.com.

## Cómo añadir una entrada

Crea un archivo en `content/posts/`, por ejemplo `content/posts/mi-entrada.md`:

```markdown
---
title: "Título de la entrada"
date: 2026-12-12
categories: ["filosofia-y-letras"]
section: "Filosofía y letras"
summary: "Resumen corto que aparece en la portada."
---

Texto de la entrada en Markdown.
```

Al guardar el cambio en la rama `main`, GitHub Actions vuelve a generar y publicar la web en unos minutos.

Categorías disponibles: `filosofia-y-letras`, `tecnologia-y-ciencias`, `innovacion`, `otros`, `resenas-de-libros-y-autores`.
Para destacar una entrada en portada, añade `featured: true`.

## Imágenes

Las imágenes van en `static/wp-content/uploads/...` o en `static/images/`. Las de WordPress se copiaron automáticamente con `scripts/download-wordpress-assets.sh`.

## Ver la web en tu ordenador

```bash
git clone --recurse-submodules https://github.com/pablomonteagudo/latrastienda.git
cd latrastienda
hugo server
```
