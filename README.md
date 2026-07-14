# Database MySQL — Farmácia

Modelagem de banco de dados relacional em MySQL, desenvolvida durante aula do curso Técnico em Desenvolvimento de Sistemas (SENAC-RS). O exercício usa o contexto de uma farmácia para praticar os três tipos de cardinalidade entre tabelas: **1:1**, **1:N** e **N:N**.

## 🗄️ Estrutura do banco

| Tabela | Descrição | Relacionamento |
|---|---|---|
| `remedios` | Cadastro de medicamentos (nome, marca, preço, se é genérico, validade) | — |
| `bula` | Informações detalhadas de cada remédio (dados armazenados em `BLOB`) | **1:1** com `remedios` — cada remédio tem exatamente uma bula |
| `clientes` | Cadastro de clientes (nome, CPF) | — |
| `vendas` | Registro de vendas realizadas | **1:N** com `clientes` — um cliente pode ter várias vendas |

## 🎯 Objetivo do exercício

Praticar a modelagem dos três tipos de cardinalidade:
- **1:1** — `remedios` ↔ `bula`: cada remédio possui uma única bula associada
- **1:N** — `clientes` ↔ `vendas`: um cliente pode realizar múltiplas vendas
- **N:N** — `remedios` ↔ `vendas`: um remédio pode aparecer em várias vendas, e uma venda pode conter vários remédios *(relacionamento conceitual — a tabela associativa que materializa essa relação, ex: `vendas_remedios`, ainda não foi implementada no script)*

## 📁 Arquivo

- `REMEDIOSUC3.sql` — script com a criação das tabelas e exemplos de operações (INSERT, DELETE, reset de AUTO_INCREMENT)

## 💡 Aprendizados

Este exercício foi útil para entender na prática como cada tipo de cardinalidade se traduz em estrutura de tabelas e chaves estrangeiras — uma base importante para modelagens mais complexas, como as usadas em projetos posteriores (ex: [GCPA](https://github.com/oliveirana11/GCPA)).

---

*Exercício desenvolvido durante o curso Técnico em Desenvolvimento de Sistemas — SENAC-RS.*
