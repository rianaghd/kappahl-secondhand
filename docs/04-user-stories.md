# 04 – User stories

Varje story kan spåras till ett use case ([03](03-use-cases.md)), en vy i prototypen ([05](05-design/README.md)) och en issue. "H" = svar till Hager, "R" = svar på mina frågor.

**Vyer:** V1 Inloggning · V2 Ny inlämning · V3 Butikens plagg · V4 Att återvinna · V5 Prisregler · V6 Översikt per butik · V7 Användare

---

## Epic 1: Inlämning och prissättning (#1)

### US-1.1: Prisförslag
**Som** butikspersonal **vill jag** få ett prisförslag när jag valt kategori och skick **så att** jag kan prissätta ett plagg på under en minut (H2).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-1 | V2 | #5 |

- [ ] **Givet** grundpris 300 kr **när** jag väljer skick B **så** visas 210 kr.
- [ ] **Givet** att ett fält saknas **när** jag sparar **så** sparas plagget inte.

### US-1.2: Flera plagg per inlämning
**Som** butikspersonal **vill jag** registrera alla plagg i en påse på samma inlämning **så att** jag inte börjar om för varje plagg (H2).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-1 | V2 | #6 |

- [ ] **Givet** en påbörjad inlämning **när** jag lägger till ett plagg **så** kan jag direkt lägga till nästa.
- [ ] **Givet** en sparad inlämning **när** jag tittar på den **så** finns inga kunduppgifter (R1).

### US-1.3: Justera priset
**Som** butikspersonal **vill jag** ändra prisförslaget med upp till ±20 % och skriva varför **så att** priset passar plagget (H5).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-1 | V2 | #7 |

- [ ] **Givet** förslaget 210 kr **när** jag anger 240 kr med motivering **så** sparas båda priserna.
- [ ] **Givet** förslaget 210 kr **när** jag anger 260 kr eller ingen motivering **så** sparas det inte.

### US-1.4: Nummer till prislappen
**Som** butikspersonal **vill jag** att varje plagg får ett unikt nummer **så att** jag kan skriva det på prislappen (H3).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-1 | V2 | #8 |

- [ ] **Givet** en sparad inlämning **när** den är klar **så** visas ett nummer per plagg.
- [ ] **Givet** plagg i olika butiker **när** de registreras **så** får de aldrig samma nummer.

---

## Epic 2: Plaggen i butiken (#2)

### US-2.1: Söka plagg
**Som** butikspersonal **vill jag** söka på numret från prislappen **så att** jag hittar rätt plagg snabbt (R2).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-2 | V3 | #9 |

- [ ] **Givet** ett plagg i min butik **när** jag söker på numret **så** visas plagget.
- [ ] **Givet** att lappen saknas **när** jag söker på märke, storlek och kategori **så** visas matchande plagg (H3).
- [ ] **Givet** ett nummer i en annan butik **när** jag söker **så** visas "Hittades inte" (H8).

### US-2.2: Markera sålt
**Som** butikspersonal **vill jag** markera ett plagg som sålt **så att** statistiken stämmer (R2).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-2 | V3 | #10 |

- [ ] **Givet** ett plagg till salu **när** jag markerar det sålt **så** sparas datum och mitt namn (H8).
- [ ] **Givet** ett sålt plagg **när** någon försöker ändra priset **så** nekas det (H8, R6).

### US-2.3: Ångra försäljning
**Som** butikspersonal **vill jag** ångra en försäljning jag markerat av misstag **så att** fel plagg inte försvinner (R6).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Should | UC-2 | V3 | #11 |

- [ ] **Givet** ett plagg sålt i dag **när** jag ångrar **så** blir det till salu igen.
- [ ] **Givet** ett plagg sålt i går **när** jag ångrar **så** nekas det.

### US-2.4: Återvinning efter 60 dagar
**Som** butikspersonal **vill jag** se plagg som hängt i 60 dagar och bekräfta återvinning **så att** hängaren får plats för nya plagg (R3).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-3 | V4 | #12 |

- [ ] **Givet** ett osålt plagg registrerat för 60 dagar sedan **när** jag öppnar listan **så** visas det (R10).
- [ ] **Givet** ett plagg i listan **när** jag bekräftar **så** räknas det som osålt i statistiken (R10).
- [ ] **Givet** att 60 dagar gått **när** ingen bekräftat **så** ändras inget automatiskt (R3).

---

## Epic 3: Prisregler och uppföljning (#3)

### US-3.1: Ändra grundpris
**Som** samordnare **vill jag** ändra grundpriset för en kategori **så att** alla butiker prissätter lika (R4).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-4 | V5 | #13 |

- [ ] **Givet** grundpris 300 kr **när** jag ändrar till 350 kr **så** får nya plagg förslag från 350 kr.
- [ ] **Givet** ett redan registrerat plagg **när** grundpriset ändras **så** behåller det sitt pris (H6).

### US-3.2: Ny kategori
**Som** samordnare **vill jag** lägga till kategorier **så att** sortimentet kan växa (R4).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Should | UC-4 | V5 | #14 |

- [ ] **Givet** namn och grundpris **när** jag sparar **så** kan personalen välja kategorin.
- [ ] **Givet** en kategori som redan finns **när** jag sparar **så** nekas det.

### US-3.3: Statistik per butik
**Som** samordnare **vill jag** se antal inlämnade, andel sålda inom 30 dagar och snittid på hängaren per butik **så att** jag vet om vi når målet 50 % (H9).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-5 | V6 | #15 |

- [ ] **Givet** 10 plagg äldre än 30 dagar, varav 6 sålda inom 30 dagar **när** jag öppnar översikten **så** visas 60 %.
- [ ] **Givet** en butik utan plagg **när** jag öppnar översikten **så** visas "Ingen data".

