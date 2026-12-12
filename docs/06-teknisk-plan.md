# 06 – Teknisk plan

> Bygger på kundens svar i tråden: svaren till Hager (7 dec) och svaren på mina egna frågor (12 dec). Hänvisningar: "H" = svar till Hager, "R" = svar till mig.

## 1. Domänmodell (ER-diagram)

```mermaid
erDiagram
    STORE ||--o{ USER : "har anställda"
    STORE ||--o{ SUBMISSION : "tar emot"
    STORE ||--o{ ITEM : "äger"
    USER ||--o{ SUBMISSION : "registrerar"
    SUBMISSION ||--|{ ITEM : "innehåller"
    CATEGORY ||--o{ ITEM : "klassar"
    CONDITION_FACTOR ||--o{ ITEM : "ger faktor"
    ITEM ||--o{ AUDIT_LOG : "har historik"
    USER ||--o{ AUDIT_LOG : "utför"

    STORE {
        int Id PK
        string Name
        string City
        string Country
        bool IsActive
    }
    USER {
        int Id PK
        string Email
        string PasswordHash
        string DisplayName
        string Role "StoreStaff | Coordinator | Admin"
        int StoreId FK "krävs för StoreStaff, null för övriga (R8)"
        bool IsActive
    }
    CATEGORY {
        int Id PK
        string Name
        decimal BasePrice
        bool IsActive
    }
    CONDITION_FACTOR {
        string Grade PK "A | B | C"
        string Description
        decimal Factor "A 1.0, B 0.7, C 0.4"
    }
    SUBMISSION {
        int Id PK
        int StoreId FK
        int CreatedByUserId FK
        string DiscountCode "Should: rabattkod som tack (R1)"
        datetime CreatedAt
    }
    ITEM {
        int Id PK
        string ItemNumber "unikt, skrivs på prislappen"
        int SubmissionId FK
        int StoreId FK
        string Brand "Kappahl | Newbie"
        int CategoryId FK
        string Size
        string Grade FK
        decimal BasePriceAtIntake "kopia av regeln vid registrering"
        decimal FactorAtIntake "kopia av regeln vid registrering"
        decimal SuggestedPrice
        decimal FinalPrice
        string AdjustmentReason "krävs om FinalPrice skiljer sig"
        string Status "OnSale | Sold | Recycled"
        int RegistrationSeconds "för mätvärde 2"
        datetime RegisteredAt
        datetime SoldAt
        datetime RecycledAt
    }
    AUDIT_LOG {
        int Id PK
        int ItemId FK
        int UserId FK
        string Action "Created | Corrected | PriceAdjusted | Sold | SaleUndone | Recycled"
        string OldValue
        string NewValue
        datetime Timestamp
    }
```

### Viktiga designbeslut
| Beslut | Varför (kundsvar) |
|---|---|
| `BasePriceAtIntake` och `FactorAtIntake` sparas på varje plagg | En ändrad prisregel ska bara gälla nya plagg (H6). |
| `SuggestedPrice` och `FinalPrice` är separata fält | Butiken får justera ±20 % och måste motivera (H5). |
| `AUDIT_LOG` | Systemet ska spara vem som ändrade vad och när (H8). |
| `SUBMISSION` med flera `ITEM` | En kund lämnar oftast in en påse med flera plagg (H2). |
| Inga kunduppgifter sparas | Spara inga namn eller kontaktuppgifter om kunden (R1). Rabattkoden är bara en text på inlämningen. |
| Statusarna `OnSale`, `Sold`, `Recycled` | Personalen markerar sålt i appen (R2) och bekräftar återvinning själv (R3). |
| Ingen automatisk återvinning | Appen visar en lista med plagg som hängt i 60 dagar, personalen bekräftar (R3). |
| Rättning tillåts bara på osålda plagg | Skick, kategori och storlek får rättas så länge plagget inte är sålt (R6). |
| "Såld" kan ångras samma dag | Felmarkering kan ångras samma dag, aldrig senare (R6). |
| En anställd hör till en butik | `User.StoreId` är ett enda värde (R8). |
| `ItemNumber` | Plagget kopplas till systemet med ett nummer på prislappen (H3). |
| `Brand` som enum med två värden | Bara Kappahl och Newbie tas emot (H4). |
| `User.IsActive` i stället för radering | När någon slutar inaktiveras kontot, plaggen ligger kvar (H1). |
| Nekade plagg sparas inte i första versionen | Antal nekade med orsak är "bra att ha", inte första versionen (R9). |

