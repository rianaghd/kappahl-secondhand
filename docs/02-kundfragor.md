# 02 – Kundfrågor

## Mina frågor (ställda 8 dec, besvarade 12 dec)

| # | Min fråga | Kundens svar | Vad det ändrade i lösningen |
|---|---|---|---|
| 1 | Får kunden som lämnar in plagg något tillbaka, till exempel en rabattkod, och ska kundens namn eller kontaktuppgifter sparas i systemet? | Rabattkod som tack, bara text, "bra att ha". Spara inga namn eller kontaktuppgifter om kunden. | Ingen kundtabell i databasen. Rabattkoden blev ett textfält på inlämningen och hamnade som Could. |
| 2 | Hur och av vem markeras ett plagg som sålt, när det inte finns någon koppling till kassan? | Personalen markerar sålt i appen och söker på plaggets nummer från prislappen. | Sökning på nummer och "markera sålt" blev Must (US-2.1, US-2.2). Fältet `SoldAt` behövs för statistiken. |
| 3 | Ska plagg som hängt i 60 dagar flyttas till återvinning automatiskt, eller ska personalen få en lista och bekräfta det själva? | Inget flyttas automatiskt. Personalen får en lista med plagg som hängt i 60 dagar och bekräftar återvinning. | Inget schemalagt jobb behövs. I stället en lista och en knapp för att bekräfta (US-2.4) och statusen `Recycled`. |
| 4 | Vilka kategorier ska finnas från början, och är det samordnaren eller admin som lägger till kategorier och ändrar grundpriserna? | Överdelar, Byxor, Klänningar och kjolar, Ytterplagg, Barnplagg (Newbie). Samordnaren lägger till kategorier och ändrar grundpriser. Admin hanterar bara butiker och användare. | Startkategorierna läggs in som seed-data. Prisregler hör till samordnaren i behörighetsmatrisen, admin har ingen åtkomst dit (MB-4). |
| 5 | Ska samordnaren kunna se alla prisjusteringar och motiveringar, och ska en butik kunna få godkänt att gå utanför ±20 %? | Ja, samordnaren ser alla justeringar med motivering per butik. Ingen går utanför ±20 % i första versionen. | Ny story US-3.4 och en endpoint för prisjusteringar. ±20 % är en hård gräns som API:et kontrollerar, inget godkännandeflöde (MB-3). |
| 6 | Om personalen registrerar fel skick, kategori eller storlek, eller markerar fel plagg som sålt, får de rätta det själva? | Ja, så länge plagget inte är sålt. Såld av misstag kan ångras samma dag. Allt sparas med vem och när. Priset på ett sålt plagg ändras aldrig. | Ångra samma dag blev US-2.3. Sålda plagg är låsta och ger 409 (MB-2). `AUDIT_LOG` sparar alla ändringar. Rätta i efterhand blev Could. |
| 7 | Ska samordnaren se enskilda plagg eller bara statistik, och ska admin kunna se plagg och statistik alls? | Samordnaren ser statistik och enskilda plagg i alla butiker men ändrar dem inte. Admin ser varken plagg eller statistik. | Samordnaren har bara läsrätt på plagg. Admin får 403 på plagg och statistik (MB-4). |
| 8 | Har varje anställd ett eget konto även om butiken delar dator, och kan en anställd jobba i flera butiker? | Ja, eget konto även vid delad dator. En anställd hör till en butik i första versionen. | `User.StoreId` blev ett enda värde, ingen koppling till flera butiker. Inloggningen måste vara lätt att byta på delad dator (US-4.1). |
| 9 | Ska nekade plagg registreras, så att huvudkontoret kan se hur många som nekas och varför? | "Bra att ha": antal nekade med orsak från en lista. Inte i första versionen. | Nekade plagg sparas inte. Hamnade under "Inte med" i scope och Won't i MoSCoW. |
| 10 | Räknas "tid på hängaren" från registreringen eller från när plagget hängs ut, och räknas plagg som gått till återvinning som osålda i statistiken? | Från registreringen. Plagg som gått till återvinning räknas som osålda. | Inget extra datum för "hängdes ut" behövs, `RegisteredAt` räcker. Mätvärde 1 räknar återvunna plagg som osålda. |

## Andras frågor och svar som jag bygger på

Från Hagers frågor (svar 7 dec).

| Källa | Kundens svar (kort) | Vad det ändrade i lösningen |
|---|---|---|
| Hager, fråga 1 | Personal ser sin butiks plagg, samordnaren alla butiker, admin hanterar butiker och användare. Konto inaktiveras när någon slutar, plaggen ligger kvar. | Grunden för de tre rollerna. `IsActive` på användare i stället för att radera (US-4.3). Personal ser bara sin butik (MB-1). |
| Hager, fråga 2 | Oftast en påse med flera plagg. Under en minut per plagg. | Inlämning (`SUBMISSION`) med flera plagg (US-1.2). Mätvärde 2 mäter tiden per plagg. |
| Hager, fråga 3 | Varje plagg får ett nummer som skrivs på prislappen. Streckkod är "bra att ha". Försvinner lappen söker man på märke, storlek och kategori. | `ItemNumber` på plagget (US-1.4). Sökning på märke, storlek och kategori i US-2.1. Streckkod blev Could. |
| Hager, fråga 4 | Märke (bara Kappahl eller Newbie), kategori, storlek och skick A, B eller C. Sämre än C tas inte emot. Bild är "bra att ha". | Fälten på plagget. Märke blev en lista med två val. Bild blev Could. |
| Hager, fråga 5 | Pris = grundpris per kategori × skickfaktor (A 1,0, B 0,7, C 0,4). Ingen säsong. Butiken får justera ±20 % med motivering. | Prisförslaget räknas ut i service-lagret. `FinalPrice` och `AdjustmentReason` lades till på plagget (US-1.3, MB-3). |
| Hager, fråga 6 | En ändrad regel gäller bara nya plagg. Samma regler i alla butiker. | Grundpris och faktor kopieras till plagget vid registrering (`BasePriceAtIntake`, `FactorAtIntake`). Inga regler per butik. |
| Hager, fråga 7 | Nekade plagg går tillbaka till kunden eller textilinsamlingen. Osålda efter 60 dagar går till återvinning. | Nekade plagg registreras inte alls. 60-dagarsgränsen blev listan i US-2.4. |
| Hager, fråga 8 | Får inte hända: att någon ser eller ändrar en annan butiks plagg, eller att priset på ett sålt plagg ändras. Spara vem som ändrade vad och när. | MB-1 och MB-2 bygger direkt på det här. `AUDIT_LOG` i datamodellen. 404 i stället för 403 för andra butikers plagg. |
| Hager, fråga 9 | Antal inlämnade, andel sålda och snittid på hängaren per butik. Mål: hälften säljs inom 30 dagar. | Samordnarens översikt (US-3.3) och mätvärde 1. |
| Hager, fråga 10 | Tre viktigaste: registrera med skick och prisförslag, se butikens plagg, samordnarens översikt. Inte med: webbshop, kassakoppling, betalningar. | Bestämde vad som blev Must och vad som hamnade under "Inte med" i scope. |