### US-3.4: Se prisjusteringar
**Som** samordnare **vill jag** se alla prisjusteringar med motivering per butik **så att** jag ser om någon butik avviker (R5).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Should | UC-5 | V6 | #16 |

- [ ] **Givet** en justering **när** jag väljer butiken **så** visas förslag, slutpris, motivering, vem och när.

---

## Epic 4: Konton och behörighet (#4)

### US-4.1: Logga in
**Som** användare **vill jag** logga in med eget konto **så att** det syns vem som gjort vad, även vid delad dator (R8).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | Alla | V1 | #17 |

- [ ] **Givet** rätt e-post och lösenord **när** jag loggar in **så** kommer jag till min rolls startsida.
- [ ] **Givet** fel lösenord **när** jag loggar in **så** nekas det.

### US-4.2: Skapa användare
**Som** admin **vill jag** skapa användare med roll och butik **så att** varje anställd bara ser det de ska (R8).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Must | UC-6 | V7 | #18 |

- [ ] **Givet** e-post, rollen butikspersonal och en butik **när** jag sparar **så** kan användaren logga in.
- [ ] **Givet** butikspersonal utan butik **när** jag sparar **så** nekas det.

### US-4.3: Inaktivera konto
**Som** admin **vill jag** inaktivera konton för personer som slutat **så att** de inte kan logga in men plaggen finns kvar (H1).

| Prioritet | Use case | Vy | Issue |
|---|---|---|---|
| Should | UC-6 | V7 | #19 |

- [ ] **Givet** ett inaktiverat konto **när** personen loggar in **så** nekas det.
- [ ] **Givet** ett inaktiverat konto **när** någon öppnar personens plagg **så** finns de kvar.

---

# Missbruksberättelser

Kim säger att två saker absolut inte får hända: att någon ser eller ändrar en annan butiks plagg, och att priset på ett sålt plagg ändras (H8).

## MB-1: Se en annan butiks plagg (#20)
**Som** butikspersonal **försöker jag** öppna ett plagg i en annan butik genom att ändra id:t i adressen **för att** se eller ändra deras plagg (H8).

- [ ] **Givet** att jag hör till butik 1 **när** jag anropar `GET /api/items/{id}` för ett plagg i butik 2 **så** svarar API:et med 404.
- [ ] **Givet** samma sak **när** jag anropar `POST /api/items/{id}/sell` **så** svarar API:et med 404 och inget ändras.

## MB-2: Ändra ett sålt plagg (#21)
**Som** butikspersonal **försöker jag** ändra priset på ett sålt plagg **för att** ändra butikens siffror i efterhand (H8, R6).

- [ ] **Givet** ett sålt plagg **när** jag anropar `PATCH /api/items/{id}/price` **så** svarar API:et med 409.
- [ ] **Givet** ett plagg sålt i går **när** jag anropar `POST /api/items/{id}/undo-sell` **så** svarar API:et med 409.

## MB-3: Pris utanför reglerna (#22)
**Som** butikspersonal **försöker jag** sätta ett mycket lågt pris direkt mot API:et **för att** ge en vän ett billigt plagg (H5, R5).

- [ ] **Givet** förslaget 210 kr **när** jag skickar 100 kr **så** svarar API:et med 400 och inget sparas.
- [ ] **Givet** ett ändrat pris **när** motivering saknas **så** svarar API:et med 400.

## MB-4: Fel roll (#23)
**Som** inloggad användare **försöker jag** anropa en annan rolls funktioner **för att** få mer åtkomst än jag ska (R4, R7).

- [ ] **Givet** att jag är butikspersonal **när** jag anropar `PUT /api/categories/{id}` **så** svarar API:et med 403.
- [ ] **Givet** att jag är admin **när** jag anropar `GET /api/stats/stores` **så** svarar API:et med 403.

---

## MoSCoW-översikt
| Must | Should | Could | Won't (inte i första versionen) |
|---|---|---|---|
| US-1.1 Prisförslag | US-2.3 Ångra försäljning | Rätta skick, kategori, storlek (R6) | Nekade plagg med orsak (R9) |
| US-1.2 Flera plagg | US-3.2 Ny kategori | Rabattkod som tack (R1) | Gå utanför ±20 % (R5) |
| US-1.3 Justera pris | US-3.4 Prisjusteringar | Streckkod (H3) | Kassakoppling, webbshop, betalningar (H10) |
| US-1.4 Nummer | US-4.3 Inaktivera konto | Bild på plagget (H4) | Säsongspriser (H5) |
| US-2.1 Söka | | | Olika regler per butik eller land (H6) |
| US-2.2 Markera sålt | | | |
| US-2.4 Återvinning | | | |
| US-3.1 Grundpris | | | |
| US-3.3 Statistik | | | |
| US-4.1 Logga in | | | |
| US-4.2 Skapa användare | | | |
| MB-1 till MB-4 | | | |

### Varför Must räcker
Kims problem är att varje butik gör på sitt eget sätt och att huvudkontoret inte ser vad som händer. Must-stories löser just det: samma prisregel i alla butiker (US-1.1, US-3.1), plaggen går att följa från inlämning till såld eller återvunnen (US-1.4, US-2.1, US-2.2, US-2.4) och samordnaren ser siffrorna per butik (US-3.3). Det täcker Kims tre viktigaste saker (H10).

Must är 11 stories och 4 missbruksberättelser, med storlek S till L. Ingen story är XL, och missbruksberättelserna är regler i API:et som testas tillsammans med sina stories. Det ska gå att bygga på vecka 50. Should och Could tas bara med om det finns tid över.