### Prisberäkning
```
Prisförslag = Category.BasePrice × ConditionFactor.Factor
Slutpris    = Prisförslag, eller justerat inom ±20 % med motivering
```
Exempel: Jacka, grundpris 300 kr, skick B → 300 × 0,7 = **210 kr**. Tillåtet slutpris: 168–252 kr.

Ingen får gå utanför ±20 % i första versionen (R5). Om skick eller kategori rättas räknas prisförslaget om, och slutpriset måste fortfarande ligga inom ±20 % av det nya förslaget.

### Startkategorier (R4)
Överdelar · Byxor · Klänningar och kjolar · Ytterplagg · Barnplagg (Newbie)

## 2. Arkitekturskiss

```mermaid
flowchart LR
    subgraph Klient
        R[React + TypeScript<br/>Vite]
    end
    subgraph Server[".NET 10 Web API"]
        C[Controllers<br/>+ DTO:er + validering]
        S[Services<br/>affärsregler: pris, ±20 %, 60 dagar]
        D[Data<br/>EF Core DbContext + migreringar]
    end
    DB[(Databas<br/>SQL Server / PostgreSQL)]

    R -- "HTTPS + JWT" --> C
    C --> S --> D --> DB
```

- **Autentisering:** JWT med rollen och `StoreId` som claims.
- **Auktorisering:** policies per roll i controllers, och butiksfilter i service-lagret (personal ser bara rader där `StoreId` = sin egen).
- **Felhantering:** global middleware som ger ProblemDetails (400, 401, 403, 404, 409).
- **Drift:** Docker + docker compose, CI/CD med GitHub Actions.

## 3. API-endpoints

### Auth
| Metod | Endpoint | Roll | Beskrivning |
|---|---|---|---|
| POST | `/api/auth/login` | Alla | Logga in, får JWT |
| GET | `/api/auth/me` | Inloggad | Min profil, roll och butik |

### Butikspersonal
| Metod | Endpoint | Beskrivning |
|---|---|---|
| POST | `/api/price-suggestion` | Räkna ut prisförslag från kategori + skick (förhandsvisning) |
| POST | `/api/submissions` | Registrera en inlämning med ett eller flera plagg |
| GET | `/api/items?status=&search=` | Butikens plagg, sök på nummer från prislappen, märke, storlek, kategori (R2) |
| GET | `/api/items/{id}` | Ett plagg (404 om annan butik) |
| PATCH | `/api/items/{id}` | Rätta skick, kategori eller storlek (409 om sålt) (R6) |
| PATCH | `/api/items/{id}/price` | Justera pris ±20 % med motivering (409 om sålt) |
| POST | `/api/items/{id}/sell` | Markera som sålt |
| POST | `/api/items/{id}/undo-sell` | Ångra såld, bara samma dag (409 annars) (R6) |
| GET | `/api/items/overdue` | Plagg som hängt i 60 dagar eller mer (R3) |
| POST | `/api/items/{id}/recycle` | Bekräfta att plagget skickats till återvinning |
| GET | `/api/items/{id}/history` | Ändringshistorik för plagget |

### Samordnare
| Metod | Endpoint | Beskrivning |
|---|---|---|
| GET | `/api/categories` | Lista kategorier och grundpriser |
| POST | `/api/categories` | Ny kategori |
| PUT | `/api/categories/{id}` | Ändra grundpris (gäller bara nya plagg) |
| GET | `/api/condition-factors` | Lista skickfaktorer |
| PUT | `/api/condition-factors/{grade}` | Ändra faktor |
| GET | `/api/items/all?storeId=&status=` | Enskilda plagg i alla butiker, bara läsa (R7) |
| GET | `/api/price-adjustments?storeId=` | Alla prisjusteringar med motivering, per butik (R5) |
| GET | `/api/stats/stores?from=&to=` | Inlämnade, andel sålda, snittid på hängaren per butik |
| GET | `/api/stats/stores/{id}` | Detaljer för en butik |

