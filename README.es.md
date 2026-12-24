# 👨‍👩‍👧 ARA 4041 · Organizador · Reunión familiar

[![CI](https://github.com/allyxzs/ara4041/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4041/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4041/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4041/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4041/)

## Acerca de
Agente de celebración local-first y trilingüe para **Reunión familiar** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- 👨‍👩‍👧 Muro del árbol familiar
- 👨‍👩‍👧 Lista de comida compartida
- 👨‍👩‍👧 Fotos antiguas
- 👨‍👩‍👧 Foto grupal

## Captura
![ARA 4041 screenshot](docs/screenshot.png)

## Demostración
![ARA 4041 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas, sin rastreo y sin envío de invitaciones reales. Los nombres de invitados nunca salen del dispositivo. Es una herramienta educativa de planificación, no un servicio de reservas ni mensajería.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4041.cr` with specs in `spec/ara4041_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
