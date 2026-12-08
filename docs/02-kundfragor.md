# 02 – Kundfrågor

> ✏️ Mall: för varje fråga, skriv kundens svar och vad svaret ändrade i din lösning (datamodell, story, behörighet, scope …).

## Mina frågor (ställda 8 dec)

| # | Min fråga | Kundens svar | Vad det ändrade i lösningen |
|---|---|---|---|
| 1 | Får kunden som lämnar in plagg något tillbaka, till exempel en rabattkod, och ska kundens namn eller kontaktuppgifter sparas i systemet? | | |
| 2 | Hur och av vem markeras ett plagg som sålt, när det inte finns någon koppling till kassan? | | |
| 3 | Ska plagg som hängt i 60 dagar flyttas till återvinning automatiskt, eller ska personalen få en lista och bekräfta det själva? | | |
| 4 | Vilka kategorier ska finnas från början, och är det samordnaren eller admin som lägger till kategorier och ändrar grundpriserna? | | |
| 5 | Ska samordnaren kunna se alla prisjusteringar och motiveringar, och ska en butik kunna få godkänt att gå utanför ±20 %? | | |
| 6 | Om personalen registrerar fel skick, kategori eller storlek, eller markerar fel plagg som sålt, får de rätta det själva? | | |
| 7 | Ska samordnaren se enskilda plagg eller bara statistik, och ska admin kunna se plagg och statistik alls? | | |
| 8 | Har varje anställd ett eget konto även om butiken delar dator, och kan en anställd jobba i flera butiker? | | |
| 9 | Ska nekade plagg registreras, så att huvudkontoret kan se hur många som nekas och varför? | | |
| 10 | Räknas "tid på hängaren" från registreringen eller från när plagget hängs ut, och räknas plagg som gått till återvinning som osålda i statistiken? | | |

## Andras frågor och svar som jag bygger på

> Svaren i tråden är gemensamma mötesanteckningar. Skriv vilka svar du använder och vad de ändrade.

| Källa | Kundens svar (kort) | Vad det ändrade i lösningen |
|---|---|---|
| Hager, fråga 5 | Pris = grundpris per kategori × skickfaktor (A 1,0, B 0,7, C 0,4). Butiken får justera ±20 % med motivering. | *Exempel:* Prisförslaget räknas ut i service-lagret. `FinalPrice` och `AdjustmentReason` lades till på plagget. Missbruksberättelse MB-3. |
| Hager, fråga 1 | | |
| Hager, fråga 2 | | |
| Hager, fråga 3 | | |
| Hager, fråga 4 | | |
| Hager, fråga 6 | | |
| Hager, fråga 7 | | |
| Hager, fråga 8 | | |
| Hager, fråga 9 | | |
| Hager, fråga 10 | | |
