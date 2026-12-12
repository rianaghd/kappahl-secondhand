# 05 – Design

## Klickbar prototyp
🔗 **Prototyp:** [https://rianaghd.github.io/kappahl-secondhand/05-design/prototyp/](https://rianaghd.github.io/kappahl-secondhand/05-design/prototyp/) (källkod: [`prototyp/index.html`](prototyp/index.html))

Prototypen är byggd i HTML. Alla plagg, butiker och personer är påhittade. På inloggningssidan väljer man vilken roll man vill testa.

Huvudflöden som går att klicka igenom:
- [ ] **Butikspersonal:** logga in → ny inlämning → lägg till plagg med skick och prisförslag → spara och få nummer → sök plagg → markera sålt → lista "Att återvinna"
- [ ] **Samordnare:** logga in → översikt per butik → välj butik och se prisjusteringar → prisregler och ändra grundpris
- [ ] **Admin:** logga in → användare → skapa användare med roll och butik → inaktivera konto

## Skisser
Digitala skisser i handritad stil, gjorda före wireframes. Ligger i [`skisser/`](skisser/).

| Skiss | Vy | Kommentar |
|---|---|---|
| [1A](skisser/skiss-1a-ny-inlamning.png) | Ny inlämning | Listan över plagg under formuläret. **Vald**, fungerar bättre på smal skärm. |
| [1B](skisser/skiss-1b-ny-inlamning.png) | Ny inlämning | Listan till höger. Man ser hela påsen, men det blir trångt. |
| [2](skisser/skiss-2-oversikt.png) | Översikt per butik | Staplar med målet 50 % som streck. |
| [3](skisser/skiss-3-anvandare.png) | Användare | Inaktivera i stället för radera. |

## Wireframes

| # | Vy | Roll | Stories | Bild |
|---|---|---|---|---|
| V1 | Inloggning | Alla | US-4.1 | [v1-inloggning.png](wireframes/v1-inloggning.png) |
| V2 | Ny inlämning | Butikspersonal | US-1.1, US-1.2, US-1.3, US-1.4 | [v2-ny-inlamning.png](wireframes/v2-ny-inlamning.png) |
| V3 | Butikens plagg | Butikspersonal | US-2.1, US-2.2, US-2.3 | [v3-butikens-plagg.png](wireframes/v3-butikens-plagg.png) |
| V4 | Att återvinna | Butikspersonal | US-2.4 | [v4-att-atervinna.png](wireframes/v4-att-atervinna.png) |
| V5 | Prisregler | Samordnare | US-3.1, US-3.2 | [v5-prisregler.png](wireframes/v5-prisregler.png) |
| V6 | Översikt per butik | Samordnare | US-3.3, US-3.4 | [v6-oversikt.png](wireframes/v6-oversikt.png) |
| V7 | Användare | Admin | US-4.2, US-4.3 | [v7-anvandare.png](wireframes/v7-anvandare.png) |