### Admin
| Metod | Endpoint | Beskrivning |
|---|---|---|
| GET / POST | `/api/stores` | Lista / skapa butik |
| PUT | `/api/stores/{id}` | Ändra butik |
| PATCH | `/api/stores/{id}/deactivate` | Inaktivera butik |
| GET / POST | `/api/users` | Lista / skapa användare |
| PUT | `/api/users/{id}` | Ändra roll eller butik |
| PATCH | `/api/users/{id}/deactivate` | Inaktivera konto |

## 4. Behörighetsmatris

### Vad varje roll får göra
| Funktion | Butikspersonal | Samordnare | Admin |
|---|:---:|:---:|:---:|
| Logga in | ✅ | ✅ | ✅ |
| Registrera inlämning och plagg | ✅ egen butik | ❌ | ❌ |
| Se prisförslag | ✅ | ✅ | ❌ |
| Justera pris ±20 % med motivering | ✅ egen butik, ej sålda | ❌ | ❌ |
| Rätta skick, kategori, storlek | ✅ egen butik, ej sålda | ❌ | ❌ |
| Markera såld / ångra samma dag | ✅ egen butik | ❌ | ❌ |
| Bekräfta återvinning | ✅ egen butik | ❌ | ❌ |
| Se plaggets historik | ✅ egen butik | ✅ | ❌ |
| Ändra kategorier och grundpriser | ❌ | ✅ | ❌ |
| Ändra skickfaktorer | ❌ | ✅ | ❌ |
| Se statistik per butik | ❌ | ✅ alla butiker | ❌ |
| Hantera butiker | ❌ | ❌ | ✅ |
| Hantera användare och roller | ❌ | ❌ | ✅ |

### Vilken data varje roll ser
| Data | Butikspersonal | Samordnare | Admin |
|---|---|---|---|
| Plagg | Bara sin egen butiks | Alla butikers, bara läsa (R7) | Inga (R7) |
| Kunduppgifter | Sparas inte (R1) | Sparas inte | Sparas inte |
| Prisjusteringar och motiveringar | Egen butik | Alla butiker | Inga |
| Kategorier, grundpriser, faktorer | Läsa | Läsa och ändra | Inga |
| Statistik | Ingen | Alla butiker | Ingen |
| Användare | Bara sig själv | Bara sig själv | Alla |
| Butiker | Sin egen | Alla (läsa) | Alla |

### Svar vid otillåten åtkomst
| Situation | Svar |
|---|---|
| Inte inloggad | 401 |
| Fel roll för funktionen | 403 |
| Personal frågar efter plagg i annan butik | 404 (avslöjar inte att plagget finns) |
| Ändra pris, skick, kategori eller storlek på sålt plagg | 409 |
| Ångra "såld" en senare dag | 409 |
| Samordnare försöker ändra ett plagg | 403 |
| Admin försöker se plagg eller statistik | 403 |
| Justering över ±20 % eller utan motivering | 400 |
| Inaktiverat konto försöker logga in | 401 |

## 5. Mätvärden

| # | Mätvärde | Mål | Hur det mäts |
|---|---|---|---|
| 1 | Andel plagg sålda inom 30 dagar | ≥ 50 % (Kims mål, H9) | `Count(SoldAt - RegisteredAt ≤ 30 dagar) / Count(alla registrerade för ≥ 30 dagar sedan)` per butik. Tiden räknas från registreringen, och plagg som gått till återvinning räknas som osålda (R10). |
| 2 | Tid för att registrera ett plagg | < 60 sekunder (H2) | Klienten mäter tiden från att formuläret öppnas tills plagget sparas, och skickar med den. Snittet per butik visas för samordnaren. |

Fler siffror i samordnarens översikt: antal inlämnade plagg och genomsnittlig tid på hängaren per butik (H9).
