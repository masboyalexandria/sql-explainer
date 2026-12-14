# SQL Explainer: What Does This Query Actually Return?

![logo](logo.png)

You inherited a 40-line query and nobody can say what it returns. SQL Explainer breaks it down clause by clause in plain language, flags 13 anti-patterns from SELECT * to NOT IN NULL traps, and scores it /100 — deterministically, no database needed.

This repository is a **showcase**: it shows real output from real runs. The full skill (script + instructions) is available on Agensi.

## Real proof (real subjects, measured)

Proof — real data, real execution, deterministic flags. We built a
SQLite database from token-radar board data (177 protocols, 570
protocol–chain rows, 30 categories), wrote three reporting queries a
person would actually ask of it, and executed them for real. Q1, a
clean category-totals query (GROUP BY, HAVING, LIMIT 10), returned 10
rows and scored 100/100 with zero flags. Q2, written the way a hurried
dev writes it — `SELECT * … WHERE LOWER(name) LIKE '%swap%' AND tvl_usd
> '5000000'` — returned its 3 rows and scored 51/100: the explainer
flagged the function-wrapped column, the leading-wildcard LIKE, the
quoted number, the SELECT *, and the missing LIMIT, each with a fix.
Q3's `NOT IN` subquery returned 10 rows and scored 79/100, flagged for
the NULL trap that empties results the day the subquery yields a NULL.
Every number above comes from the shipped evidence JSON, not from a
model's impression of the query. Prompt-style explainers invent example
queries; this one runs a script on yours.

## Sample scored queries

Real sample output, no paid source in this repo:

- [The three queries](sample-output/radar-queries.sql) — Q1 clean (100/100), Q2 hurried `SELECT *` (51/100), Q3 `NOT IN` NULL trap (79/100)
- [Explainer output](sample-output/radar-explainer-output.txt) — clause-by-clause breakdown, flags and fixes
- [Evidence JSON](sample-output/radar-explainer-evidence.json) — the machine-readable scores behind the numbers above

## Get the full skill

**→ [Mas Boy's creator profile on Agensi](https://www.agensi.io/r/MASBOY?to=/creators/masboyalexandria)** — $9.99; the direct listing link replaces this line the moment it goes live.

## Pair it with

Code Review Pro reviews the code; SQL Explainer reviews the query
inside it; Test Generator Pro proves the behavior. Run all three before
merge: the diff gets reviewed, the SQL gets explained and scored, and
the tests prove the change catches bugs.

---

Disclosure: links to Agensi on this page are affiliate links — if you sign up through them, Mas Boy may earn a commission at no extra cost to you.
