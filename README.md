# Workshop 1: Praktická práce s ChatGPT / Copilotem (OrderFlow)

Vstupní podklady pro praktický workshop kurzu **AIIT**. Pracujeme s fiktivním interním objednávkovým modulem **OrderFlow** výrobní společnosti (PostgreSQL 16 + Python).

> **Pravidlo bezpečnosti:** V rámci workshopu nikdy nevkládejte do AI reálná firemní data, hesla ani produkční řetězce připojení. Pracujte výhradně s těmito fiktivními soubory.

## Přehled souborů v repozitáři

| Soubor | Použití ve workshopu | Popis |
| :--- | :--- | :--- |
| `sync_orders.py` | Scénář 1, Bonus A | Původní nedokumentovaný Python skript pro noční import objednávek z CSV (obsahuje záměrné provozní a logické chyby). |
| `orders_sample.csv` | Scénář 1 | Ukázkový vstupní CSV soubor (UTF-8, oddělovač `;`) včetně hraničních případů (nízká částka, stav `CANCELLED`, duplicitní `order_id`). |
| `schema.sql` | Scénář 2, Scénář 3 | DDL schéma databáze OrderFlow pro PostgreSQL 16 (tabulky `suppliers` a `orders`). |
| `legacy_report.sql` | Scénář 2 | Pomalý a chybný historický SQL dotaz určený k diagnostice a přepisu. |
| `seed_suppliers.sql` | Volitelně (lokální test) | Ukázkoví dodavatelé (včetně neaktivního dodavatele a dvou firem se shodným názvem) pro případné spuštění v lokálním PostgreSQL. |

---

## Přehled úkolů

### Scénář 1: Technická dokumentace (`sync_orders.py`, `orders_sample.csv`)
1. Vytvořte provozní runbook v Markdownu pro IT správce (účel, vstupy, proměnné prostředí, byznys pravidla, řešení chyb). Neznámé provozní údaje označte jako `[DOPLNIT SPRAVCEM]`.
2. Přidejte k funkci `sync_orders` přehledný docstring (Google style) a typové anotace.
3. Nechte AI odhalit alespoň 3 rizika či chyby v kódu (spojení, výjimky, duplicity, výkon).

### Scénář 2: Tvorba a optimalizace SQL query (`schema.sql`, `legacy_report.sql`)
1. **Diagnostika:** Nechte AI najít všechny chyby ve starém dotazu v `legacy_report.sql` (syntaxe, logika, výkon).
2. **Nový dotaz:** Napište čistý PostgreSQL 16 dotaz (s CTE) pro **Top 5 aktivních dodavatelů v roce 2026** podle objemu dokončených objednávek (`COMPLETED`) včetně počtu objednávek a průměrné hodnoty objednávky.
3. **Výkon:** Nechte navrhnout vhodný index nad tabulkou `orders`.

### Scénář 3: Návrh datového modelu (`schema.sql`)
Rozšiřte databázi OrderFlow o evidenci reklamací dodavatelů:
- Jedna objednávka může mít 0 až N reklamací.
- Stavy reklamace: `NEW`, `IN_REVIEW`, `RESOLVED`, `REJECTED` + přiřazený řešitel.
- Historie komentářů a odkazy na přílohy v Azure Blob Storage (pouze URI, nikoli binární data v DB).
- Sledování finančního dopadu (požadovaná vs. uznaná náhrada) a dodržení SLA (14 dní).

Postup: nejprve si nechte položit 5 upřesňujících otázek, poté vygenerujte PostgreSQL DDL, Mermaid `erDiagram` a spusťte kritickou revizi v roli DBA oponenta.

### Scénář 4: Návrh manažerské prezentace
Využijte výstupy ze scénářů 1–3 a připravte osnovu 5slajdové prezentace pro CFO a vedoucího nákupu (bez technického žargonu, bez vymyšlených finančních úspor – chybějící rozpočtová čísla označte jako `[DOPLNIT]`).

### Bonusové výzvy
- **Bonus A:** Vygenerujte 10 syntetických `SQL INSERT` řádků pro tabulku `claims` (včetně prošlého SLA a nulové uznané částky) a 3 unit testy v `pytest` pro opravenou funkci `sync_orders`.
- **Bonus B:** Převeďte svůj SQL prompt ze Scénáře 2 na znovupoužitelnou týmovou šablonu (Custom GPT / Copilot instrukce) a otestujte, že odmítne generovat `DELETE` nebo `DROP TABLE`.
