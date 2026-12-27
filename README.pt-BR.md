# 👶 ARA 5484 · Curador · Primeiros Anos do Bebê

[![CI](https://github.com/allyxzs/ara5484/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5484/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5484/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5484/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5484/)

## Sobre
Agent local-first e trilíngue para **Primeiros Anos do Bebê** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 👶 Fundamentos de primeiros anos do bebê
- 👶 Plano semanal de primeiros anos do bebê
- 👶 Checklist de primeiros anos do bebê
- 👶 Notas de primeiros anos do bebê

## Print
![ARA 5484 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5484 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5484.cr` with specs in `spec/ara5484_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
