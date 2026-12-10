# Trabalho Final — Implementação de Banco de Dados

Trabalho extensionista desenvolvido na Universidade Franciscana (UFN), com o objetivo de analisar e implementar melhorias no banco de dados do Museu Treze de Maio, utilizando os conhecimentos adquiridos durante a disciplina.

## Melhorias implementadas

| Melhoria | Recurso SQL | Objetivo |
| --- | --- | --- |
| Impede duplicidade | `UNIQUE` | Impedir relacionamentos duplicados entre itens, assuntos e colaboradores. |
| Registra alteração de status | `TRIGGER` | Registrar automaticamente o histórico das mudanças de status do acervo. |
| Simplifica consultas ao acervo | `VIEW` | Consolidar informações sobre itens, editoras e exemplares em uma consulta reutilizável. |

## Organização do projeto

```text
Trabalho_Final_Implementacao_Banco_de_Dados/
├── Apresentacao/       # Slides do pitch técnico
├── Banco Original/     # Scripts de criação e população
├── Docs/               # Resumo expandido — XXX SEPE 2026
├── Evidencias/         # Prints dos testes antes e depois
├── Melhorias no banco/ # Scripts SQL das três melhorias
└── README.md
```

## Tecnologias utilizadas

- MySQL 8
- MySQL Workbench
- SQL

## Como executar

1. Execute o arquivo `criar_banco.sql`.
2. Obtenha o arquivo original `dados_museu.json`, habilite o `LOCAL INFILE` e ajuste o caminho do JSON no arquivo `popular_banco.sql`.
3. Execute o script de população no banco vazio.
4. Selecione o banco de dados:

```sql
USE museutrezemaio2;
```

5. Execute os scripts da pasta `Melhorias no banco`, na seguinte ordem:
   - `Impede duplicidade.sql`
   - `Registra alteração de status.sql`
   - `Simplifica consultas acervo.sql`

6. Realize os testes presentes nos scripts para validar o funcionamento das melhorias.

Os testes devem ser realizados em uma cópia local do banco de dados, respeitando a ordem dos blocos anteriores e posteriores às implementações.

## Resultados

As melhorias desenvolvidas contribuem para:

- Maior integridade dos dados;
- Prevenção de relacionamentos duplicados;
- Rastreabilidade das alterações de status;
- Simplificação e reutilização de consultas SQL;
- Maior confiabilidade das informações do acervo.

## Acadêmicos

- Wilson Dias Debus
- Henrique Flores Hiemer

## Informações acadêmicas

**Instituição:** Universidade Franciscana — UFN  
**Curso:** Ciência da Computação  
**Disciplina:** Implementação de Banco de Dados  
**Professor:** Herysson Rodrigues Figueiredo  
**Ano:** 2026