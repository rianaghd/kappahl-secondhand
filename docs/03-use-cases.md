# 03 – Use cases

"H" = svar till Hager, "R" = svar på mina frågor (se [02-kundfragor](02-kundfragor.md)). Alla use cases förutsätter att användaren är inloggad med eget konto (R8).

## Use case-diagram

```mermaid
flowchart LR
    BP(["👤 Butikspersonal"])
    SA(["👤 Samordnare"])
    AD(["👤 Admin"])

    subgraph System["Second hand-verktyget"]
        UC1(("UC-1 Registrera inlämning"))
        UC2(("UC-2 Markera plagg som sålt"))
        UC3(("UC-3 Skicka plagg till återvinning"))
        UC4(("UC-4 Ändra prisregler"))
        UC5(("UC-5 Följa upp butikerna"))
        UC6(("UC-6 Hantera användare"))
    end

    BP --- UC1
    BP --- UC2
    BP --- UC3
    SA --- UC4
    SA --- UC5
    AD --- UC6
```

---

## UC-1: Registrera inlämning
| | |
|---|---|
| **Aktör** | Butikspersonal |
| **Förvillkor** | Personalen är kopplad till en butik. Det finns kategorier med grundpris. |
| **Eftervillkor** | Plaggen är sparade som "till salu" med ett nummer var. Inga kunduppgifter sparas (R1). |
| **Stories** | US-1.1, US-1.2, US-1.3, US-1.4 |

**Huvudflöde**
1. Personalen startar en ny inlämning.
2. Personalen väljer märke, kategori, storlek och skick (A, B, C).
3. Systemet visar prisförslaget: grundpris × skickfaktor (H5).
4. Steg 2–3 upprepas för varje plagg i påsen (H2).
5. Personalen sparar, och systemet visar ett nummer per plagg för prislappen (H3).

**Alternativa flöden**
- 3a. Personalen ändrar priset inom ±20 % och skriver en motivering (H5).

**Felflöden**
- 2a. Plagget är inte Kappahl eller Newbie, eller sämre än C. Det nekas och registreras inte (H4, H7).
- 3b. Priset är utanför ±20 % eller saknar motivering. Systemet sparar inte (R5).

---

## UC-2: Markera plagg som sålt
| | |
|---|---|
| **Aktör** | Butikspersonal |
| **Förvillkor** | Plagget finns i egen butik och är till salu. |
| **Eftervillkor** | Plagget är sålt. Vem och när sparas (H8). |
| **Stories** | US-2.1, US-2.2, US-2.3 |

**Huvudflöde**
1. Personalen söker på numret från prislappen (R2).
2. Systemet visar plagget.
3. Personalen markerar det som sålt.

**Alternativa flöden**
- 1a. Prislappen saknas. Personalen söker på märke, storlek och kategori (H3).
- 3a. Fel plagg markerades. Samma dag kan försäljningen ångras (R6).

**Felflöden**
- 2a. Numret finns inte i butiken. Systemet visar "Hittades inte".
- 3b. Försäljningen försöker ångras en senare dag. Systemet nekar (R6).

---

## UC-3: Skicka plagg till återvinning
| | |
|---|---|
| **Aktör** | Butikspersonal |
| **Förvillkor** | Det finns plagg som registrerades för minst 60 dagar sedan och inte är sålda. |
| **Eftervillkor** | Plaggen är återvunna och räknas som osålda (R10). |
| **Stories** | US-2.4 |

**Huvudflöde**
1. Personalen öppnar listan "Att återvinna".
2. Systemet visar plagg som hängt i 60 dagar, räknat från registreringen (R10).
3. Personalen bekräftar de plagg som skickats (R3).

**Alternativa flöden**
- 3a. Ett plagg hittas inte på hängaren. Det bekräftas inte och ligger kvar i listan.

**Felflöden**
- 3b. Plagget har hunnit säljas. Systemet nekar återvinning.

---

## UC-4: Ändra prisregler
| | |
|---|---|
| **Aktör** | Samordnare |
| **Förvillkor** | Samordnaren är inloggad. |
| **Eftervillkor** | Den nya regeln gäller bara nya plagg, i alla butiker (H6). |
| **Stories** | US-3.1, US-3.2 |

**Huvudflöde**
1. Samordnaren öppnar prisreglerna.
2. Samordnaren ändrar grundpriset för en kategori.
3. Systemet sparar.

**Alternativa flöden**
- 2a. Samordnaren lägger till en ny kategori (R4).

**Felflöden**
- 2b. Grundpriset är 0 eller lägre. Systemet sparar inte.

---

## UC-5: Följa upp butikerna
| | |
|---|---|
| **Aktör** | Samordnare |
| **Förvillkor** | Samordnaren är inloggad. |
| **Eftervillkor** | Inget ändras, samordnaren har bara läsrätt (R7). |
| **Stories** | US-3.3, US-3.4 |

**Huvudflöde**
1. Samordnaren öppnar översikten.
2. Systemet visar per butik: antal inlämnade, andel sålda inom 30 dagar och snittid på hängaren (H9).
3. Samordnaren väljer en butik och ser dess prisjusteringar med motivering (R5).

**Alternativa flöden**
- 2a. Samordnaren väljer en annan tidsperiod.

**Felflöden**
- 2b. Butiken har inga plagg. Systemet visar "Ingen data" i stället för 0 %.

---

## UC-6: Hantera användare
| | |
|---|---|
| **Aktör** | Admin |
| **Förvillkor** | Admin är inloggad. |
| **Eftervillkor** | Användaren är sparad, eller inaktiverad med plaggen kvar (H1). |
| **Stories** | US-4.2, US-4.3 |

**Huvudflöde**
1. Admin öppnar användarlistan.
2. Admin skapar en användare med e-post, roll och butik.
3. Systemet sparar.

**Alternativa flöden**
- 2a. En anställd har slutat. Admin inaktiverar kontot (H1).

**Felflöden**
- 2b. E-posten finns redan, eller butikspersonal saknar butik. Systemet sparar inte (R8).
