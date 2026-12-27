# Planejador de Pixel Art em Jogos · ARA 5175

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5175/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5175/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Planejador de Pixel Art em Jogos logo">

**Planejador local de pixel art em jogos com metas, tarefas, prazos e lembretes no aparelho.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Planejador local de pixel art em jogos com metas, tarefas, prazos e lembretes no aparelho. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Prazo vira número semanal: fases ou sessões restantes divididas pelas semanas de jogo. Ajuste o ritmo, nunca o descanso de mãos, olhos e costas.
- Pixel art é disciplina em 16 por 16: paleta limitada, silhueta legível e cada pixel colocado como se pagasse aluguel.
- Progresso é informação, não pressão: uma semana de jogo mais lenta é dado para o plano, e o descanso de mãos, olhos e costas vem antes da pressa para o prazo.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seus saves, notas, referências ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:51750> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Sprites de pixel art planejadas** = `30.0`
- **Já feito** = `7.5`
- **Feito por semana** = `1.0`
- **Semanas do plano** = `6.0`

Saídas:

- **Falta fazer**: `22.5`
- **Necessário por semana**: `3.75`
- **Projeção no prazo**: `13.5`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara5175 demo
Pixel Art in Games Planner
{"agent": "ara5175", "name": "Pixel Art in Games Planner", "inputs": [30.0, 7.5, 1.0, 6.0], "result": [22.5, 3.75, 13.5, 25.0]}
$ ./bin/ara5175 calculate 30.0 7.5 1.0 6.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara5175","port":51750}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Suas páginas, cenas e notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho. Sem apostas e sem dinheiro real: registros, rankings e recordes pessoais são só notas de jogo. Conteúdo de jogos protegidos só como referência breve; jogue e compartilhe só o que é seu ou licenciado para você. Pixel art é disciplina em 16 por 16: paleta limitada, silhueta legível e cada pixel colocado como se pagasse aluguel.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (51xx · Videogames, Mundos Digitais & Play).
